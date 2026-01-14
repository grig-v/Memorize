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
    
    var indexOfTheOneAndOnlyFaceUpCard: Int? {
        get { cards.indices.filter { cards[$0].isFaceUp }.only } // Возвращает индекс единственной открытой карты. Если несколько карт открыты - nil
        set { cards.indices.forEach { cards[$0].isFaceUp = (newValue == $0) } } // закрыть все карты, кроме той, что мы выбрали
    }
    
    mutating func choose(_ card: Card) {
        if let chosenIndex = cards.firstIndex(where: { $0.id == card.id }) {
            // Нашли индекс последней выбранной карты
            if !cards[chosenIndex].isFaceUp && !cards[chosenIndex].isMatched {
                // Карта закрыта и ещё не угадана → можно её открыть
                // Иначе игнорируем (нельзя переоткрывать открытую или трогать угаданную).
                
                if let potentialMatchIndex = indexOfTheOneAndOnlyFaceUpCard { print(potentialMatchIndex)
                    // Есть уже одна открытая карта → это вторая попытка
                    
                    if cards[chosenIndex].content == cards[potentialMatchIndex].content {
                        // Совпадение!
                        cards[chosenIndex].isMatched = true
                        cards[potentialMatchIndex].isMatched = true
                    }
                    // Обе карты останутся открытыми
                } else {
                    indexOfTheOneAndOnlyFaceUpCard = chosenIndex
                        // Если не совпало - выбираем следующую карту
                        // Передаём chosenIndex в setter indexOfTheOneAndOnlyFaceUpCard. Оставляем только одну открытую карту, остальные закрываем
                }
                cards[chosenIndex].isFaceUp = true
                // В любом случае — открываем выбранную карту
                print(cards[chosenIndex])
            }
        }
    }
    
    mutating func shuffle() {
        cards.shuffle()
//        print(cards)
    }
    
    struct Card: CustomDebugStringConvertible, Equatable, Identifiable {
        
        var isFaceUp = true
        var isMatched = false
        let content: CardContent
        
        var debugDescription: String {
            return "\(id)\(content) \(isFaceUp ? "up" : "down") \(isMatched ? "matched" : "no_matched")"
        }
        var id: String
    }
}

extension Array {
    var only: Element? {
        count == 1 ? first : nil
    }
}
