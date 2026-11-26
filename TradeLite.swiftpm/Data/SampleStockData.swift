import Foundation

// SAMPLE DATA ONLY. These are invented numbers, not live or historical
// market prices. Never present them as real.
enum SampleStockData {
    static let stocks: [Stock] = [
        Stock(symbol: "AAPL", companyName: "Apple Inc.", sector: "Technology",
              price: 190.40, previousClose: 188.10,
              priceHistory: [184, 185.5, 184.8, 186.2, 187, 186.1, 188.4, 187.9, 189, 188.1, 189.6, 190.4]),
        Stock(symbol: "MSFT", companyName: "Microsoft Corporation", sector: "Technology",
              price: 412.80, previousClose: 415.30,
              priceHistory: [405, 407.2, 410, 409.1, 412, 414.5, 413.2, 416, 415.8, 416.4, 415.3, 412.8]),
        Stock(symbol: "GOOGL", companyName: "Alphabet Inc.", sector: "Communication",
              price: 151.25, previousClose: 149.90,
              priceHistory: [146, 147.1, 146.5, 148, 147.6, 148.9, 149.4, 148.8, 150, 149.9, 150.6, 151.25]),
        Stock(symbol: "AMZN", companyName: "Amazon.com, Inc.", sector: "Consumer",
              price: 178.60, previousClose: 180.20,
              priceHistory: [174, 175.5, 177, 176.2, 178.8, 179.5, 181, 180.4, 181.2, 180.9, 180.2, 178.6]),
        Stock(symbol: "TSLA", companyName: "Tesla, Inc.", sector: "Automotive",
              price: 245.10, previousClose: 238.70,
              priceHistory: [228, 230.5, 233, 231.4, 234.9, 236, 235.2, 237.8, 239, 238.1, 238.7, 245.10]),
        Stock(symbol: "NVDA", companyName: "NVIDIA Corporation", sector: "Technology",
              price: 875.30, previousClose: 868.00,
              priceHistory: [840, 846, 851.5, 849, 856.2, 861, 858.4, 865, 870.3, 866, 868, 875.30]),
        Stock(symbol: "JPM", companyName: "JPMorgan Chase & Co.", sector: "Financials",
              price: 198.75, previousClose: 198.75,
              priceHistory: [195, 195.8, 196.4, 196, 197.1, 197.8, 197.2, 198.4, 198.1, 198.9, 198.5, 198.75]),
        Stock(symbol: "KO", companyName: "The Coca-Cola Company", sector: "Consumer Staples",
              price: 60.15, previousClose: 60.80,
              priceHistory: [61.5, 61.2, 61.4, 60.9, 61, 60.6, 60.9, 60.5, 60.7, 60.4, 60.8, 60.15])
    ]
}
