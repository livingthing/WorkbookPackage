import Foundation

extension Workbook {
    /// A small sample workbook for Xcode previews, playgrounds, and tests.
    public static let sample = Workbook(
        title: "Swift Essentials",
        summary: "A short tour of language fundamentals.",
        chapters: [
            Chapter(
                title: "Getting Started",
                summary: "Values, types, and control flow.",
                pages: [
                    Page(
                        title: "Constants and Variables",
                        body: """
                        Prefer `let` unless a value must change. \
                        Swift’s type inference keeps declarations concise \
                        without hiding intent.
                        """
                    ),
                    Page(
                        title: "Optionals",
                        body: """
                        Optionals represent values that may be absent. \
                        Unwrap safely with `if let`, `guard let`, or \
                        nil-coalescing (`??`).
                        """
                    ),
                ]
            ),
            Chapter(
                title: "Structure",
                summary: "Organize code with types.",
                pages: [
                    Page(
                        title: "Structs and Classes",
                        body: """
                        Prefer structs for value semantics. Reach for classes \
                        when you need shared mutable identity or Objective-C \
                        interoperability.
                        """
                    ),
                ]
            ),
        ]
    )
}
