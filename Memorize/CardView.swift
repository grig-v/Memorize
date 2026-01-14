//
//  CardView.swift
//  Memorize
//
//  Created by Barborisss Macaroni on 08.01.26.
//
import SwiftUI


public struct CardView: View {
    
    typealias Card = MemoryGame<String>.Card
    
    let card: Card
    
    init(_ card: Card) {
        self.card = card
    }
    
    public var body: some View {
        Pie(endAngle: .degrees(240))
            .opacity(Constants.Pie.opacity)
            .overlay(
                Text(card.content)
                    .font(.system(size: Constants.FontSize.largest))
                    .minimumScaleFactor(Constants.FontSize.scaleFactor)
                    .multilineTextAlignment(.center)
                    .aspectRatio(1, contentMode: .fit)
                    .padding(Constants.Pie.inset)
            )
            .padding(Constants.inset)
            .cardify(isFaceUp: card.isFaceUp)
            .opacity(card.isFaceUp || !card.isMatched ? 1 : 0) // Если карта лицом вверх или нет мэтча, показать карту. Если карта лицом вниз и есть мэтч, сделать карту и заслонку прозрачными.
    }
    
}



private struct Constants {
    static let inset: CGFloat = 5
    struct FontSize {
        static let largest: CGFloat = 200
        static let smollest: CGFloat = 10
        static let scaleFactor: CGFloat = smollest / largest
    }
    struct Pie {
        static let opacity: CGFloat = 0.4
        static let inset: CGFloat = 5
    }
}

typealias Card = CardView.Card

#Preview {
    VStack {
        HStack {
            CardView(Card(isFaceUp: true, content: "😎", id: "Test1"))
                .aspectRatio(3/4, contentMode: .fit)
            CardView(Card(content: "😎", id: "Test1"))
        }
        HStack {
            CardView(Card(isFaceUp: true, isMatched: true, content: "Very long text lalalallalalalallalalalallalala", id: "Test1"))
            CardView(Card(isFaceUp: false, isMatched: true, content: "😎", id: "Test1"))
        }
    }
    .foregroundStyle(.orange)
    .padding()
}
