import Foundation

/// A named section inside a ``Workbook``.
public struct Chapter: Identifiable, Hashable, Sendable, Codable {
    public let id: UUID
    /// Section title shown in outlines and browsers.
    public var title: String
    /// Optional supporting copy for the chapter.
    public var summary: String
    /// Ordered pages belonging to this chapter.
    public var pages: [Page]

    /// Creates a chapter with the given title and pages.
    public init(
        title: String,
        summary: String = "",
        pages: [Page] = [],
        id: UUID = UUID()
    ) {
        self.id = id
        self.title = title
        self.summary = summary
        self.pages = pages
    }

    /// Appends a page to the end of the chapter.
    public mutating func append(_ page: Page) {
        pages.append(page)
    }
}
