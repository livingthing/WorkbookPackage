# Getting started

Add WorkbookPackage to an Xcode project and present a workbook in minutes.

## Add the package in Xcode

1. Choose **File → Add Package Dependencies…**
2. Paste the repository URL:
   `https://github.com/livingthing/WorkbookPackage.git`
3. Prefer **Up to Next Major Version** from `1.0.0`.
4. Add the `WorkbookPackage` product to your app target.

You can also open this package on its own: double-click `Package.swift`, or
drag the folder onto the Xcode dock icon.

## Build a workbook

```swift
import WorkbookPackage

var workbook = Workbook(
    title: "Concurrency",
    summary: "Async/await and actors."
)

workbook.append(
    Chapter(
        title: "Async/Await",
        pages: [
            Page(
                title: "Suspending functions",
                body: "Mark asynchronous work with `async` and call it with `await`."
            )
        ]
    )
)
```

## Present it with SwiftUI

```swift
import SwiftUI
import WorkbookPackage

struct LessonView: View {
    var body: some View {
        WorkbookBrowser(workbook: .sample)
    }
}
```

Xcode Previews work out of the box — open `WorkbookBrowser.swift` and use the
canvas.

## Explore interactively

Open `Playgrounds/GettingStarted.playground` while the package scheme is
active and enable **Build Active Scheme** in the File inspector so the
playground can `import WorkbookPackage`.
