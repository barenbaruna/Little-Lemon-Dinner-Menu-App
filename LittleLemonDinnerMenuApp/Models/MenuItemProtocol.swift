//
//  MenuItemProtocol.swift
//  LittleLemonDinnerMenuApp
//
//  Created by Baren Baruna Harahap on 23/12/25.
//

import Foundation

protocol MenuItemProtocol {
    var id: UUID { get }
    var price: Double { get }
    var title: String { get }
    var menuCategory: MenuCategory { get }
    var ordersCount: Int { get set }
    var ingredients: [Ingredient] { get set }
}
