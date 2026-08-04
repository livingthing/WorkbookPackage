# WorkbookPackage

A lightweight workbook model and SwiftUI browser, structured for **optimal Xcode integration**.

Open `Package.swift` in Xcode to edit sources, run tests, use Canvas previews, browse DocC, and try the playground — no `.xcodeproj` required.

## Xcode workflow

| Action | How |
| --- | --- |
| Open the package | Double-click `Package.swift`, or **File → Open** |
| Run tests | Product → Test (⌘U) with the `WorkbookPackage` scheme |
| SwiftUI previews | Open `WorkbookBrowser.swift` and show the Canvas |
| Documentation | Product → Build Documentation |
| Playground | Open `Playgrounds/GettingStarted.playground`, enable **Build Active Scheme** |

### Add to an app project

1. **File → Add Package Dependencies…**
2. URL: `https://github.com/livingthing/WorkbookPackage.git`
3. Dependency rule: **Up to Next Major Version**
4. Link the **WorkbookPackage** product to your target

```swift
import SwiftUI
import WorkbookPackage

struct ContentView: View {
    var body: some View {
        WorkbookBrowser(workbook: .sample)
    }
}
```

### Local package (app + library side by side)

In your app repo:

```text
MyApp/
├── MyApp.xcodeproj
└── Packages/
    └── WorkbookPackage/   ← this package (git submodule or path)
```

Then **File → Add Package Dependencies… → Add Local…** and select `Packages/WorkbookPackage`. Xcode resolves the local package instantly and keeps previews/tests working across both targets.

## Package layout

```text
WorkbookPackage/
├── Package.swift                 ← open this in Xcode
├── Sources/WorkbookPackage/
│   ├── Workbook.swift
│   ├── Chapter.swift
│   ├── Page.swift
│   ├── WorkbookBrowser.swift     ← #Preview entry points
│   ├── Workbook+Sample.swift
│   └── Documentation.docc/       ← DocC catalog
├── Tests/WorkbookPackageTests/
└── Playgrounds/
    └── GettingStarted.playground
```

## Why this integrates cleanly with Xcode

- **Single library product** named `WorkbookPackage` — import matches the product you link
- **Automatic library type** — Xcode picks static or dynamic per client
- **Explicit Apple platforms** — correct availability and scheme destinations
- **Swift 6 language mode** — strict concurrency by default
- **DocC catalog** in-target — Product → Build Documentation just works
- **Playgrounds** at package root with `buildActiveScheme` enabled
- **`#Preview` macros** — Canvas without a host app
- **Swift Testing** — modern test runner in Xcode’s Test navigator

## Requirements

- Xcode 16+ / Swift 6.0+
- iOS 17 · macOS 14 · tvOS 17 · watchOS 10 · visionOS 1

## Command line

```bash
swift test
swift package generate-documentation --target WorkbookPackage
```

## License

MIT
