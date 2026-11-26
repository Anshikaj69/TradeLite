import SwiftUI

// Detail screen: price, change, sample chart, basic info.
struct StockDetailView: View {
    let stock: Stock

    private var trendColor: Color { stock.isPositive ? .green : .red }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(stock.companyName)
                    .font(.title3)
                    .foregroundStyle(.secondary)

                Text(stock.price, format: .currency(code: "USD"))
                    .font(.system(size: 40, weight: .bold))

                PriceChangeView(changePercent: stock.changePercent, isPositive: stock.isPositive)

                SparklineView(values: stock.priceHistory, color: trendColor)
                    .frame(height: 200)
                    .padding(.vertical, 8)

                Text("Sample price history")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Divider()

                infoRow("Symbol", stock.symbol)
                infoRow("Sector", stock.sector)
                infoRow("Previous close", stock.previousClose.formatted(.currency(code: "USD")))
                infoRow("Day change", stock.change.formatted(.currency(code: "USD")))

                Text("Sample data for learning only. Not investment advice.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .padding(.top, 8)
            }
            .padding()
        }
        .navigationTitle(stock.symbol)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func infoRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title).foregroundStyle(.secondary)
            Spacer()
            Text(value)
        }
    }
}
