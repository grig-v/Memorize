//
//  EmojiMemoryGameView.swift
//  Memorize
//
//  Created by Barborisss Macaroni on 27.11.25.
//

import SwiftUI

struct EmojiMemoryGameView: View {
    @ObservedObject var viewModel: EmojiMemoryGame
        
    var body: some View {
        VStack {
            ScrollView(.vertical) {
                cards
                    .animation(.smooth, value: viewModel.cards) //TODO: .animation(_:, value:)
            }
            Button("Shuffle") {
                viewModel.shuffle()
            }
            
        }
        .padding()
    }
    
    var cards: some View {
        return LazyVGrid(columns: [GridItem(.adaptive(minimum: 85), spacing: 0)] , spacing: 0) {
            ForEach(viewModel.cards) { card in
                VStack(spacing: 0) {
                        CardView(card)
                            .aspectRatio(2/3, contentMode: .fit)
                            .padding(4)
                }
                .onTapGesture {
                    viewModel.choose(card)
                }
            }
        }
        .foregroundStyle(Color.purple)
    }
}

struct CardView: View {
    let card: MemoryGame<String>.Card
    
    init(_ card: MemoryGame<String>.Card) {
        self.card = card
    }
    
    var body: some View {
        ZStack {
            //            Внутри @ViewBuilder не используем var, только let
            let base = RoundedRectangle(cornerRadius: 10)
            Group {
                base.fill(.white)
                base.strokeBorder(lineWidth: 2)
                Text(card.content)
                    .font(.system(size: 60)) //TODO: .font(.system(size: 60))
                    .minimumScaleFactor(0.01) //TODO: .minimumScaleFactor(0.01)
                    .aspectRatio(1, contentMode: .fit) //TODO: .aspectRatio(1, contentMode: .fit)
            }
              .opacity(card.isFaceUp ? 1 : 0)
            base.fill()
              .opacity(card.isFaceUp ? 0 : 1)
        }
        .opacity(card.isFaceUp || !card.isMatched ? 1 : 0)
    }
}

#Preview {
    EmojiMemoryGameView(viewModel: EmojiMemoryGame())
}
