import SwiftUI
import UIKit
import ImageIO

struct JournalDeadlineColors {
    let paper: Color
    let caption: Color

    init(expiresAt: Date, now: Date, archived: Bool = false) {
        let progress = archived ? 1 : CurioThread.deadlineProgress(expiresAt: expiresAt, now: now)
        paper = .deadlinePaper(progress: progress)
        // White only reaches sufficient contrast near the dark end of the brown gradient.
        caption = progress >= 0.85 ? .white : (progress > 0.55 ? .black : .curioInk)
    }
}

struct ThreadPolaroid: View {
    let store: CurioStore
    let thread: CurioThread
    var width: CGFloat = 166
    var showsMetadata = true
    var archived = false

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { clock in
            card(at: clock.date)
        }
    }

    private func card(at now: Date) -> some View {
        let colors = JournalDeadlineColors(expiresAt: thread.expiresAt, now: now, archived: archived)
        let status = statusText(at: now)
        return VStack(alignment: .leading, spacing: 7) {
            VStack(spacing: 0) {
                ThreadCollage(
                    photos: archived ? thread.archivedCoverSlots : thread.photos.map(Optional.some),
                    isArchived: archived
                )
                .frame(width: width - 16, height: width - 16)
                .padding(.horizontal, 7)
                .padding(.top, 7)

                Text(thread.prompt)
                    .font(.curio(.subheadline, size: 15).italic())
                    .foregroundStyle(colors.caption)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.82)
                    .frame(maxWidth: .infinity, minHeight: 38)
                    .padding(.horizontal, 5)
            }
            .frame(width: width)
            .background(colors.paper)
            .overlay(Rectangle().stroke(Color.curioEdge, lineWidth: 1))
            .shadow(color: .black.opacity(0.06), radius: 2, y: 1)

            if showsMetadata {
                HStack(spacing: 5) {
                    Text(String(store.name(for: thread.creatorID).prefix(1)))
                        .font(.curio(.caption2).weight(.semibold))
                        .frame(width: 19, height: 19)
                        .background(Color.curioAvatar, in: Circle())
                    Text(store.name(for: thread.creatorID))
                        .font(.curio(.caption).weight(.semibold))
                    Spacer(minLength: 2)
                }
                .foregroundStyle(Color.curioInk)

                Text("\(thread.participantCount)/9 · \(status)")
                    .font(.curio(.caption2))
                    .foregroundStyle(Color.curioSecondary)
            }
        }
        .frame(width: width, alignment: .leading)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(thread.prompt), by \(store.name(for: thread.creatorID)), \(thread.participantCount) of 9 people, \(status)")
    }

    private func statusText(at now: Date) -> String {
        if now >= thread.expiresAt { return "Saved" }
        if thread.isFull { return "Full" }
        let minutes = max(1, Int(ceil(thread.expiresAt.timeIntervalSince(now) / 60)))
        return "\(minutes) min left"
    }


}

struct ThreadCollage: View {
    let photos: [CurioPhoto?]
    var isArchived = false
    @State private var archiveColors: [UInt] = []

    private var samplePhotos: [CurioPhoto] {
        guard isArchived, actualCount < 9 else { return [] }
        return photos.compactMap { $0 }.filter { $0.imageData != nil }
    }

    var body: some View {
        GeometryReader { geometry in
            let columns = Array(repeating: GridItem(.flexible(), spacing: 1), count: dimension)
            LazyVGrid(columns: columns, spacing: 1) {
                ForEach(Array(displaySlots.enumerated()), id: \.offset) { index, photo in
                    CollageCell(
                        photo: photo,
                        placeholderColor: photo == nil ? placeholderColor(at: index) : .clear
                    )
                    .frame(height: cellLength(for: geometry.size.width))
                }
            }
            .frame(width: geometry.size.width, height: geometry.size.height, alignment: .top)
            .clipped()
        }
        .aspectRatio(1, contentMode: .fit)
        .task(id: samplePhotos.map(\.id)) {
            let inputs = samplePhotos.compactMap { photo in
                photo.imageData.map { (id: photo.id, data: $0) }
            }
            let colors = inputs.isEmpty ? [] : await ArchivePalette.shared.colors(for: inputs)
            guard !Task.isCancelled else { return }
            archiveColors = colors
        }
    }

    private var actualCount: Int { photos.compactMap { $0 }.count }
    private var dimension: Int {
        if isArchived || actualCount >= 5 { return 3 }
        if actualCount >= 2 { return 2 }
        return 1
    }
    private var slotCount: Int { dimension * dimension }
    private var displaySlots: [CurioPhoto?] {
        if isArchived { return Array((photos + Array(repeating: nil, count: 9)).prefix(9)) }
        var slots = photos
        while slots.count < slotCount { slots.append(nil) }
        return Array(slots.prefix(slotCount))
    }

    private func cellLength(for width: CGFloat) -> CGFloat {
        (width - CGFloat(dimension - 1)) / CGFloat(dimension)
    }

    private func placeholderColor(at index: Int) -> Color {
        if isArchived { return archiveFill(at: index) }
        let palette = ["gold", "ochre", "rose", "green", "blue", "orange", "plum", "mint", "yellow"]
        let seed = photos.compactMap { $0?.userID.unicodeScalars.first?.value }.reduce(UInt32(index + 1), +)
        return Color.curio(palette[Int(seed) % palette.count])
    }

