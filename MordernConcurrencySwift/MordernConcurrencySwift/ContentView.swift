//
//  ContentView.swift
//  MordernConcurrencySwift
//
//  Created by Vtn_mac_mini05 on 17/12/25.
//

import SwiftUI

struct ContentView: View {
    @State private var symbols: [String] = []
    @State private var lastErrorMessage: String = ""
    
    var body: some View {
            NavigationStack {
                VStack {
                    // Hiển thị danh sách symbol
                    ForEach(symbols, id: \.self) { symbol in
                        Text(symbol)
                            .font(.title2)
                            .padding(2)
                    }
                    
                    // Hiển thị lỗi nếu có
                    if !lastErrorMessage.isEmpty {
                        Text(lastErrorMessage)
                            .foregroundColor(.red)
                    }
                    
                    // NavigationLink dưới cùng

                    NavigationLink(destination: TickerView()) {
                        Text("Move to Ticker View")
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                            .padding(.top, 20)
                    }
                }
                .padding()
            }
        }
    
    func availableSymbols() async throws -> [String] {
        guard let url = URL(string: "http://localhost:8080/littlejohn/symbols")
        else {
            throw URLError(.badURL)
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode([String].self, from: data)
    }
    
    func mockAvailableSymbols(shouldFail: Bool = false) async throws -> [String] {
        try await Task.sleep(nanoseconds: 500_000_000) // 0.5 giây
        if shouldFail {
            throw URLError(.badServerResponse)
        }
        return ["AAPL", "GOOGL", "MSFT"]
    }
}

#Preview {
    ContentView()
}
