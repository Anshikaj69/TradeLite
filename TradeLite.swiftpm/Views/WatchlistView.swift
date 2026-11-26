import SwiftUI

// Main screen: sample-data banner, searchable stock list, tap for details.
struct WatchlistView: View {
    @State private var searchText = ""

    private let allStocks = SampleStockData.stocks

    private var filteredStocks: [Stock] {
        allStocks.filter { $0.matches(searchText) }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(filteredStocks) { stock in
                        NavigationLink(value: stock) {
                            StockRowView(stock: stock)
                        }
                    }
                } header: {
                    Text("Sample data, not live prices")
                }
            }
            .overlay {
                if filteredStocks.isEmpty {
                    ContentUnavailableView.search(text: searchText)
                }
            }
            .navigationTitle("TradeLite")
            .navigationDestination(for: Stock.self) { stock in
                StockDetailView(stock: stock)
            }
            .searchable(text: $searchText, prompt: "Search name or ticker")
        }
    }
}
