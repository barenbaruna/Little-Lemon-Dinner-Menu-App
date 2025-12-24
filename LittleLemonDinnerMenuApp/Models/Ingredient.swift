//
//  Ingredient.swift
//  LittleLemonDinnerMenuApp
//
//  Created by Baren Baruna Harahap on 23/12/25.
//

import Foundation

/// Represents the ingredients available for menu items.
enum Ingredient: String, CaseIterable, Identifiable {
    case spinach = "Spinach"
    case broccoli = "Broccoli"
    case carrot = "Carrot"
    case pasta = "Pasta"
    case tomatoSauce = "Tomato Sauce"
    
    var id: String { self.rawValue }
}
