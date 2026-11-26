import SwiftUI

// Arrow + percent change, green when up, red when down.
struct PriceChangeView: View {
    let changePercent: Double
    let isPositive: Bool

    private var color: Color { isPositive ? .green : .red }

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: isPositive ? "arrow.up.right" : "arrow.down.right")
            Text(String(format: "%+.2f%%", changePercent))
        }
        .font(.subheadline.weight(.semibold))
        .foregroundStyle(color)
        .accessibilityLabel("\(isPositive ? "Up" : "Down") \(String(format: "%.2f", abs(changePercent))) percent")
    }
}
