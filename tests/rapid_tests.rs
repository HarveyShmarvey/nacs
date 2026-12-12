// The swept field's move check (ROADMAP item 10, slice B1): a rapid through
// stock no feed move has cut, beside the declared `stock::check_moves`.

use nacs::parse::{self, FindingFamily, Part};
use nacs::{gcode, stock, vox};
use std::fs;

const POCKET: &str = "units mm
feed 800
plunge 300
rapid_z 5
clearance_z 25
spindle 3000
stock Box(w=100, l=80, h=20, x=0, y=0, z=0)
tool T5 Endmill(dia=8.0)
feature Cavity ProfilePocket(extent=5.0
    20 20
    80 20
    80 60
    20 60
)
run Clear(tool=T5, profile=Cavity, stepover=4.0)
";

/// The pocket's own program with `extra` moves put after it, read by both
/// checks: whether the declared one refuses them, and what the swept one says.
fn both(p: &Part, extra: &[&str]) -> (bool, Vec<parse::Finding>) {
    let extra: Vec<String> = extra.iter().map(|s| s.to_string()).collect();
    let declared_refuses = stock::check_moves(p, 0, &extra).is_err();
    let (_, mut emissions) = gcode::program_with_moves(p).unwrap();
    emissions[0].moves.extend(extra);
    (declared_refuses, vox::rapid_findings(p, &emissions))
}

#[test]
fn test_a_rapid_into_the_pocket_the_op_cut_is_clear_to_both() {
    let p = parse::parse(POCKET).unwrap();
    let (refused, found) = both(&p, &["G00 Z25.000", "G00 X50.000 Y40.000", "G00 Z-4.000"]);
    assert!(!refused);
    assert!(found.is_empty(), "{found:?}");
}

#[test]
fn test_a_rapid_down_into_uncut_stock_is_found_by_both() {
    let p = parse::parse(POCKET).unwrap();
    let (refused, found) = both(&p, &["G00 Z25.000", "G00 X8.000 Y8.000", "G00 Z-4.000"]);
    assert!(refused);
    assert_eq!(found.len(), 1, "{found:?}");
    assert_eq!(found[0].family, FindingFamily::FieldBodyFoul);
    assert!(found[0].message.contains("the rapid `G00 Z-4.000` carries the tool through standing stock"), "{}", found[0]);
}

#[test]
fn test_a_rapid_across_the_pocket_wall_is_found_by_both() {
    let p = parse::parse(POCKET).unwrap();
    let (refused, found) = both(&p, &["G00 Z25.000", "G00 X50.000 Y40.000", "G00 Z-4.000", "G00 X95.000 Y40.000"]);
    assert!(refused);
    assert_eq!(found.len(), 1, "{found:?}");
    assert!(found[0].message.contains("the rapid `G00 X95.000 Y40.000`"), "{}", found[0]);
}

/// A feed move cuts what it meets, so the field says nothing of a plunge:
/// that question stays the declared model's.
#[test]
fn test_a_feed_into_uncut_stock_is_the_declared_check_s_alone() {
    let p = parse::parse(POCKET).unwrap();
    let (refused, found) = both(&p, &["G00 Z25.000", "G00 X8.000 Y8.000", "G01 Z-4.000 F300.000"]);
    assert!(refused);
    assert!(found.is_empty(), "{found:?}");
}

/// The one place the two differ on purpose. The declared model knows what
/// stands after the op, not when it was cut; the path knows the order. A
/// rapid into the pocket before any pass has opened it is a collision the
/// swept check finds and the declared one cannot.
#[test]
fn test_a_rapid_into_the_pocket_before_it_is_cut_is_the_swept_check_s_alone() {
    let p = parse::parse(POCKET).unwrap();
    let early: Vec<String> = ["G00 Z25.000", "G00 X50.000 Y40.000", "G00 Z-4.000", "G00 Z25.000"].iter().map(|s| s.to_string()).collect();
    assert!(stock::check_moves(&p, 0, &early).is_ok());
    let (_, mut emissions) = gcode::program_with_moves(&p).unwrap();
    emissions[0].moves.splice(0..0, early);
    let found = vox::rapid_findings(&p, &emissions);
    assert_eq!(found.len(), 1, "{found:?}");
    assert!(found[0].message.contains("that no feed move before it has cut"), "{}", found[0]);
}

/// Every fixture's program passed the declared check to be emitted. The
/// swept check agrees: it finds no rapid through stock in any of them.
#[test]
fn test_the_swept_check_agrees_with_the_declared_one_on_every_fixture() {
    let mut disagree = Vec::new();
    for entry in fs::read_dir(".").expect("read repo root") {
        let path = entry.expect("dir entry").path();
        if !path.extension().map(|e| e == "cam").unwrap_or(false) {
            continue;
        }
        let src = fs::read_to_string(path.join("main.part")).expect("read fixture");
        let geom = fs::read_to_string(path.join("geometry.part")).ok();
        let part = parse::parse_project_with_base(&src, geom.as_deref(), Some(&path)).unwrap_or_else(|e| panic!("{}: {}", path.display(), e));
        let Ok((_, emissions)) = gcode::program_with_moves(&part) else { continue };
        let t = std::time::Instant::now();
        let found = vox::rapid_findings(&part, &emissions);
        if std::env::var("NACS_RAPID_REPORT").is_ok() {
            println!("{:>8.2}s {} {}", t.elapsed().as_secs_f64(), path.display(), found.iter().map(|f| format!("\n    {f}")).collect::<String>());
        }
        for f in found.iter().filter(|f| f.family == FindingFamily::FieldBodyFoul) {
            disagree.push(format!("{}: {}", path.display(), f));
        }
    }
    assert!(disagree.is_empty(), "{}", disagree.join("\n"));
}
