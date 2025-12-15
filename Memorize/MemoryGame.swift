//
//  MemoryGame.swift
//  Memorize
//
//  Created by Barborisss Macaroni on 08.12.25.
//
// При создании модели нужен только Foundation
import Foundation

struct MemoryGame<CardContent> where CardContent: Equatable {
    
    private(set) var cards: Array<Card>
    
    init(numberOfPairsOfCards: Int, cardContentFactory: (Int) -> CardContent) {
        self.cards = []
        // add numberOfPairsOfCards x2 cards
        for pairIndex in 0..<max(2, numberOfPairsOfCards) {
            let content: CardContent = cardContentFactory(pairIndex)
            cards.append(Card(content: content, id: "\(pairIndex + 1)a"))
            cards.append(Card(content: content, id: "\(pairIndex + 1)b"))
        }
    }
    
//    TODO: newValue
    var indexOfTheOneAndOnlyFaceUpCard: Int? {
        get { cards.indices.filter { cards[$0].isFaceUp }.only }
        set { cards.indices.forEach { cards[$0].isFaceUp = (newValue == $0) } }
    }
    
    mutating func choose(_ card: Card) {
        if let chosenIndex = cards.firstIndex(where: { $0.id == card.id }) {
            // Нашли индекс выбранной карты
            if !cards[chosenIndex].isFaceUp && !cards[chosenIndex].isMatched {
                // Карта закрыта и ещё не угадана → можно её открыть

                if let potentialMatchIndex = indexOfTheOneAndOnlyFaceUpCard {
                    // Есть уже одна открытая карта → это вторая попытка
                    if cards[chosenIndex].content == cards[potentialMatchIndex].content {
                        // Совпадение!
                        cards[chosenIndex].isMatched = true
                        cards[potentialMatchIndex].isMatched = true
                    }
                    // Если не совпало — ничего не делаем здесь, обе останутся открытыми
                    // (закроем их позже, если нужно — в UI или в другой логике)
                } else {
                    // Это первая открытая карта → запоминаем её
                    indexOfTheOneAndOnlyFaceUpCard = chosenIndex
                }

                // В любом случае — открываем выбранную карту
                cards[chosenIndex].isFaceUp = true
            }
        }
    }
    
    mutating func shuffle() {
        cards.shuffle()
        print(cards)
    }
    
    struct Card: CustomDebugStringConvertible, Equatable, Identifiable {
        
        var isFaceUp = false
        var isMatched = false
        let content: CardContent
        
        var debugDescription: String {
            return "\(id): \(content) \(isFaceUp ? "up" : "down") \(isMatched ? "matched" : "")"
        }
        var id: String
    }
}

extension Array {
    var only: Element? {
        count == 1 ? first : nil
    }
}
