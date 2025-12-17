//
//  MockLittleJohnModel.swift
//  MordernConcurrencySwift
//
//  Created by Vtn_mac_mini05 on 17/12/25.
//

import Combine

@MainActor
class MockLittleJohnModel: ObservableObject {
    @Published var tickerSymbols: [String: Double] = [:] // symbol: price
    
    // Giả lập live ticker
        func startTicker(_ symbols: [String]) async throws {
            // Mỗi giây giả lập giá mới cho các symbol
            for await _ in mockTickerSequence(symbols: symbols) {
                // Cập nhật giá ngẫu nhiên
                for symbol in symbols {
                    tickerSymbols[symbol] = Double.random(in: 100...500)
                }
            }
        }
    // Hàm async sequence mock
    func mockTickerSequence(symbols: [String]) -> AsyncStream<Void>
    {
        return AsyncStream { continuation in
            Task {
                while true {
                    try await Task.sleep(nanoseconds: 3_000_000_000) // 3 seconds
                    continuation.yield()
                }
            }
        }
    }
}
