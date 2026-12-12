# Project board: to five axes, with a picture

Where ROADMAP item 10 stands, in one place. `ROADMAP.md` holds the plan and
each slice's story; this file holds only status: what is done, what is being
worked, what is stuck, what is next.

**Every session, cloud or local, human or agent:** read this before starting
work on item 10. When you land something, move it to Done with the PR, in
the same PR as the work. When you stop with something left over that you
could not do from where you are (a cloud session cannot open the window or
read a file on the user's disk; nobody but the user can run a real GPU),
write it under Blocked and say who can clear it. If this file and `main`
disagree, `main` is right and this file is a bug: fix it first.

A plan or a status that lives only in a chat is lost to the next session.
The plan is `ROADMAP.md` item 10; the status is here; both change by PR.

Last checked against `main` at `2e9ad85` on 2026-12-12. CI was green there on
Linux and Windows.

## At a glance

| Phase | Slices | State |
|---|---|---|
| A. See what is already there | 6 of 6 merged | **Open on one gate**: the user stepping the ribbed disc in the shaded view on a real GPU |
| B. The 3-axis debts | 5 of 5 merged | **Built, closing picture missing**: the ribbed disc coloured against its model |
| C. Indexed five-axis, 3+2 | 0 of 10 | Not started. Opens with C0, the grammar proposal |
| D. Simultaneous five-axis | 0 of 12 | Not started |

## Blocked

| What | Blocked by | Who clears it | Since |
|---|---|---|---|
| **Ribbed disc model.** Import the user's ribbed disc with its allowance and Accept, so the project has a `model.stl`. | The window refused on 2026-12-12: `'F2_Pocket' straddles 'F1_Boss''s wall`. The cause was the importer drawing a pocket's open round edge short of the blank; fixed in [#61](https://github.com/HarveyShmarvey/nacs/pull/61) and shown on a fixture. Not yet tried on the real model, which is on the user's disk only. | The user, or a local session given the model's path | 2026-12-12 |
| **Phase A sign-off.** Step the ribbed disc's front program in the shaded view on a real GPU, record the frame times, change ROADMAP item 10's "phase A open". Steps are under "The phase A gate" below. | The row above, by the user's choice: they want the model in the picture first. No real-GPU result is recorded yet. | The user | 2026-12-11 |
| **Phase B closing picture.** `nacs --against-model` and the three-colour shot on the ribbed disc, in place of the stepped disc. | The first row. | A local session, once the model imports | 2026-12-12 |

## In progress

Not kept here, because a row would only be true after its PR merged. Work
in progress is the open pull requests: `gh pr list`. A session prints them
when it starts (`.claude/session-start.sh`).

## Next

Not started. In rough order; the user picks.

| What | Notes |
|---|---|
| A legend for the stock's three colours | Beside the layers' legend, shown while the stock is measured against the model. Noted in ROADMAP on the user's first use of B2 ([#59](https://github.com/HarveyShmarvey/nacs/pull/59)). |
| `nacs --against-model` stops at an operation | Today the CLI reports the finished program and the window measures at its cursor, so the two can disagree without saying why. Same note ([#59](https://github.com/HarveyShmarvey/nacs/pull/59)). |
| Write the speed budgets into ROADMAP | ROADMAP says "Budgets are set from the first measurements in slice A1 and written here". The measurements are there; no limit is. |
| The whole mesh uploads at each cursor step | Left by slice A5. `pocket_islands` and `disc_ribs` only about keep up with playback because of it. Not needed until phase D's machine playback unless the real GPU shows playback falling behind. |
| Model opens off in a workspace that has a `layers` line | A workspace file written before the Model layer lists its layers by name, and Model is not among them. |
| C0: the phase C proposal | The grammar for a tilted work plane, the rotary words, and the three reversals (ROADMAP "Not planned: multi-axis", the README's non-goal, DECISIONS "Three camps, three axes"). Phase C does not open before phase A is signed off: the end of A is a checkpoint, "is the picture enough to lead from". |

Waiting on purpose (ruled 2026-12-11): a Play key and a playback speed.

## Done

### Phase B, merged 2026-12-11

| Slice | PR | Commit | Against the plan |
|---|---|---|---|
| B1 Swept moves in the check | [#56](https://github.com/HarveyShmarvey/nacs/pull/56) | `2fb43cd` | **Narrower than planned.** Not the declared check read again from the voxel field. It asks whether a rapid meets stock no earlier feed move cut. Advisory. Agrees on all 128 fixtures; adds 0.08 s to `--check` across them. |
| B2 Cut against model | [#57](https://github.com/HarveyShmarvey/nacs/pull/57) | `b7d89b3` | **Partly done.** Three colours and `nacs --against-model` are in, shown on the stepped disc. The ribbed disc is the row under Blocked. |
| B3 `travel_z` and tool length | [#58](https://github.com/HarveyShmarvey/nacs/pull/58) | `fa0ef8f` | Done. **The grammar change has landed**: `travel_z <min> <max>` in the machine file, `gauge_len=` on a tool, an optional `z=` on the part's `datum`. DECISIONS, "Z travel is checked from a declared tool length". No G-code or golden moved. |
| B4 One rotation type | [#55](https://github.com/HarveyShmarvey/nacs/pull/55) | `6de834f` | Done. `UpAxis` is `parse::Turn`; no golden moved. |
| B5 Stale docs | [#54](https://github.com/HarveyShmarvey/nacs/pull/54) | `a809d43` | Done. |

### Phase A, merged 2026-12-11 (sign-off still open, see Blocked)

| Slice | PR | Commit |
|---|---|---|
| A1 The shaded stock in a shot | [#48](https://github.com/HarveyShmarvey/nacs/pull/48) | `87ab966` |
| A2 The stock covers the lines behind it | [#49](https://github.com/HarveyShmarvey/nacs/pull/49) | `448f3d3` |
| A3 The tool is a solid | [#50](https://github.com/HarveyShmarvey/nacs/pull/50) | `ee4d23a` |
| A4 The imported model, shaded | [#51](https://github.com/HarveyShmarvey/nacs/pull/51) | `ec21a8e` |
| A5 The stock follows the cursor | [#52](https://github.com/HarveyShmarvey/nacs/pull/52) | `46d6c55` |
| A6 Playback | [#53](https://github.com/HarveyShmarvey/nacs/pull/53) | `5b5780a` |

## Rulings already made

So nobody asks again. Each is recorded in `ROADMAP.md` item 10 or
`DECISIONS.md`.

| Date | Ruling |
|---|---|
| 2026-12-11 | The plan itself: picture first, then B, C, D. It reverses "Not planned: multi-axis"; phase C opens by rewriting that, and nothing before phase C touches the `.part` grammar or the G-code. |
| 2026-12-11 | The machine is a Haas VF-3 with a TRT210. Both rotary axes carry the part. Axis letters and control words are read off the control at C4, not assumed. |
| 2026-12-11 | Speed is counted in every slice, not at the end. An orbit uploads nothing; a frame whose view did not change draws no 3D; nothing that scales with the part runs on the frame. |
| 2026-12-11 | The tool's length lives on the tool (`gauge_len=`), not on the machine. |
| 2026-12-11 | Lines behind the simulated stock stay dimmed by default. |
| 2026-12-11 | A Play key and a playback speed wait. |

## The phase A gate

Only the user can do this: every frame time so far is from a headless
software GPU.

```sh
git pull origin main
NACS_FRAME_BENCH=300 cargo run -- --view <the ribbed disc project>.cam
```

In the window: hover the Layers box at the top left of the viewport and
switch on "Stock simulation". "Model" should already be on. `]` and `[` move
one operation on and back, `}` and `{` one move on and back, and Play is on
the transport's move row.

Look for:

- [ ] The stock is a lit solid with clean edges, and the cuts show as you step.
- [ ] The tool and holder are a solid, and the stock hides the part of the tool that is in the cut.
- [ ] Paths and edges behind the stock are dimmed, not drawn through it and not flickering as you orbit.
- [ ] The model shows grey where the stock is cut past it (with B2 merged: the stock is coloured against the model instead).
- [ ] Stepping a move updates the stock without the picture blanking, and Play keeps up at about 12 moves a second.
- [ ] Orbiting is smooth while it plays. The software GPU managed about 100 ms a frame turning.

Report the OS, the graphics card and the frame bench's numbers. They go into
`ROADMAP.md` beside the software ones, and item 10's heading stops saying
"phase A open".

**Which ribbed disc?** Three things answer to the name, and the gate does not
say which. Settle it before the next attempt:

- the user's real part, a STEP on their machine, not in this repo;
- `tests/fixtures/rib_disc.step`, the real part's shape in small;
- `disc_ribs.cam`, hand-written, no STEP behind it, so no Model layer.

`model.stl` is ignored by git on purpose (it is derived from the STEP), so
"the model is not in the repo" is true of every project. What is missing is
an import that succeeds.

## Where the earlier plans went

The phase B plan written in the cloud on 2026-12-11 (dated Saturday 12 to
Friday 18 December) is superseded by this board: the work it scheduled
merged the same night. Its open questions are the rulings above.
