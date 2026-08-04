#if canImport(SwiftUI)
import SwiftUI

/// A ready-to-embed browser for a ``Workbook``.
///
/// Drop this into any SwiftUI hierarchy after adding the package in Xcode:
///
/// ```swift
/// WorkbookBrowser(workbook: .sample)
/// ```
public struct WorkbookBrowser: View {
    private let workbook: Workbook

    /// Creates a browser bound to the given workbook.
    public init(workbook: Workbook) {
        self.workbook = workbook
    }

    public var body: some View {
        NavigationStack {
            List {
                if !workbook.summary.isEmpty {
                    Section {
                        Text(workbook.summary)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }

                ForEach(workbook.chapters) { chapter in
                    Section {
                        ForEach(chapter.pages) { page in
                            NavigationLink(page.title) {
                                PageDetailView(page: page)
                            }
                        }
                    } header: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(chapter.title)
                            if !chapter.summary.isEmpty {
                                Text(chapter.summary)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .textCase(nil)
                            }
                        }
                    }
                }
            }
            .navigationTitle(workbook.title)
        }
    }
}

/// Renders a single ``Page``.
public struct PageDetailView: View {
    private let page: Page

    public init(page: Page) {
        self.page = page
    }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(page.title)
                    .font(.largeTitle.bold())
                Text(page.body)
                    .font(.body)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding()
        }
        .navigationTitle(page.title)
        #if os(iOS) || os(visionOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
    }
}

#Preview("Workbook browser") {
    WorkbookBrowser(workbook: .sample)
}

#Preview("Page detail") {
    NavigationStack {
        PageDetailView(
            page: Page(
                title: "Variables",
                body: "Use `let` for constants and `var` for mutable state."
            )
        )
    }
}
#endif
