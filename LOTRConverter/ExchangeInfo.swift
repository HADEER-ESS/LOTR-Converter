//
//  ExchangeInfo.swift
//  LOTRConverter
//
//  Created by Hadeer Ibrahim on 06/04/2026.
//

import SwiftUI

struct ExchangeInfo: View {
    @Environment(\.dismiss) var dismissSheet
    
    var body: some View {
        ZStack{
            // Image
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            
            VStack{
                // Title Text
                Text("Exchange Rates")
                    .font(.largeTitle)
                    .tracking(2)
                    .fontWeight(.regular)
                
                // Description Text
                Text("Here at the Prancing Pony, we are happy to offer you a place where you can exchange all the known currencies in the entire world except one. We used to take Brandy Bucks, but after finding out that it was a person instead of a piece of paper, we realized it had no value to us. Below is a simple guide to our currency exchange rates:")
                    .font(.title3)
                    .padding()
                
                // Exchange Rates
                ForEach(exchangeData) {data in
                    ExchangeRateItem(
                        leftImage: data.leftImage, exchangeText: data.exchangeText, rightImage: data.rightImage
                    )
                }
                
                
                // Action Button
                Button("Done"){
                    dismissSheet()
                }
                .buttonStyle(.borderedProminent)
                .tint(.brown.mix(with: .black, by: 0.2))
                .font(.largeTitle)
                .foregroundStyle(.white)
                .padding()
            }
            .foregroundStyle(.black)
        }
    }
}

#Preview {
    ExchangeInfo()
}
