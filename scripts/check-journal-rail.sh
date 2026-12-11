#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
source_file='prototype/round1/cuiro round1/cuiro round1/JournalArt.swift'
{
echo 'import Foundation'
sed -n '/^struct JournalRailScale {/,/^}/p' "$source_file"
sed -n '/^    private enum Grab {/,/^    }/p; /^    private func startGrab(/,/^    }/p' "$source_file"
cat <<'SWIFT'
// Two photos, 40 points of paper below the caption. The old ratio was 40/80.
let two = JournalRailScale(photoCount: 2, height: 394)
let end = JournalRailScale.endOffset(cardBottom: 740, shelfTop: 700, offset: 0, fullRange: 80)
precondition(end == 40)
for (offset, expected): (CGFloat, CGFloat) in [(0, 0), (20, 40), (40, 80), (60, 80)] {
    let progress = JournalRailScale.readProgress(offset: offset, end: end, measured: true)
    precondition(progress * two.travel == expected)
    precondition(two.progress(at: 17 + expected) * end == min(offset, end))
}
let fits = JournalRailScale.endOffset(cardBottom: 680, shelfTop: 700, offset: 0, fullRange: 16)
precondition(fits == 0 && JournalRailScale.readProgress(offset: 0, end: fits, measured: true) == 1)
precondition(JournalRailScale.endOffset(cardBottom: nil, shelfTop: 700, offset: 0, fullRange: 80) == 80)
precondition(JournalRailScale.endOffset(cardBottom: 810, shelfTop: 700, offset: 0, fullRange: 80) == 80)
precondition(JournalRailScale.endOffset(cardBottom: 740, shelfTop: 620, offset: 0, fullRange: 160) == 120)
print("Two-photo caption edge, short page and shelf checks passed")
// Two and three prints: a visible caption must reach the last brown segment
// even when the scroll container still reports extra space below the paper.
for count in [2, 3] {
    let scale = JournalRailScale(photoCount: count, height: 394)
    let offset = CGFloat(count - 1) * 100
    for gap: CGFloat in [-30, 0, 50] {
        let limit = JournalRailScale.endOffset(cardBottom: 730 + gap, shelfTop: 730,
                                               offset: offset, fullRange: offset + 100)
        let progress = JournalRailScale.readProgress(offset: offset, end: limit, measured: true)
        if gap <= 0 { precondition(progress * scale.travel == CGFloat(count * 40)) }
        else { precondition(progress < 1 && limit == offset + gap) }
    }
}
print("Visible caption and obscured caption checks passed for two and three prints")
for count in 1...9 {
    let scale = JournalRailScale(photoCount: count, height: 394)
    for position: CGFloat in [0, 0.5, 1] {
        let thumb = position * scale.travel
        for delta: CGFloat in [-16, 0, 16] {
            let touch = thumb + 17 + delta
            guard case let .active(grab) = startGrab(at: touch, thumbY: thumb, travel: scale.travel)
                else { fatalError("Thumb rejected") }
            precondition(abs(scale.progress(at: touch - grab) - position) < 0.001)
        }
        if count < 9 {
            guard case .locked = startGrab(at: scale.travel + 37, thumbY: thumb, travel: scale.travel)
                else { fatalError("Locked track accepted a drag") }
            let next = JournalRailScale(photoCount: count + 1, height: 394)
            let offset = position * CGFloat(count * 240)
            let newRange = CGFloat((count + 1) * 240)
            let newY = 17 + next.travel * offset / newRange
            precondition(abs(next.progress(at: newY) * newRange - offset) < 0.001)
        }
    }
}
print("Thumb, locked track and photo growth checks passed")
for height: CGFloat in [34, 220, 434, 741] {
    for count in 0...10 {
        let scale = JournalRailScale(photoCount: count, height: height)
        precondition(scale.unlocked == min(count, 9))
        precondition(abs(scale.travel - (height - 34) * CGFloat(min(count, 9)) / 9) < 0.001)
        precondition(scale.progress(at: -10) == 0)
        precondition(scale.progress(at: height) == (scale.travel > 0 ? 1 : 0))
        guard scale.travel > 0 else { continue }
        for p: CGFloat in [0, 0.25, 0.5, 0.75, 1] {
            let offset = p * 600
            let newRange: CGFloat = 840
            let y = 17 + offset / newRange * scale.travel
            precondition(abs(scale.progress(at: y) * newRange - offset) < 0.001)
            precondition(abs(scale.progress(at: 17 + p * scale.travel) - p) < 0.001)
        }
    }
}
print("Journal rail scale checks passed")
SWIFT
} | swift -module-cache-path "${TMPDIR:-/tmp}/curio-rail-modules" -
