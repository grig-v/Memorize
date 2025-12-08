//
//  MemorizeGame.swift
//  Memorize
//
//  Created by Barborisss Macaroni on 08.12.25.
//
// При создании модели нужен только Foundation
import Foundation

struct MemoryGame<CardContent> {
    var cards: Array<Card>
    
    func choose(card: Card) {
        
    }
    
    struct Card {
        var isFaceUp: Bool
        var isMatched: Bool
        var content: CardContent
    }
}
