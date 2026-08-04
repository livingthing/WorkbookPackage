import Foundation
import WorkbookPackage

// Enable "Build Active Scheme" in the File inspector so this playground
// can import WorkbookPackage while the package scheme is selected.

let workbook = Workbook.sample

print("Title: \(workbook.title)")
print("Chapters: \(workbook.chapters.count)")
print("Pages: \(workbook.pageCount)")

if let first = workbook.page(atGlobalIndex: 0) {
    print("First page: \(first.title)")
    print(first.body)
}

for chapter in workbook.chapters {
    print("\n# \(chapter.title)")
    for page in chapter.pages {
        print("  - \(page.title)")
    }
}
