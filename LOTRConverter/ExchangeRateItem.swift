//
//  ExchangeRateItem.swift
//  LOTRConverter
//
//  Created by Hadeer Ibrahim on 06/04/2026.
//

import SwiftUI

struct ExchangeRateItem: View {
    let leftImage: ImageResource
    let exchangeText: String
    let rightImage: ImageResource
    
    var body: some View {
        HStack{
            // Left currency image
            Image(leftImage)
                .resizable()
                .scaledToFit()
                .frame(height: 30)
            
            // Currency exchange
            Text(exchangeText)
            
            // Right currency image
            Image(rightImage)
                .resizable()
                .scaledToFit()
                .frame(height: 30)
        }
    }
}

#Preview {
    ExchangeRateItem(leftImage: .goldpiece,
                     exchangeText:"1 Gold Piece = 4 Gold Pennies",rightImage: .goldpenny)
}
