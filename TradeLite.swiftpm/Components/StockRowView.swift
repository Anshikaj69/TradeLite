import SwiftUI

// One row in the watchlist.
struct StockRowView: View {
    let stock: Stock

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(stock.symbol).font(.headline)
                Text(stock.companyName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 2) {
                Text(stock.price, format: .currency(code: "USD"))
                    .font(.headline)
                PriceChangeView(changePercent: stock.changePercent, isPositive: stock.isPositive)
            }
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
    }
}
