//
//  MemorizeApp.swift
//  Memorize
//
//  Created by Barborisss Macaroni on 27.11.25.
//

import SwiftUI

@main
struct MemorizeApp: App {
    @StateObject var game = EmojiMemoryGame()
    
    var body: some Scene {
        WindowGroup {
            EmojiMemoryGameView(viewModel: game)
        }
    }
}
