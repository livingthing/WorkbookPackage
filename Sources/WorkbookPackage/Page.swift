import Foundation

/// A single unit of content inside a ``Chapter``.
public struct Page: Identifiable, Hashable, Sendable, Codable {
    public let id: UUID
    /// Page title used in lists and navigation titles.
    public var title: String
    /// Markdown-friendly body text for the page.
    public var body: String

    /// Creates a page with a title and body.
    public init(
        title: String,
        body: String,
        id: UUID = UUID()
    ) {
        self.id = id
        self.title = title
        self.body = body
    }
}
