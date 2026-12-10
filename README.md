# QRUI

A SwiftUI package for displaying QR codes in the apps.

<img src="Assets/demo.gif" alt="QRUI scan animation demo" width="360">

## Features

- `QRCodeImage` – shows your QR image, optionally next to the scan animation, with rounded corners and platform-aware sizing.
- `QRScanAnimationView` – standalone looping animation of a phone scanning a QR code.
- Adapts to iOS (iPhone/iPad), tvOS and watchOS via `QRCodeImage.Layout.default`.
- Supports dark mode, custom colors via `.foregroundStyle()`, and right-to-left layouts.

## Requirements

- iOS 18+, tvOS 18+, watchOS 11+
- Swift 6.4 tools

## Installation

Swift Package Manager, in `Package.swift`:

```swift
dependencies: [
  .package(url: "https://github.com/<your-account>/QRUI.git", from: "1.0.0")
],
targets: [
  .target(name: "MyApp", dependencies: ["QRUI"])
]
```

Or in Xcode: **File ▸ Add Package Dependencies…** and enter the repository URL.

## Usage

### Example

```swift
import SwiftUI
import QRUI

struct PairingView: View {
  var body: some View {
    VStack(spacing: 16) {
      Text("Scan to pair")
        .font(.headline)

      // From an asset-catalog image (ImageResource) with the scan animation
      QRCodeImage(.pairingQR, showsAnimation: true)
    }
    .padding()
  }
}
```

## License

MIT. See [LICENSE](LICENSE) for details.

