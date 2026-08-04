import Foundation
import Testing
@testable import WorkbookPackage

@Suite("Workbook")
struct WorkbookTests {
    @Test("starts empty with zero pages")
    func startsEmpty() {
        let workbook = Workbook(title: "Empty")
        #expect(workbook.chapters.isEmpty)
        #expect(workbook.pageCount == 0)
    }

    @Test("appends chapters and counts pages")
    func appendsChapters() {
        var workbook = Workbook(title: "Swift")
        workbook.append(
            Chapter(
                title: "Basics",
                pages: [
                    Page(title: "Let", body: "Immutable."),
                    Page(title: "Var", body: "Mutable."),
                ]
            )
        )

        #expect(workbook.chapters.count == 1)
        #expect(workbook.pageCount == 2)
    }

    @Test("resolves pages by global index")
    func globalIndexLookup() {
        let workbook = Workbook(
            title: "Indexed",
            chapters: [
                Chapter(
                    title: "A",
                    pages: [Page(title: "A1", body: "one")]
                ),
                Chapter(
                    title: "B",
                    pages: [
                        Page(title: "B1", body: "two"),
                        Page(title: "B2", body: "three"),
                    ]
                ),
            ]
        )

        #expect(workbook.page(atGlobalIndex: 0)?.title == "A1")
        #expect(workbook.page(atGlobalIndex: 1)?.title == "B1")
        #expect(workbook.page(atGlobalIndex: 2)?.title == "B2")
        #expect(workbook.page(atGlobalIndex: 3) == nil)
        #expect(workbook.page(atGlobalIndex: -1) == nil)
    }

    @Test("sample workbook is non-empty")
    func sampleWorkbook() {
        #expect(!Workbook.sample.chapters.isEmpty)
        #expect(Workbook.sample.pageCount > 0)
    }

    @Test("round-trips through Codable")
    func codableRoundTrip() throws {
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()
        let data = try encoder.encode(Workbook.sample)
        let decoded = try decoder.decode(Workbook.self, from: data)

        #expect(decoded.title == Workbook.sample.title)
        #expect(decoded.pageCount == Workbook.sample.pageCount)
        #expect(decoded.chapters.map(\.title) == Workbook.sample.chapters.map(\.title))
    }
}
