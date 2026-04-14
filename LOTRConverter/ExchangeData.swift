//
//  ExchangeData.swift
//  LOTRConverter
//
//  Created by Hadeer Ibrahim on 13/04/2026.
//

import SwiftUI


struct ExchangeContent : Identifiable {
    let id = UUID()
    let leftImage : ImageResource
    let exchangeText: String
    let rightImage : ImageResource
    
}

let exchangeData : [ExchangeContent] = [
    ExchangeContent(
        leftImage: .goldpiece,
        exchangeText: "1 Gold Piece = 4 Gold Pennies",
        rightImage: .goldpenny
    ),
    ExchangeContent(
        leftImage: .goldpenny,
        exchangeText: "1 Gold Penny = 4 Silver Pieces",
        rightImage: .silverpiece
    ),
    ExchangeContent(
        leftImage: .silverpiece,
        exchangeText: "1 Silver Piece = 4 Silver Pennies",
        rightImage: .silverpenny
    ),
    ExchangeContent(
        leftImage: .silverpenny,
        exchangeText: "1 Silver Penny = 100 Copper Pennies",
        rightImage: .copperpenny
    )
]
