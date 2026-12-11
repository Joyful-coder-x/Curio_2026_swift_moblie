# Curio — owner/user physical iPhone checklist

## Main 2.17 · December 11 · pending device acceptance

Record both builds, accounts, time and actual results. Use two phones and separate accounts.

1. Publish on A. Confirm B can find the public cover and join with one photo.
2. Confirm both screens show two photos. Edit separate elements and check placement and order after refresh and reopening.
3. Return from the background and record time to usable content. Check for missing photos.
4. With nine members, check that another join is blocked while members can still decorate before expiry.
5. At one hour, verify read-only access from Mine and disappearance from Active. Check that an unjoined account cannot read the member page.

## Historical local prototype checklist

The following Inbox and ten-minute cases describe the earlier local prototype.

Scope: current local workflow and real-world usability, no database stress. All cases NOT RUN in this review.
Codex in Xcode can inspect Simulator; it cannot see or operate your physical iPhone. It can prepare instructions and consume your screenshots/results. Do not delegate tactile/camera/privacy perception judgments to a simulated pass.

## Before testing
- Record iPhone model/iOS, tested commit/build and fixture identity.
- Use non-sensitive photos and fresh demo fixtures. In-memory state resets on relaunch; this is the current known implementation boundary, not a persistence pass.
- Capture screenshots or a brief screen recording for failures; redact personal library/photos before committing evidence.
- Rate each item PASS / FAIL / UNSURE with “expected / what happened / steps to repeat.”

## A. Real camera and photo experience
| ID | You do | Check |
| --- | --- | --- |
| U01 | First camera permission: allow, then separate fresh test deny; return from Settings if needed | Clear explanation, recoverable state; no blank/black screen |
| U02 | Take portrait/landscape/selfie, retake/cancel, crop/save | Orientation correct, preview matches saved crop, no double presentation; Dec 1 camera fix proven physically |
| U03 | Use Photo Library incl limited selection, HEIC, screenshot, panorama, iCloud-only photo | Understandable loading/cancel/error; correct selected image and no unexpected library-wide access |
| U04 | Pinch/drag crop with one/two hands and large fingers | Easy to position; no jumping, empty edges or controls too close to system gestures |
| U05 | Answer a call/lock phone/background during camera/crop | Return safely without accidental publish or loss of clarity |
| U06 | Repeated real photos on an older/smaller phone | Heat, battery, slowdown and memory exits noted; phone performance not inferred from Simulator |

## B. Can a first-time person understand Curio?
Ask a classmate to try without explaining buttons; get consent before recording.
| ID | Task | Questions to record |
| --- | --- | --- |
| U10 | Open Home and choose an invitation | Can they explain what Curio is and what photo they should contribute? |
| U11 | Create a thread and choose Public/Private | Can they predict who sees it, who can chat, and whether their photo can be withdrawn? Current private backend is NOT secure—use demo data |
| U12 | Pick → crop → confirm → submit | Is “Use square crop”, “Use this photo”, final publish/join distinction clear? Any accidental acceptance? |
| U13 | Open as visitor then as local member | Do “view”, “contribute/join”, and “follow” feel distinct? |
| U14 | Check Home/Inbox/Mine | Does Inbox mean incoming invitations, member activity or messages to them? Record confusion before choosing F04 |
| U15 | Inspect 1/4/9 photo covers and incomplete archived journal | Are color blocks mistaken for actual photos? Do empty slots look intentional? |
| U16 | View own and another contributor's journal | Understand own photo centered and shared journal identity? |
| U17 | Find old conversation | Can they discover retained chat and distinguish archived read-only state? |
| U18 | Wait through actual 10-minute deadline | Understand countdown, full vs expired, archival and lost ability to join/chat? |

## C. Physical usability/style
- U20: One-handed reach, tab switching and back/swipe gestures: no awkward reach or accidental actions.
- U21: Read outdoors/low brightness; light/dark modes; assess plum/warm paper contrast and photo fidelity.
- U22: Increase system text size; enable VoiceOver and Reduce Motion; use real keyboard/dictation if available. Controls readable and focus order sensible.
- U23: Open long prompts, emoji, larger keyboard and smallest phone layout; final action stays reachable.
- U24: Use for five minutes: rate clutter, calmness, photo emphasis, originality and legibility 1–5; name the exact screen/element causing dislike.
- U25: Verify system share sheet and any real app link behavior only if implemented; record missing link redemption as NOT IMPLEMENTED, never assume OS sharing proves access control.

## What this list does not prove
Switching A–J in one process is not two independent clients. The current local demo cannot prove real shared state, remote privacy, cloud persistence or concurrent ninth-slot acceptance. Those need a separate Firebase acceptance pass later.

## Report back to Codex
Test ID:
Phone/iOS/build/commit:
User/account fixture:
Steps:
Expected:
Observed:
Screenshot/video (optional and redacted):
Impact (blocks use / confusing / cosmetic):
