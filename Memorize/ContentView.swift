//
//  ContentView.swift
//  Memorize
//
//  Created by Barborisss Macaroni on 27.11.25.
//

import SwiftUI

struct ContentView: View {
    
    let emojis: [String] = ["🐭", "👻", "🤖", "⚽️", "☎️", "🐝", "😎", "👀", "👹", "🧠", "💍", "🏃🏿‍➡️"]
    
    var body: some View {
            ScrollView(.vertical) {
                cards
            }
        .padding()
    }
    
    var cards: some View {
        return LazyVGrid(columns: [GridItem(.adaptive(minimum: 85))]) {
            ForEach(emojis.indices, id: \.self) { index in
                CardView(content: emojis[index])
                    .aspectRatio(2/3, contentMode: .fit)
            }
        }
        .foregroundStyle(.purple)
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
