//
//  CurrencyTip.swift
//  LOTRConverter
//
//  Created by Hadeer Ibrahim on 13/04/2026.
//

import TipKit

struct CurrencyTip: Tip {
    var title: Text = Text("Changes Currency")
    
    var message: Text? = Text("You can tap the left and right currency to bring up the Select Currency screen.")
    
    var image: Image? = Image(systemName: "hand.tap.fill")
}
