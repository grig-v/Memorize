//
//  EmojiMemoryGameView.swift
//  Memorize
//
//  Created by Barborisss Macaroni on 27.11.25.
//

import SwiftUI

struct EmojiMemoryGameView: View {
    @ObservedObject var viewModel: EmojiMemoryGame
    
    private let aspectRario: CGFloat = 2/3
    private let spacing: CGFloat = 4
    
    var body: some View {
        VStack {
            cards
                .foregroundStyle(viewModel.color)
                .animation(.smooth, value: viewModel.cards)
            Button("Shuffle") {
                viewModel.shuffle()
            }
            
        }
        .padding()
    }
    
    private var cards: some View {
        AspectVGrid(viewModel.cards, aspectRario: aspectRario) { card in
                    CardView(card)
                        .aspectRatio(aspectRario, contentMode: .fit)
                        .padding(spacing)
                        .onTapGesture {
                            viewModel.choose(card)
                        }
                }
    }
}

#Preview {
    EmojiMemoryGameView(viewModel: EmojiMemoryGame())
}
