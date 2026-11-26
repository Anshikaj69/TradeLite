import SwiftUI

// App entry point. Launches straight into the watchlist (no login).
@main
struct TradeLiteApp: App {
    var body: some Scene {
        WindowGroup {
            WatchlistView()
                .preferredColorScheme(.dark)
        }
    }
}
