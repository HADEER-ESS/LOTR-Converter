//
//  SelectCurrency.swift
//  LOTRConverter
//
//  Created by Hadeer Ibrahim on 06/04/2026.
//

import SwiftUI


struct SelectCurrency: View {
    @Environment(\.dismiss) var dismissSheet
    @Binding var selectedCurrency : Currency
    @Binding var selectedConvertCurrency : Currency
    
    let columns = [
        GridItem(),
        GridItem(),
        GridItem()
    ]
    
    var body: some View {
        ZStack{
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            VStack{
                // Starting Currency
                Text(
                    "Select the currency you are starting with:"
                )
                .font(.title)
                
                // Currencies
                IconGrid(currency: $selectedCurrency)
                
                // Converting Currency
                Text(
                    "Select the currency you would like to convert to:"
                )
                .font(.title)
                .padding(.top)
                
                // Currencies
                IconGrid(currency: $selectedConvertCurrency)
                
                // Done Button
                Button("Done"){
                    dismissSheet()
                }
                .buttonStyle(.borderedProminent)
                .tint(.brown.mix(with: .black, by: 0.2))
                .font(.largeTitle)
                .foregroundStyle(.white)
                .padding()
            }
            .padding()
            .multilineTextAlignment(.center)
            .foregroundStyle(.black)
        }
    }
}

#Preview {
    @Previewable @State var selectedCurrency : Currency = .goldPenny
    @Previewable @State var selectedConvertCurrency : Currency = .copperPenny
    
    
    SelectCurrency(selectedCurrency: $selectedCurrency, selectedConvertCurrency: $selectedConvertCurrency)
}
