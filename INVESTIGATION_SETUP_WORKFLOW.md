# Investigation setup workflow

21 November 2026, America/New_York. Prepared for Edward Baker with OpenAI
assistance; actual setup model/effort not independently recorded.

Use this workflow for a new investigation or a branch of an existing one.
[AGENTS.md](AGENTS.md), [model routing](GPT_RESEARCH_MODEL_WORKFLOW.md),
[references](REFERENCE_WORKFLOW.md), [storage](LARGE_FILES.md) and
[chat history](tools/CHAT_HISTORY.md) govern their respective subjects.

## Establish scope and ownership

Read the parent navigation, existing sources and applicable instructions.
Identify the question, inherited evidence and unresolved premises before
writing a plan. Reuse existing identities and documents. Number new siblings
with the next available two-digit prefix; do not renumber existing branches.
Use an explicitly supplied destination directly rather than adding unnecessary
nesting. If ownership or scope cannot be resolved from the task, ask the author.

Creation of a scaffold activates no scientific work. Leave tasks accurately
marked ready and unactivated, reserved, or dependent on a named input.
Importing existing scientific material preserves its original status.

## Standard structure

| Location | Purpose |
| --- | --- |
| `README.md` | Question, current entry points and ownership |
| `DRAFT_HISTORY.md` | Short dated milestones with evidence links |
| `research-overview/OVERVIEW.md` | Background, objects, hypotheses and unresolved decisions |
| `research-plan/PLAN.md` | Sustained sequence of bounded B/E tasks |
| `research-progress/REGISTER.md` | Sole live status register for its declared task family |
| `research-progress/handoffs/` | Frozen requests, returns and model-change packets |
| `notes/` | Incremental derivations and research records |
| `brainstorm/notes/` | Consequential conceptual choices |
| `brainstorm/explanations/` | Explanations with source and status pointers |
| `numerics/` | Authorized code and small execution records |
| `reviews/` | Scoped assessments with reviewer and premise provenance |
| `references/README.md` | Canonical source ownership, branch uses and bibliography links |
| `chat-histories/` | Tool-managed public conversation records |
| `continuation-notes/` | Dated handoffs and self-contained continuation prompts |
| `manuscript/` | Existing or subsequently authorized editable manuscripts |

For subsequent overview, plan and progress sets in the same investigation,
begin the three filenames with the same two-digit number in their respective
folders. Count an existing unnumbered opening set as the first set, so the
next set begins with `02_`. Each numbered progress file identifies the task
family it tracks.

### Numbering notes and other research documents

Give new standalone research documents in investigations and their children a
leading sequence number in the destination folder, for example
`01_WEIGHT_SECTION.md`, `02_E11_SIGNED_LONGITUDES.md` or
`03_MARKED_RETURN_20261204.md`. Apply this to derivations, brainstorm notes,
explanations, reviews, standalone source or execution notes, handoffs and
continuations. Use the convention at the master as well. Keep the B/E task
ID and date in the name or heading when they identify the work.

Read the folder index and existing filenames first. Use the next unused
number after the largest assigned number, starting with `01_` in a new
sequence. Pad to at least two digits. Each folder has its own sequence.
Count an earlier unnumbered document when the index identifies it as a
predecessor. The overview, plan and progress files of a set share their set
number across their three folders. For a continuation tied to that set, its
heading can carry the set number independently of its local file number.
For concurrent packets the lead assigns distinct filenames in the frozen
requests. Link the new document from the relevant index, plan or register.

Apply this prospectively. Existing filenames, citations, issued task IDs and
replay records keep their identities. Canonical entry points such as
`README.md`, `AGENTS.md`, `DRAFT_HISTORY.md` and an opening `REGISTER.md`,
as well as manuscript entry points, executable inputs and tool-managed chat
archives, retain the names their readers and tools expect.

Keep empty working directories with short purpose READMEs. Do not invent
calculations, review outcomes or chat registrations to populate them. Existing
manuscripts may be imported with provenance; routine setup does not create a
new manuscript. Generated PDFs go under root `output/pdf/<branch>/`.

## Overview and research sequence

State the fixed objects, category/signature, orientation, chirality, conventions,
regularity, parameter domains, baseline and mathematical consequence sought.
Separate inherited assertions from newly checked claims. Explain which local,
perturbative or conditional inputs would need a global extension. Supporting
complex twistor geometry must name any missing Riemannian reality or global
bundle conditions before being used in the central program.

Classify tasks in advance under the model workflow. Give each a stable ID,
B/E type, recommended model and reason, readiness/dependencies, deliverable,
evidence standard, finite scope, completion condition and B escalation trigger.
Reserve E work whose mathematical route is undecided. Include a useful next
step after a failed estimate without presupposing that a route will succeed.

Default research continuation uses Astra/ultra leadership and authorized
bounded `gpt-6.2-sol`/ultra execution helpers. Preserve the author's selected
settings. An activated session continues through useful ready dependencies
and integration; one packet is not the session limit. Each helper gets a
fixed request and disjoint outputs. Only the designated lead updates shared
registers. Do not launch numerics as a side effect of folder creation.

## Open-ended research and self-play

When the author gives a lead broad authority, put the full mathematical
question and its quantifiers in the overview and in the activation prompt.
Once activated, the lead may pursue the question for arbitrarily many rounds
and resumed sessions. The lead may change methods, test examples, consult
adjacent work, derive new lemmas, add B tasks, and issue bounded E packets
within that question. The initial task list is a starting point. Keep the
scope of a helper's calculation finite even when the investigation has no
time or attempt quota. Preserve the author's selected model and effort.

For an investigation using **self-play**, set up the first contest between
mathematical approaches in the plan. Use the sole register to remember what
the contest decided and what could reverse that decision.

