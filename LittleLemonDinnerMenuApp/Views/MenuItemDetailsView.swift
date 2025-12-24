//
//  MenuItemDetailsView.swift
//  LittleLemonDinnerMenuApp
//
//  Created by Baren Baruna Harahap on 23/12/25.
//

import SwiftUI

struct MenuItemDetailsView: View {
    let menuItem: MenuItem
    
    var body: some View {
        ScrollView {
            VStack {
                Image("LittleLemonLogo")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 400)
                    .foregroundColor(.gray)
                    .padding()
                
                Text("Price")
                    .font(.headline)
                Text(String(format: "$%.2f", menuItem.price))
                    .font(.title2)
                    .padding(.bottom)
                
                Text("Ordered:")
                    .font(.headline)
                Text("\(menuItem.ordersCount)")
                    .font(.title2)
                    .padding(.bottom)
                
                Text("Ingredients:")
                    .font(.headline)
                ForEach(menuItem.ingredients, id: \.self) { ingredient in
                    Text(ingredient.rawValue)
                }
                
                Spacer()
                
            }
            .padding()
        }
        .navigationTitle(menuItem.title)
    }
}


struct MenuItemDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        MenuItemDetailsView(menuItem: MockData.foodMenuItems[0])
    }
}
