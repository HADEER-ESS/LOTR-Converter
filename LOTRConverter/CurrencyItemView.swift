//
//  CurrencyItemView.swift
//  LOTRConverter
//
//  Created by Hadeer Ibrahim on 13/04/2026.
//

import SwiftUI

struct CurrencyItemView: View {
    let currencyImage : ImageResource
    let currencyName : String
    
    var body: some View {
        ZStack(alignment: .bottom){
            Image(currencyImage)
                .resizable()
                .scaledToFit()
            
            Text(currencyName)
                .frame(maxWidth: .infinity)
                .font(.caption)
                .padding(3)
                .background(.brown.opacity(0.7))
        }
        .padding(3)
        .background(.brown)
        .frame(width: 100, height: 100)
        .clipShape(.rect(cornerRadius: 25))
    }
}

#Preview {
    CurrencyItemView(currencyImage:.goldpenny, currencyName:"Gold Penny")
}
