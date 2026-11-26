import Foundation

// One stock with sample price data. Plain value type: easy to test and reuse.
struct Stock: Identifiable, Hashable {
    let symbol: String
    let companyName: String
    let sector: String
    let price: Double
    let previousClose: Double
    let priceHistory: [Double]   // oldest -> newest, used by the chart

    var id: String { symbol }

    var change: Double { price - previousClose }

    // Guards against divide-by-zero.
    var changePercent: Double {
        guard previousClose > 0 else { return 0 }
        return change / previousClose * 100
    }

    var isPositive: Bool { change >= 0 }

    // Case-insensitive match on ticker or company name. Empty query matches all.
    func matches(_ query: String) -> Bool {
        let trimmed = query.trimmingCharacters(in: .whitespaces)
        if trimmed.isEmpty { return true }
        return symbol.localizedCaseInsensitiveContains(trimmed)
            || companyName.localizedCaseInsensitiveContains(trimmed)
    }
}
