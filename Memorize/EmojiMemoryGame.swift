//
//  EmojiMemoryGame.swift
//  Memorize
//
//  Created by Barborisss Macaroni on 08.12.25.
//

import SwiftUI
internal import Combine

//использовать глобальные переменные - плохая практика. Они засоряют namespace и становятся доступны для остального кода
//let emojis = ["🐭", "👻", "🤖", "⚽️", "☎️", "🐝", "😎", "👀", "👹", "🧠", "💍", "🏃🏿‍➡️"]

//    static - делаем emojis глобальной. Namespace не засоряется, потому что теперь её имя EmojiMemoryGame.emojis
//    static делает emojis статическим свойством класса, то есть оно принадлежит самому типу EmojiMemoryGame, а не конкретному экземпляру.
//    Такое свойство создаётся и инициализируется до создания любого экземпляра класса, поэтому к нему можно безопасно обращаться внутри инициализаторов свойств экземпляра (включая замыкания по умолчанию).
class EmojiMemoryGame: ObservableObject {
   private static let emojis = ["🐭", "👻", "🤖", "⚽️", "☎️", "🐝", "😎", "👀", "👹", "🧠", "💍", "🏃🏿‍➡️"]
    
    private static func createMemoryGame() -> MemoryGame<String> {
        return MemoryGame(numberOfPairsOfCards: 10) { pairIndex in
            if emojis.indices.contains(pairIndex) {
                return emojis[pairIndex]
            } else {
                return "❌"
            }
        }
    }
    
    @Published private var model = createMemoryGame()
    
    var cards: Array<MemoryGame<String>.Card> {
        return model.cards
    }
    
//    MARK: - Intents
    
     func shuffle() {
         model.shuffle()
    }
    
    func choose(_ card: MemoryGame<String>.Card) {
        return model.choose(card)
    }
}
