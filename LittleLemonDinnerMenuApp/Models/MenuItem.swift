//
//  MenuItem.swift
//  LittleLemonDinnerMenuApp
//
//  Created by Baren Baruna Harahap on 23/12/25.
//

import Foundation

struct MenuItem: MenuItemProtocol, Identifiable, Hashable {
    let id: UUID
    let price: Double
    let title: String
    let menuCategory: MenuCategory
    var ordersCount: Int
    var ingredients: [Ingredient]
    
    init(title: String, ingredients: [Ingredient], price: Double, menuCategory: MenuCategory, ordersCount: Int = 0) {
        self.id = UUID()
        self.title = title
        self.ingredients = ingredients
        self.price = price
        self.menuCategory = menuCategory
        self.ordersCount = ordersCount
    }
}
