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
            CardView(isFaceUp: false)
            CardView()
            CardView(isFaceUp: true)
            CardView(isFaceUp: true)
        }
        .foregroundStyle(.orange)
        .padding()
    }
}

struct CardView: View {
   @State var isFaceUp = false
    
    var body: some View {

        ZStack {
//            Внутри @ViewBuilder не используем var, только let
            let base = RoundedRectangle(cornerRadius: 10)
            if isFaceUp {
                base.fill(.white)
                base.strokeBorder(lineWidth: 2)
                Text("👻").font(.largeTitle)
            } else {
                base.fill()
            }
        }
        .onTapGesture(perform: {
            //        Views are immutable
            isFaceUp.toggle()
        })
    }
}




#Preview {
    ContentView()
}
