#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
src='prototype/round1/cuiro round1/cuiro round1'
{
cat <<'SWIFT'
import Foundation
import CoreGraphics
struct JournalNoteFormat: Codable {}
enum JournalShapeKind: String, Codable { case rectangle }
SWIFT
sed -n '/^struct JournalMark: /,/^    var effectiveOffset:/{ /var effectiveOffset:/!p; }' "$src/JournalArt.swift"
echo '}'
sed -n '/^enum JournalLayerOrder {/,/^}/p' "$src/CurioStore.swift"
sed -n '/^    struct Photo: Decodable {/,/^    }/p; /^    struct Element: Decodable {/,/^    }/p; /^    struct Interior: Decodable {/,/^    }/p' "$src/CurioCloud.swift"
cat <<'SWIFT'
let photos = (0..<9).map { Photo(id: UUID(), authorID: String($0), authorLabel: "Guest", acceptedAt: Date(), imagePath: "") }
func element(_ name: String, _ order: Int64) -> Element {
    let mark = JournalMark(id: UUID(), photoOwner: "0", author: "0", art: .sticker(name: name, assetName: nil, rect: .zero))
    return Element(payload: mark, revision: 1, layerOrder: order)
}
let a = element("a", 1024), b = element("b", 2048), c = element("c", -1024)
let pose = JournalMark(id: UUID(), photoOwner: "0", author: "0", art: .note(text: "", style: "photo-transform", rect: .zero), rotationDegrees: 23, scale: 1.35)
var rows = [c,a,b,Element(payload: pose, revision: 1, layerOrder: 3072)]
var expected = [c.payload.id] + photos.map(\.id) + [a.payload.id,b.payload.id]
func read() -> [JournalMark] {
    let all = Interior(photos: photos, elements: rows).orderedMarks
    let transform = all.first { $0.id == pose.id }!
    precondition(transform.scale == 1.35 && transform.rotationDegrees == 23)
    let stack = all.filter(JournalLayerOrder.visible)
    precondition(stack.map(\.id) == expected)
    return stack
}
func step(_ id: UUID, _ forward: Bool) throws {
    let i = expected.firstIndex(of: id)!, j = i + (forward ? 1 : -1)
    let moved = JournalLayerOrder.moved(id: id, in: read(), forward: forward)
    guard expected.indices.contains(j) else { precondition(moved == nil); return }
    expected.swapAt(i, j)
    let saved = try JSONDecoder().decode(JournalMark.self, from: JSONEncoder().encode(moved!))
    rows.removeAll { $0.payload.id == id }
    rows.append(Element(payload: saved, revision: 2, layerOrder: 4096))
    _ = read()
}
let photo = photos.last!.id
try step(photo, true)
precondition(expected.suffix(3) == [a.payload.id, photo, b.payload.id])
for id in [photo, a.payload.id] {
    for forward in [true,false,true,false] {
        for _ in 0...expected.count { try step(id, forward) }
    }
}
for _ in 0..<200 { try step(expected[0], true) }
print("PASS: intermediate placement, both limits, repeated moves, pose and reload")
SWIFT
} | swift -module-cache-path "${TMPDIR:-/tmp}/curio-layer-modules" -
