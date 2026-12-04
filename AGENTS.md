# Curio project working notes

## Project decision — November 19, 2026

The user has stopped pursuing the desktop-pet / Exercising Companion app. Focus development on the photo-invitation and shared-journal project in this repository. Its previously confirmed name is Curio; the user also refers to it as Quro. Do not rename the project or repository solely because of a transcription variation. Preserve the user's wording in dialogue quotations.

Do not resume Exercising Companion development unless the user explicitly requests it. Retain its existing repository and history.

## Required AI dialogue workflow

Starting with the November 19, 2026 instruction, record every subsequent user instruction in `docs/ai-dialogue/Curio_AI_Dialogue.md` as part of handling that instruction.

1. Append the user's original instruction verbatim, preserving language, spelling and punctuation. Do not silently correct names or transcription errors. Clearly label any excerpt if the complete message is unavailable; never invent missing text.
2. If the instruction is in Chinese, add a brief English summary of the user's request, approximately one sentence. Apply this to mixed-language instructions whose main language is Chinese as well.
3. Add a brief English summary of the assistant's response/actions, approximately one sentence. Describe actual results and distinguish proposals, attempted actions and verified completion.
4. Keep entries chronological and dated using the user's timezone, America/New_York, when dates are known. Do not duplicate already recorded instructions.
5. Update the dialogue during the same task, and commit/push repository changes within the user's established authorization. If saving or pushing fails, report it accurately rather than claiming the instruction was recorded remotely.

Use this compact format:

### YYYY-MM-DD — Short topic

**User instruction (verbatim)**
> Original text.

**User request summary (English):** One sentence, required for Chinese instructions.

**Assistant response summary (English):** One sentence describing the response and outcome.

This note records the user's explicit ongoing preference; it does not authorize inventing conversation history or recording credentials/secrets in a public repository.

## Required records for every AI repository change

This root file governs the entire CURIO repository, including the Xcode project. Read the root README for the current scope. Use the latest explicit owner decision for intended behavior, current source for implemented behavior, and dated test evidence for verified behavior. If they differ, record the conflict and the evidence. A mockup, an old checklist or a passing build alone cannot settle a product decision.

For every interaction, append the dialogue under the workflow above. When that interaction changes tracked files (including documentation, tests, assets or the dialogue alone), update all three records in the same change set:

1. **Project conversation** — append once to `docs/ai-dialogue/Curio_AI_Dialogue.md`. Preserve the available user wording, English request summary when applicable, action/outcome, checks and outstanding issues. Redact secrets. The two Round One logs are historical records, not alternative destinations.
2. **References used** — append a dated task entry under “Reference use by change” in `SOURCES.md`. Name each external reference, skill, copied/adapted asset or code document actually used and what it informed. Link to an existing catalog entry or upstream URL. Record the upstream revision/license when known and relevant. List internal evidence by path. If no external material was used, say so.
3. **Version history** — append a dated entry in `VERSION_HISTORY.md` with the same date and topic, affected files or feature, change, verification and open gaps. Link the matching dialogue and sources. Label documentation-only changes and external studies explicitly. Refer to earlier commits where useful; the new entry does not need its own future commit hash.
4. Before delivery, review the diff against the three records, check affected links, update any live status or requirement contradicted by the change, and verify the published result if authorized to push. Preserve dated evidence. These three bookkeeping edits form one task and do not generate recursive entries. Multiple requests handled together may share one version/source entry if each request is identifiable in the dialogue.

A request explicitly limiting writes takes precedence. For a read-only request, do not write; if only dialogue edits are authorized, record the scope there.


### 2026-12-04 — Round 2 interaction-test baseline

Preserve earlier decisions and dialogue. When a decision changes, append a dated entry stating what changed, why, which earlier rule it supersedes, and whether it is decided, implemented, or tested. Label historical guidance at live entry points. For each substantial feature, backend or product-rule milestone, increment the minor project checkpoint within the current round (after 2.6 comes 2.7). Start a new major number when the owner identifies a new round. Routine fixes and documentation still receive Git commits and ledger entries under the current checkpoint. Record the commit link when available. Use verified evidence for backfills and identify retrospective numbering.
