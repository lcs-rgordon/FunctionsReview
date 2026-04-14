//
//  ContentView.swift
//  FunctionsReview
//
//  Created by Russell Gordon on 2026-04-13.
//

import Foundation
import Observation
import SwiftUI

// MODEL
struct Product: Identifiable {

    // MARK: Stored properties
    let id = UUID()
    let name: String
    let price: Double

}

// VIEW MODEL
@Observable
class StoreViewModel {

    // MARK: Stored properties
    var discountPercentage: Double = 20.0
    
    var products: [Product] = [
        Product(name: "Wireless Headphones", price: 129.99),
        Product(name: "USB-C Hub",           price:  59.99),
        Product(name: "Mechanical Keyboard", price: 149.99),
        Product(name: "Webcam",              price:  89.99),
        Product(name: "Desk Lamp",           price:  44.99),
    ]

    // MARK: Functions
    func discountedPrice(originalPrice: Double, discountPercentage: Double) -> Double {
        return originalPrice * (1.0 - discountPercentage / 100.0)
    }

}
// VIEW
struct ContentView: View {

    // MARK: Stored properties
    @State var viewModel = StoreViewModel()

    // MARK: Computed properties
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.products) { product in

                    let salePrice = viewModel.discountedPrice(
                        originalPrice: product.price,
                        discountPercentage: viewModel.discountPercentage
                    )

                    HStack {
                        VStack(alignment: .leading) {
                            Text(product.name)
                                .font(.headline)
                            Text(String(format: "$%.2f", product.price))
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .strikethrough()
                        }
                        Spacer()
                        Text(String(format: "$%.2f", salePrice))
                            .font(.headline)
                            .foregroundStyle(.green)
                    }

                }
            }
            .navigationTitle("Sale — \(Int(viewModel.discountPercentage))% Off")
        }
    }

}

#Preview {
    ContentView()
}
