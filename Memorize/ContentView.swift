//
//  ContentView.swift
//  Memorize
//
//  Created by Barborisss Macaroni on 27.11.25.
//

import SwiftUI

struct ContentView: View {
    
    let emojis: [String] = ["🐭", "👻", "🤖", "⚽️", "☎️", "🐝", "😎", "👀", "👹", "🧠", "💍", "🏃🏿‍➡️"]
    @State private var cardCount: Int = 4 //TODO: @State
    
    var body: some View {
        VStack {
            ScrollView { //TODO: ScrollView
                cards
            }
            Spacer()
            cardCountAdjusters
        }
        .padding()
    }
    
    func cardCountAdjuster(by offset: Int, symbol: String) -> some View {
           return Button(action: {
                cardCount += offset
            }, label: {
                Image(systemName: symbol)
            })
           .disabled(cardCount + offset < 1 || cardCount + offset > emojis.count)
    } //TODO: .disabled
    
    var cardRemover: some View {
        return cardCountAdjuster(by: -1, symbol: "rectangle.stack.badge.minus.fill")
    }
    
    var cardAdder: some View {
       return cardCountAdjuster(by: 1, symbol: "rectangle.stack.badge.plus.fill")
    }
    
    var cards: some View {
        return LazyVGrid(columns: [GridItem(.adaptive(minimum: 120))]) {
            ForEach(0..<cardCount, id: \.self) { index in
                CardView(content: emojis[index])
                    .aspectRatio(2/3, contentMode: .fit)
                //TODO: LazyVGrid, .aspectRatio, ForEach
            }
        }
        .foregroundStyle(.purple)
    }
    
    var cardCountAdjusters: some View {
        HStack {
            cardRemover
            Spacer() //TODO: Spacer()
            cardAdder
        }
        .buttonStyle(.bordered)
        .imageScale(.large)
        .font(.largeTitle)
    }
}

struct CardView: View {
    let content: String
    @State private var isFaceUp = true
    
    var body: some View {
        ZStack {
            //            Внутри @ViewBuilder не используем var, только let
            let base = RoundedRectangle(cornerRadius: 10)
            Group { //TODO: Group
                base.fill(.white)
                base.strokeBorder(lineWidth: 4)
                Text(content).font(.largeTitle)
            }
            .opacity(isFaceUp ? 1 : 0) //TODO: .opacity
            base.fill().opacity(isFaceUp ? 0 : 1)
        }
        .onTapGesture(perform: {
            isFaceUp.toggle()
        })
    }
}




#Preview {
    ContentView()
}
