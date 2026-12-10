//
//  QRScanAnimationView.swift
//  QRUI
//
//  Created by Uladzimir on 22/10/2026.
//

import SwiftUI
import UIKit
import ConsoleLog

/// Loops animation of "iPhone scanning a QR code", acts as a tutorial and push to action.
///
/// - Color deafults to the environment: black on light scheme, whine on a dark. May be adjusted using `.foregroundStyle()`.
/// - Draws in one perfect max height which fits both iOS and watchOS, may scale down.
public struct QRScanAnimationView: View {
  @Environment(\.layoutDirection) private var layoutDirection
  
  @Environment(\.colorScheme) private var colorScheme

  public var body: some View {
    GeometryReader { geo in
      let height = min(geo.size.height, Parameters.maxHeight)
      let maxShift = height * Parameters.iPhoneShiftRatio
      PhaseAnimator(ScanPhase.allCases) { phase in
        ZStack(alignment: .center) {
          phone(height: height)
            .overlay {
              viewfinder(height: height * Parameters.viewfinderRatio)
                .scaleEffect(phase.showsViewfinder ? 1 : 0.82)
                .opacity(phase.showsViewfinder ? 1 : 0)
            }
          // offset respectes layoutDirection
            .offset(x: phase.phoneOffset(for: height))

          qr(height: height * Parameters.qrRatio)
        }
        // Gives room for shift animation
        .padding(.leading, maxShift)
      } animation: { phase in
        phase.animation
      }
    }
    // Specify bigger size for correct symbol rendering with .resizable()
    .font(.system(size: Parameters.symbolRenderingFontSize))
    // Prevents GeometryReader from taking all available space.
    // + size stays the same during animation, preventing container layout changes
    .aspectRatio(Parameters.demoViewAspectRatio, contentMode: .fit)
    .frame(maxHeight: Parameters.maxHeight)
  }
}

// MARK: Animation
private extension QRScanAnimationView {
  enum ScanPhase: CaseIterable {
    case shifted
    case focused
    case scanning

    func phoneOffset(for height: CGFloat) -> CGFloat {
      guard self == .shifted else { return 0 }
      return -height * Parameters.iPhoneShiftRatio
    }

    var showsViewfinder: Bool {
      self == .scanning
    }

    var animation: Animation {
      switch self {
      case .shifted:
        .easeInOut(duration: 1.1).delay(1.8)
      case .focused:
        .easeInOut(duration: 1.3).delay(0.6)
      case .scanning:
        .easeOut(duration: 0.56).delay(0.4)
      }
    }
  }
}

// MARK: Private parameters
private extension QRScanAnimationView {
  /// One optimal size. Customization might be added later.
  enum Parameters {
    static let maxHeight: CGFloat = 100

    /// qr size = ratio x height
    static let qrRatio: CGFloat = 0.25

    /// viewfinder size = ratio x height
    static let viewfinderRatio: CGFloat = 0.35

    /// shift = ratio x height
    static let iPhoneShiftRatio: CGFloat = 0.45
    
    /// For uniform size calculations.
    static let symbolRenderingFontSize: CGFloat = 100

    /// Calculate it every launch since 'iphone' SFSymbol changes as new phones are released.
    static var iPhoneAspectRatio: CGFloat {
      let config = UIImage.SymbolConfiguration(pointSize: symbolRenderingFontSize, weight: .regular)
      let image = UIImage(systemName: "iphone", withConfiguration: config)
      guard let cgImage = image?.cgImage else {
        debugAssertionFailure("[QRScanDemoView] Aspect ratio calculation issue!")
        return 0.63
      }

      return CGFloat(cgImage.width) / CGFloat(cgImage.height)
    }

    static var demoViewAspectRatio: CGFloat {
      iPhoneAspectRatio + iPhoneShiftRatio
    }
  }
}

// MARK: Subviews
private extension QRScanAnimationView {
  func qr(height: CGFloat) -> some View {
    Image(systemName: "qrcode")
      .resizable()
      .scaledToFit()
      .frame(height: height)
  }

  func phone(height: CGFloat) -> some View {
    Image(systemName: "iphone")
      .symbolRenderingMode(.monochrome)
      .resizable()
      .scaledToFit()
      .frame(height: height)
  }

  func viewfinder(height: CGFloat) -> some View {
    Image(systemName: "viewfinder")
      .resizable()
      .scaledToFit()
      .frame(height: height)
  }
}

#Preview {
  ScrollView {
    VStack {
      // Default color
      QRScanAnimationView()
        .background(Color.yellow)
      
      // Styled
      QRScanAnimationView()
        .foregroundStyle(.pink)
        .background(Color.blue)
      
      // Scaled down
      HStack {
        QRScanAnimationView()
        
        // Right-to-left
        QRScanAnimationView()
          .environment(\.layoutDirection, .rightToLeft)
          .background(Color.green)
      }
      .frame(width: 120)
    }
  }
}
