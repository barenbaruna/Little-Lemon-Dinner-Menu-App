//
//  MenuViewViewModel.swift
//  LittleLemonDinnerMenuApp
//
//  Created by Baren Baruna Harahap on 23/12/25.
//

import Foundation
import Combine

enum SortOption: String, CaseIterable, Identifiable {
    case mostPopular = "Most Popular"
    case price = "Price $-$$$"
    case aToZ = "A-Z"
    
    var id: String { self.rawValue }
}

class MenuViewViewModel: ObservableObject {
    // Private Source of Truth
    private let allFoodItems: [MenuItem]
    private let allDrinkItems: [MenuItem]
    private let allDesserttems: [MenuItem]
    
    // Published Settings
    @Published var isShowFood: Bool = true
    @Published var isShowDrinks: Bool = true
    @Published var isShowDesserts: Bool = true
    @Published var sortBy: SortOption = .mostPopular
    
    // Compute Properties for Views
    var foodMenuItems: [MenuItem] {
        guard isShowFood else { return [] }
        return sortItems(allFoodItems)
    }
    
    var drinkMenuItems: [MenuItem] {
        guard isShowDrinks else { return [] }
        return sortItems(allDrinkItems)
    }
    
    var dessertMenuItems: [MenuItem] {
        guard isShowDesserts else { return [] }
        return sortItems(allDesserttems)
    }
    
    init() {
        self.allFoodItems = MockData.foodMenuItems
        self.allDrinkItems = MockData.drinkMenuItems
        self.allDesserttems = MockData.dessertMenuItems
    }
    
    private func sortItems(_ items: [MenuItem]) -> [MenuItem] {
        switch sortBy {
            case .mostPopular:
                return items.sorted { $0.ordersCount > $1.ordersCount }
            case .price:
                return items.sorted { $0.price < $1.price }
            case .aToZ:
                return items.sorted { $0.title < $1.title}
        }
    }
}
