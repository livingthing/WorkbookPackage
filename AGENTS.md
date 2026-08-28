# WorkbookPackage

A Swift 6.0 library (`swift-tools-version: 6.0`) exposing a `Workbook` / `Chapter` / `Page`
content model plus a SwiftUI `WorkbookBrowser`. It ships as a single library product with no
external SwiftPM dependencies.

## Cursor Cloud specific instructions

- Toolchain: Swift 6.0.3 is preinstalled at `/usr/share/swift` and is on `PATH` for login and
  interactive shells (via `/etc/profile.d/swift.sh` and `~/.bashrc`). This matches CI, which
  pins Swift `6.0` (see `.github/workflows/ci.yml`). If `swift` is ever missing from a
  non-login shell, use the absolute path `/usr/share/swift/usr/bin/swift`.
- Build: `swift build --build-tests`. Test: `swift test --parallel`. These are the exact
  commands CI runs.
- Tests use the Swift Testing framework (`import Testing`, `@Test`/`#expect`), which is bundled
  with the toolchain — no extra dependency is needed.
- Linux caveat (non-obvious): `Sources/WorkbookPackage/WorkbookBrowser.swift` is wrapped in
  `#if canImport(SwiftUI)`, so the SwiftUI views and `#Preview`s are compiled out on Linux.
  `swift build`/`swift test` on this VM therefore validate only the `Foundation`-based model
  layer (`Workbook`, `Chapter`, `Page`, Codable). Building/previewing the SwiftUI UI requires
  macOS/Xcode and cannot be verified in this Linux environment.
- No lint tooling is configured (no SwiftLint config in the repo); `swift build` is the
  effective compile/type check.
- This is a library with no executable product, so there is no `swift run` target. To smoke-test
  the API, add a throwaway executable package that depends on this one via `.package(path:)` and
  reference the product with the path-derived package identity (the checkout directory name),
  not `"WorkbookPackage"`.
