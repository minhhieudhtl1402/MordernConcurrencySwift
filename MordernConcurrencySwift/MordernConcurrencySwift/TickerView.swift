//
//  TickerView.swift
//  MordernConcurrencySwift
//
//  Created by Vtn_mac_mini05 on 17/12/25.
//

import SwiftUI

struct TickerView: View {
    @StateObject private var model = MockLittleJohnModel()
    
    var body: some View {
        List(model.tickerSymbols.sorted(by: { $0.key < $1.key }), id: \.key) { symbol, price in
            HStack {
                Text(symbol)
                Spacer()
                Text("\(price, specifier: "%.2f")")
            }
        }
        .task {
            do {
                try await model.startTicker(["AAPL", "GOOGL", "MSFT"])
            } catch {
                print("Error: \(error.localizedDescription)")
            }
        }
    }
}
