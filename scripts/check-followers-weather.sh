#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
app='prototype/round1/cuiro round1/cuiro round1'
{
echo 'import Foundation'
sed -n '/^struct CurioDirectoryEntry:/,/^}/p; /^enum JournalAudience:/,/^}/p' "$app/CurioStore.swift"
sed -n '/^struct DailyWeather {/,/^}/p' "$app/CurioWeather.swift"
cat <<'SWIFT'
for following in [true, false] {
    for follower in [true, false] {
        let person = CurioDirectoryEntry(id: "A", name: "Fixture", following: following, follower: follower)
        precondition(person.mutual == (following && follower))
        precondition(JournalAudience.everyone.allows(followsCreator: following, followedByCreator: follower))
        precondition(JournalAudience.followers.allows(followsCreator: following, followedByCreator: follower) == following)
        precondition(JournalAudience.mutuals.allows(followsCreator: following, followedByCreator: follower) == person.mutual)
    }
}
let url = DailyWeather.requestURL(latitude: 52.51234, longitude: -73.98765)!
let items = URLComponents(url: url, resolvingAgainstBaseURL: false)!.queryItems!
precondition(items.first { $0.name == "latitude" }?.value == "52.5")
precondition(items.first { $0.name == "longitude" }?.value == "-74.0")
precondition(items.first { $0.name == "timezone" }?.value == "auto")
precondition(DailyWeather.requestURL(latitude: 91, longitude: 4) == nil)
for (code, symbol) in [(0,"sun.max"), (2,"cloud.sun"), (45,"cloud.fog"), (80,"cloud.rain"),
                       (71,"cloud.snow"), (95,"cloud.bolt.rain")] {
    let data = Data("{\"daily\":{\"weather_code\":[\(code)]}}".utf8)
    let actual = try DailyWeather.decode(data)
    precondition(actual?.symbol == symbol)
}
let missing = try DailyWeather.decode(Data(#"{"daily":{"weather_code":[null]}}"#.utf8))
precondition(missing == nil && DailyWeather(code: 100) == nil)
print("Audience, mutual state, rounded coordinates, weather decoding and fallback checks passed")
SWIFT
} | swift -module-cache-path "${TMPDIR:-/tmp}/curio-preview-modules" -