| Role | Work to record |
| --- | --- |
| Proposer | State one exact claim, the route from it to the objective, the first unproved implication, and a test that could falsify it. |
| Challenger | Attack the same claim on the same input. Look for a lost hypothesis, a change of marking or quantifier, a sharp control, or a countermodel. Develop the strongest viable competing approach and a test that could distinguish the two. |
| Lead | Choose the next test by its bearing on the endpoint, ability to discriminate, and cost. Record the prediction for each route before seeing the result. Freeze the bounded work, then use its evidence to retain, revise, replace, or retire a claim at the scope tested. |
| Independent reader | Reconstruct a prospective milestone from the source hypotheses and proof or certificate. Identify shared inputs. A proposer and challenger played by the same model can expose an error; that exchange alone supplies no independent replay. |

Seed the register with competing proposals, their strongest challenges,
the first discriminating test, its possible outcomes, and readiness. For
each executed round retain its dated ID, exact claim and inputs, predictions,
evidence links, surviving scope, decision, next task and reopening condition.
Keep failed attempts visible. If both routes fail, use the failed premise to
design a third route or a sharper obstruction. Revisit a retired attempt when
new mathematics or new input can change its outcome. Inherited status and
proposed outcomes stay distinct from the results of an executed round.

State what counts as a significant milestone for the branch, such as a
replayed geometric implication, a certificate on a specified input, or a
checked obstruction that rules out a mechanism and identifies a new
dependency. Integrate and report these milestones as they occur. Continue
through useful ready work within the activation. An execution limit calls
for a resumable handoff with the current contest and next move. An exhausted
route calls for comparison with the alternatives. A change of the author's
scientific objective remains the author's decision.

Added 29 November 2026 for Edward B. Baker III with OpenAI Codex assistance.

## One register per task family

The branch register owns its tasks; the parent links it rather than copying
live rows. Re-read status before changing it. If a task family is split or a
register replaced, save a dated crosswalk and mark the former register
historical. Preserve issued requests, completed identities and failed evidence.
Plans and continuation notes are dated snapshots, not competing live registers.

## References, provenance and chat

Apply the reference workflow immediately. Choose one canonical source record,
link it across branches, cite exact passages at the point of use and record
what was actually inspected. Backfill only the sources needed for the current
work and label the extent honestly. Do not fabricate missing metadata.

Record author, assistance, date, actual available model/effort and input
versions in new research documents. Maintain authentic public chat history at
the appropriate shared or branch destination. Existing conversations retain
their unique registration and provenance unless relocation is requested.
Follow recorder locks, integrity checks and exact-source requirements.

## Finish setup

Write a continuation note with the status boundary, unresolved question,
routing table, exact inputs and register link, finite execution scope, and a
self-contained pasteable prompt for every new branch. Include sustained
in-scope continuation and bounded-helper authorization, while preserving
prerequisites and the author's selected model. Saving prompts activates no task.

Check navigation, input provenance, task ownership, dependency consistency,
model recommendations, file sizes and reference ownership. Record a concise
setup milestone, identify limitations, and leave scientific work unactivated.

## Collection selection

Direct smooth Poincaré investigations belong in `papers/investigations-1/`. Earlier coordinate and double-copy studies are preserved in `papers/initial-investigations/`. Number folders independently within each collection. Do not treat an initial study as direct conjecture research merely because it supplies background machinery. Preserve stable task IDs when folders move.

From 27 November 2026 a second direct series, `papers/investigations-2/`, holds the investigations of the [second master](papers/master-2/README.md), `papers/master-2/`. Its [README](papers/investigations-2/README.md) carries the working rules the author stated that day and the conventions for its sessions. An investigation of the pole-form frame, or one set up under those rules, belongs there; other direct investigations stay in the first series. Added by Claude (Anthropic, `claude-fable-5-2`) at the author's instruction when the second series was set up.

From 4 December 2026 a third direct series, `papers/investigations-3/`, organizes the conjecture as a classification of cases. Its [README](papers/investigations-3/README.md) defines format, level, class and the status of a case, and its [case atlas](papers/investigations-3/01_case_atlas/README.md) holds the one ledger of cases. An investigation whose result is a change in the status of named cases, or a statement about how such a classification ends, belongs there. Since the same day the [third master](papers/master-3/README.md) leads the series in one sequence, and the working rules of the second series apply to it. Added by Claude (Anthropic, `claude-fable-5-2`) at the author's instruction when the third series was set up.

## Claude sessions

Added 26 November 2026 (America/New_York) by Claude (Anthropic, `claude-fable-5-2`) at the author's instruction, when [investigation 08](papers/investigations-1/08_cut_geometry_and_chirality/README.md) was set up. The author stated that for Claude sessions Fable and Opus stand in the relation of Astra and Sol. Where this workflow and the [model workflow](GPT_RESEARCH_MODEL_WORKFLOW.md) name Astra/ultra as lead and for B tasks, a Claude session uses Fable at its maximum effort; where they name `gpt-6.2-sol`/ultra for bounded E packets, it uses Opus at its maximum effort. Everything else in both workflows applies unchanged: the author's selected lead takes precedence, helpers get frozen requests and disjoint outputs, only the lead edits shared registers, and the model and effort actually used are recorded.

## Patterns to avoid

Added 1 December 2026 for Edward B. Baker III by Claude (Anthropic, `claude-fable-5-2`), at the author's request. [AVOID.md](AVOID.md) lists patterns and traps observed in this repository, each with the place it was seen and what to do instead. Read it before writing an overview or a plan and before a contest review, and name it among the files a launch prompt asks a lead to read. A session that meets a new trap adds a dated entry there with a link to its evidence.
