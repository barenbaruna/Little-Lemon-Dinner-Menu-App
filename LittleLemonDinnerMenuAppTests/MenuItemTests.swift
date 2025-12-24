//
//  MenuItemTests.swift
//  LittleLemonDinnerMenuAppTests
//
//  Created by Baren Baruna Harahap on 23/12/25.
//

import XCTest
@testable import LittleLemonDinnerMenuApp

final class MenuItemTests: XCTestCase {
    
    func testMenuItemTitle() {
        let title = "Test Food"
        let menuItem = MenuItem(title: title, ingredients: [.broccoli], price: 10.0, menuCategory: .food)
        
        XCTAssertEqual(menuItem.title, title)
    }
    
    func testMenuItemIngredients() {
        let ingredients: [Ingredient] = [.broccoli, .carrot]
        let menuItem = MenuItem(title: "Test", ingredients: ingredients, price: 10.0, menuCategory: .food)
        
        XCTAssertEqual(menuItem.ingredients, ingredients)
    }
    
    func testMenuItemPrice() {
        let price = 15.5
        let menuItem = MenuItem(title: "Test", ingredients: [], price: price, menuCategory: .drink)
        
        XCTAssertEqual(menuItem.price, price)
    }
    
    func testMenuItemCategory() {
        let category: MenuCategory = .dessert
        let menuItem = MenuItem(title: "Test", ingredients: [], price: 10.0, menuCategory: category)
        
        XCTAssertEqual(menuItem.menuCategory, category)
    }
    
    func testMenuItemOrdersCount() {
        var menuItem = MenuItem(title: "Test", ingredients: [], price: 10.0, menuCategory: .food)
        XCTAssertEqual(menuItem.ordersCount, 0)
        
        menuItem.ordersCount = 5
        XCTAssertEqual(menuItem.ordersCount, 5)
    }
}