    private func archiveFill(at index: Int) -> Color {
        let vacancy = photos.prefix(index).filter { $0 == nil }.count
        if !archiveColors.isEmpty {
            return Color(hex: archiveColors[vacancy % archiveColors.count])
        }
        let demoColors = photos.compactMap { $0?.colorName }
        return demoColors.isEmpty ? Color.curioPaper : Color.curio(demoColors[vacancy % demoColors.count])
    }
}

/// Sample immutable photo IDs once per cover, away from SwiftUI's main actor.
actor ArchivePalette {
    static let shared = ArchivePalette()
    private let cache = NSCache<NSString, NSArray>()

    private init() {
        cache.countLimit = 128
    }

    func colors(for photos: [(id: UUID, data: Data)]) -> [UInt] {
        let key = photos.map { $0.id.uuidString }.joined(separator: "-")
        if let cached = cache.object(forKey: key as NSString) as? [UInt] { return cached }
        var buckets: [Int: Bucket] = [:]
        for photo in photos {
            guard !Task.isCancelled else { return [] }
            sample(photo.data, into: &buckets)
        }

        // Rank by area, with a stable tie break for equally common colors.
        let ranked = buckets.sorted {
            if $0.value.count == $1.value.count { return $0.key < $1.key }
            return $0.value.count > $1.value.count
        }
        guard let largest = ranked.first?.value.count else { return [] }
        var palette = ranked.prefix(5).filter { $0.value.count * 20 >= largest }.map { $0.value.rgb }

        // Shuffle once per photo set. Swift's hashValue changes between launches.
        var seed = key.utf8.reduce(UInt64(14695981039346656037)) { ($0 ^ UInt64($1)) &* 1099511628211 }
        for index in palette.indices.dropFirst().reversed() {
            seed = seed &* 6364136223846793005 &+ 1
            palette.swapAt(index, Int((seed >> 32) % UInt64(index + 1)))
        }
        cache.setObject(palette as NSArray, forKey: key as NSString)
        return palette
    }

    private struct Bucket {
        var count = 0
        var red = 0
        var green = 0
        var blue = 0

        var rgb: UInt {
            UInt((red / count) << 16 | (green / count) << 8 | (blue / count))
        }
    }

    private func sample(_ data: Data, into buckets: inout [Int: Bucket]) {
        let side = 32
        let options: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceThumbnailMaxPixelSize: 64,
            kCGImageSourceCreateThumbnailWithTransform: true
        ]
        guard let source = CGImageSourceCreateWithData(data as CFData, nil),
              let image = CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary),
              let space = CGColorSpace(name: CGColorSpace.sRGB),
              let context = CGContext(data: nil, width: side, height: side, bitsPerComponent: 8,
                                      bytesPerRow: side * 4, space: space,
                                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue |
                                          CGBitmapInfo.byteOrder32Big.rawValue),
              let pixels = context.data?.assumingMemoryBound(to: UInt8.self) else { return }

        // Give each contribution equal weight, regardless of the original resolution.
        context.interpolationQuality = .none
        context.draw(image, in: CGRect(x: 0, y: 0, width: side, height: side))
        withExtendedLifetime(context) {
            for i in stride(from: 0, to: side * side * 4, by: 4) where pixels[i + 3] >= 250 {
                let r = Int(pixels[i])
                let g = Int(pixels[i + 1])
                let b = Int(pixels[i + 2])
                let key = (r >> 5) << 6 | (g >> 5) << 3 | (b >> 5)
                var bucket = buckets[key, default: Bucket()]
                bucket.count += 1
                bucket.red += r
                bucket.green += g
                bucket.blue += b
                buckets[key] = bucket
            }
        }
    }
}

struct CollageCell: View {
    let photo: CurioPhoto?
    let placeholderColor: Color

    var body: some View {
        ZStack {
            if let photo {
                Color.curio(photo.colorName)
                if let imageData = photo.imageData, let image = UIImage(data: imageData) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                } else {
                    Image(systemName: photo.symbol)
                        .resizable()
                        .scaledToFit()
                        .padding(8)
                        .foregroundStyle(.white.opacity(0.92))
                }
            } else {
                placeholderColor
            }
        }
        .clipped()
    }
}

struct CompactThreadThumbnail: View {
    let thread: CurioThread

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { clock in
            let progress = CurioThread.deadlineProgress(expiresAt: thread.expiresAt, now: clock.date)
            let paperColor = Color.deadlinePaper(progress: progress)
            VStack(spacing: 0) {
                ThreadCollage(photos: thread.photos.map(Optional.some))
                    .frame(width: 49, height: 49)
                    .padding(.horizontal, 3)
                    .padding(.top, 3)
                paperColor.frame(height: 4)
            }
            .frame(width: 55, height: 55)
            .background(paperColor)
            .overlay(Rectangle().stroke(Color.curioEdge, lineWidth: 1))
        }
        .accessibilityHidden(true)
    }
}

struct PhotoTile: View {
    let photo: CurioPhoto
    let name: String

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color.curio(photo.colorName)
                if let imageData = photo.imageData, let image = UIImage(data: imageData) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: geometry.size.width, height: geometry.size.height)
                } else {
                    Image(systemName: photo.symbol)
                        .resizable()
                        .scaledToFit()
                        .padding(geometry.size.width * 0.24)
                        .foregroundStyle(.white)
                }
                if !name.isEmpty {
                    Text(name)
                        .font(.curio(.caption).bold())
                        .foregroundStyle(.white)
                        .shadow(radius: 2)
                        .padding(8)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                }
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
            .clipped()
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(name.isEmpty ? "Photo" : "\(name)'s photo")
    }
}
