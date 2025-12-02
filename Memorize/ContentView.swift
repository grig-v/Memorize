//
//  ContentView.swift
//  Memorize
//
//  Created by Barborisss Macaroni on 27.11.25.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View { // computed property. some - "Запусти код, посмотри что он вернёт, и используй это"
        HStack {
            CardView(isFaceUp: true)
            CardView()
            CardView()
            CardView()
        }
        .foregroundStyle(.orange)
        .padding()
    }
}

struct CardView: View {
    var isFaceUp: Bool = false
    
    var body: some View {
        if isFaceUp {
            ZStack(content: {
                RoundedRectangle(cornerRadius: 50)
                    .foregroundStyle(.white)
                RoundedRectangle(cornerRadius: 50)
                    .strokeBorder(lineWidth: 2)
                Text("👻").font(.largeTitle)
            })
        } else {
                RoundedRectangle(cornerRadius: 50)
        }
    }
}




#Preview {
    ContentView()
}
