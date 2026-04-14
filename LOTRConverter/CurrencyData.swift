//
//  CurrencyData.swift
//  LOTRConverter
//
//  Created by Hadeer Ibrahim on 13/04/2026.
//

import SwiftUI

struct CurrencyData : Identifiable {
    let id : UUID = UUID()
    let image : ImageResource
    let name : String
}

let currencyData : [CurrencyData] = [
    CurrencyData(
        image: .copperpenny, name: "Copper Penny"
    ),
    CurrencyData(
        image: .silverpenny,name : "Silver Penny"
    ),
    CurrencyData(
        image: .silverpiece, name: "Silver Piece"
    ),
    CurrencyData(
        image: .goldpenny,name : "Gold Penny"
    ),
    CurrencyData(
        image: .goldpiece, name: "Gold Piece"
    ),
]
