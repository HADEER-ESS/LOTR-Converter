//
//  IconGrid.swift
//  LOTRConverter
//
//  Created by Hadeer Ibrahim on 13/04/2026.
//

import SwiftUI

struct IconGrid: View {
    @Binding var currency : Currency
    
    let columns = [
        GridItem(),
        GridItem(),
        GridItem()
    ]

    var body: some View {
        LazyVGrid(columns: columns){
            ForEach(Currency.allCases){
                currency in
                if(self.currency == currency){
                    CurrencyItemView(
                        currencyImage: currency.image,
                        currencyName: currency.name
                    )
                    .overlay{
                        RoundedRectangle(cornerRadius: 25)
                            .stroke(lineWidth: 3)
                            .opacity(0.5)
                    }
                }
                else{
                    CurrencyItemView(
                        currencyImage: currency.image,
                        currencyName: currency.name
                    ).onTapGesture {
                        self.currency = currency
                    }
                    
                }
                
            }
        }
    }
}

#Preview {
    @Previewable @State var currency: Currency = .copperPenny
    IconGrid(currency:$currency)
}
