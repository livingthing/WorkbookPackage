import Foundation

/// A structured collection of learning content organized into chapters and pages.
///
/// Create a workbook, append chapters, then present it with ``WorkbookBrowser``
/// in SwiftUI, or walk the model from your own UI.
///
/// ```swift
/// var workbook = Workbook(title: "Swift Essentials")
/// workbook.append(
///     Chapter(title: "Basics", pages: [
///         Page(title: "Variables", body: "Use `let` and `var` to store values.")
///     ])
/// )
/// ```
public struct Workbook: Identifiable, Hashable, Sendable, Codable {
    public let id: UUID
    /// Human-readable title shown in navigation and DocC samples.
    public var title: String
    /// Optional subtitle used as supporting copy under the title.
    public var summary: String
    /// Ordered chapters that make up the workbook.
    public var chapters: [Chapter]

    /// Creates an empty workbook ready for chapters.
    ///
    /// - Parameters:
    ///   - title: Display name for the workbook.
    ///   - summary: Short description shown beneath the title.
    ///   - chapters: Initial chapter list; defaults to empty.
    ///   - id: Stable identity; defaults to a new UUID.
    public init(
        title: String,
        summary: String = "",
        chapters: [Chapter] = [],
        id: UUID = UUID()
    ) {
        self.id = id
        self.title = title
        self.summary = summary
        self.chapters = chapters
    }

    /// Total number of pages across every chapter.
    public var pageCount: Int {
        chapters.reduce(0) { $0 + $1.pages.count }
    }

    /// Appends a chapter to the end of the workbook.
    public mutating func append(_ chapter: Chapter) {
        chapters.append(chapter)
    }

    /// Returns the page at a global zero-based index, or `nil` if out of range.
    public func page(atGlobalIndex index: Int) -> Page? {
        guard index >= 0 else { return nil }
        var remaining = index
        for chapter in chapters {
            if remaining < chapter.pages.count {
                return chapter.pages[remaining]
            }
            remaining -= chapter.pages.count
        }
        return nil
    }
}
