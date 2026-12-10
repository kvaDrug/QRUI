//
//  QRCodeImage.swift
//  QRUI
//
//  Created by Uladzimir Kelin on 19/05/2026.
//

import SwiftUI
import UIKit

/// Shows a QR code to the user, with optional engaging animation which increases conversions.
///
/// - Specify ImageResource, Image or View for QR code.
/// - Supports `.foregroundStyle()`, layout direction and color scheme.
/// - Provides default `Layout` suited for the platform, which might be customized.
///
/// - Note: The QR code must be provided externally, there's no built in QR generator.
public struct QRCodeImage<QRImage: View>: View {
  private let qrImage: QRImage

  let showsAnimation: Bool

  let layout: Layout

  public init(
    showsAnimation: Bool = false,
    layout: Layout = .default,
    @ViewBuilder image: () -> QRImage
  ) {
    self.qrImage = image()
    self.showsAnimation = showsAnimation
    self.layout = layout
  }

  public var body: some View {
    HStack(spacing: layout.horizontalSpacing) {
      if showsAnimation {
        QRScanAnimationView()
          .frame(maxHeight: layout.maxQRHeight)
      }

      qrImage
        .aspectRatio(contentMode: .fit)
        .frame(maxHeight: layout.maxImageHeight)
        .clipShape(RoundedRectangle(cornerRadius: 7, style: .continuous))
    }
  }
}

// MARK: Image initializers
public extension QRCodeImage where QRImage == Image {
  init(_ image: Image, showsAnimation: Bool = false, layout: Layout = .default) {
    self.init(showsAnimation: showsAnimation, layout: layout) {
      image.resizable()
    }
  }

  init(_ image: ImageResource, showsAnimation: Bool = false, layout: Layout = .default) {
    self.init(Image(image), showsAnimation: showsAnimation, layout: layout)
  }
}

// MARK: Configuration
public extension QRCodeImage {
  struct Layout {
    @MainActor
    public static var `default`: Layout {
      #if os(watchOS)
      Layout(horizontalSpacing: 8, maxImageHeight: 120, maxQRHeight: 50)
      #elseif os(iOS)
      if UIDevice.current.userInterfaceIdiom == .phone {
        Layout(horizontalSpacing: 12, maxImageHeight: 160, maxQRHeight: 80)
      } else {
        Layout(horizontalSpacing: 20, maxImageHeight: 200, maxQRHeight: 100)
      }
      #else
      Layout(horizontalSpacing: 20, maxImageHeight: 200, maxQRHeight: 100)
      #endif
    }

    public var horizontalSpacing: CGFloat
    public var maxImageHeight: CGFloat
    public var maxQRHeight: CGFloat

    public init(
      horizontalSpacing: CGFloat,
      maxImageHeight: CGFloat,
      maxQRHeight: CGFloat
    ) {
      self.horizontalSpacing = horizontalSpacing
      self.maxImageHeight = maxImageHeight
      self.maxQRHeight = maxQRHeight
    }
  }
}


#if DEBUG
#Preview {
  VStack {
    QRCodeImage(showsAnimation: true) {
      Image.previewQR
        .resizable()
        .background(Color.black)
    }
    .padding()
    .background(Color.white)
    .colorScheme(.light)
    
    QRCodeImage(.previewQR, showsAnimation: true)
      .padding()
      .background(Color.black)
      .colorScheme(.dark)
  }
}
#endif

