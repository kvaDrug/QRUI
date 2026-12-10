//
//  SampleQRImage.swift
//  QRUI
//

#if DEBUG
import SwiftUI
import UIKit

extension Image {
  /// Sample QR code image (`ptp.png`) for previews only. Based on MobileXapps answer on reddit:
  /// https://www.reddit.com/r/swift/s/WweZ9SJtCZ
  static var previewQR: Image {
    let url = URL(fileURLWithPath: #filePath)
      .deletingLastPathComponent()
      .appendingPathComponent("PreviewAssets/ptp.png")

    guard let uiImage = UIImage(contentsOfFile: url.path) else {
      return Image(systemName: "qrcode")
    }
    return Image(uiImage: uiImage)
  }
}
#endif
