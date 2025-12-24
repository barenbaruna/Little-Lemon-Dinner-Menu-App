//
//  MockData.swift
//  LittleLemonDinnerMenuApp
//
//  Created by Baren Baruna Harahap on 23/12/25.
//

import Foundation

struct MockData {
    static let foodMenuItems: [MenuItem] = [
        MenuItem(title: "Food 1", ingredients: [.broccoli, .carrot], price: 10.0, menuCategory: .food, ordersCount: 150),
        MenuItem(title: "Food 2", ingredients: [.pasta, .tomatoSauce], price: 12.0, menuCategory: .food, ordersCount: 200),
        MenuItem(title: "Food 3", ingredients: [.spinach, .broccoli], price: 11.5, menuCategory: .food, ordersCount: 90),
        MenuItem(title: "Food 4", ingredients: [.carrot, .spinach], price: 9.0, menuCategory: .food, ordersCount: 85),
        MenuItem(title: "Food 5", ingredients: [.pasta, .broccoli], price: 13.0, menuCategory: .food, ordersCount: 1000),
        MenuItem(title: "Food 6", ingredients: [.tomatoSauce, .spinach], price: 11.0, menuCategory: .food, ordersCount: 120),
        MenuItem(title: "Food 7", ingredients: [.carrot, .pasta], price: 12.5, menuCategory: .food, ordersCount: 300),
        MenuItem(title: "Food 8", ingredients: [.broccoli, .tomatoSauce], price: 14.0, menuCategory: .food, ordersCount: 450),
        MenuItem(title: "Food 9", ingredients: [.spinach, .carrot], price: 10.5, menuCategory: .food, ordersCount: 75),
        MenuItem(title: "Food 10", ingredients: [.pasta, .broccoli, .spinach], price: 15.0, menuCategory: .food, ordersCount: 600),
        MenuItem(title: "Food 11", ingredients: [.tomatoSauce, .carrot], price: 11.0, menuCategory: .food, ordersCount: 110),
        MenuItem(title: "Food 12", ingredients: [.spinach, .pasta], price: 12.0, menuCategory: .food, ordersCount: 130)
    ]
    
    static let drinkMenuItems: [MenuItem] = [
        MenuItem(title: "Drink 1", ingredients: [], price: 5.0, menuCategory: .drink, ordersCount: 500),
        MenuItem(title: "Drink 2", ingredients: [], price: 4.5, menuCategory: .drink, ordersCount: 400),
        MenuItem(title: "Drink 3", ingredients: [], price: 6.0, menuCategory: .drink, ordersCount: 350),
        MenuItem(title: "Drink 4", ingredients: [], price: 5.5, menuCategory: .drink, ordersCount: 200),
        MenuItem(title: "Drink 5", ingredients: [], price: 4.0, menuCategory: .drink, ordersCount: 600),
        MenuItem(title: "Drink 6", ingredients: [], price: 6.5, menuCategory: .drink, ordersCount: 150),
        MenuItem(title: "Drink 7", ingredients: [], price: 5.0, menuCategory: .drink, ordersCount: 300),
        MenuItem(title: "Drink 8", ingredients: [], price: 5.5, menuCategory: .drink, ordersCount: 250)
    ]
    
    static let dessertMenuItems: [MenuItem] = [
        MenuItem(title: "Dessert 1", ingredients: [.carrot], price: 7.0, menuCategory: .dessert, ordersCount: 1000),
        MenuItem(title: "Dessert 2", ingredients: [.spinach], price: 8.0, menuCategory: .dessert, ordersCount: 50),
        MenuItem(title: "Dessert 3", ingredients: [.broccoli], price: 6.5, menuCategory: .dessert, ordersCount: 80),
        MenuItem(title: "Dessert 4", ingredients: [.pasta], price: 7.5, menuCategory: .dessert, ordersCount: 120)
    ]
    
    static var allMenuItems: [MenuItem] {
        return foodMenuItems + drinkMenuItems + dessertMenuItems
    }
}
