#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
source_file='prototype/round1/cuiro round1/cuiro round1/JournalArt.swift'
{
echo 'import Foundation'
sed -n '/^struct JournalRailScale {/,/^}/p' "$source_file"
cat <<'SWIFT'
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
