//
//  ContentView.swift
//  LOTRConverter
//
//  Created by Hadeer Ibrahim on 05/04/2026.
//

import SwiftUI
import TipKit

struct ContentView: View {
    // @State -> Property wrapper
    @State var showExchangeInfo = false
    @State var openSelectCurrencyView = false
    
    @State var leftAmount = ""
    @State var rightAmount = ""
    
    @FocusState var leftFocuse
    @FocusState var rightFocuse
    
    let currencyTip = CurrencyTip()
    
    @State var leftCurrency : Currency = .silverPenny
    @State var rightCurrency : Currency = .goldPiece
    
    var body: some View {
        ZStack {
            // Background Image
            Image(.background)
                .resizable()
                .ignoresSafeArea()
            
            VStack{
                // Image
                Image(.prancingpony)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                
                // Currency exchange test
                Text("Currency Exchange")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                
                // Conversion section
                HStack {
                    // Left conversion Section
                    VStack{
                        // Currency
                        HStack{
                            // Curreny Image
                            Image(leftCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 30)
                            
                            // Currency Text
                            Text(leftCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        .padding(.bottom, -5)
                        .onTapGesture {
                            openSelectCurrencyView.toggle()
                            currencyTip.invalidate(reason: .actionPerformed)
                        }
                        //It show like a hint
                        //so we don't should to be displayed in both GESTURE
                        .popoverTip(currencyTip, arrowEdge: .bottom)
                        
                        
                        // Input Text field
                        TextField("Amount", text: $leftAmount)
                            .textFieldStyle(.roundedBorder)
                            .focused($leftFocuse)
                    }
                    
                    // Equal Sign FS-symbol
                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)
                    
                    // Right conversion section
                    VStack{
                        // Currency
                        HStack{
                            // Curreny Text
                            Text(rightCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                            
                            // Currency Image
                            Image(rightCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 30)
                        }
                        .padding(.bottom, -5)
                        .onTapGesture {
                            openSelectCurrencyView.toggle()
                            currencyTip.invalidate(reason: .actionPerformed)
                        }
                        
                        // Input Text field
                        TextField("Amount", text: $rightAmount)
                            .textFieldStyle(.roundedBorder)
                            .multilineTextAlignment(.trailing)
                            .focused($rightFocuse)
                    }
                }
                .padding()
                .background(.black.opacity(0.5))
                .clipShape(.capsule)
                .keyboardType(.decimalPad)
                
                Spacer()
                
                //Info Button use SF-Symbol
                
                HStack{
                    Spacer()
                    Button{
                        showExchangeInfo.toggle()
                    }label: {
                        Image(systemName: "info.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
                    .padding(.trailing)
                }
            }
        }
        .task {
            try? Tips.configure()
        }
        .onChange(of: leftAmount){
            if leftFocuse {
                rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
            }
        }
        
        .onChange(of: rightAmount){
            if rightFocuse{
                leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
            }
        }
        .onChange(of: leftCurrency){
            leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
        }
        .onChange(of: rightCurrency){
            rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
        }
        .sheet(isPresented: $showExchangeInfo){
            ExchangeInfo()
        }
        .sheet(isPresented: $openSelectCurrencyView){
            SelectCurrency(selectedCurrency: $leftCurrency, selectedConvertCurrency: $rightCurrency)
        }
    }
}

#Preview {
    ContentView()
}
