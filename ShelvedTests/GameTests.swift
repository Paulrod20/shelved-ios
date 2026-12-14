//
//  GameTests.swift
//  Shelved
//
//  Created by Pauly Rodriguez on 12/14/26.
//

import Testing
@testable import Shelved

@Suite("Game Tests")
struct GameTests{
    private func makeGame() -> Game {
        Game(
            id: "1",
            name: "Persona 3 Reload",
            coverImageUrl: nil,
            released: "2024-02-02",
            playtime: nil,
            platforms: ["PC", "Xbox", "Playstation"],
            description: nil
        )
    }
    
    @Test("Accepts a valid rating")
    func acceptsValidRating() throws {
        var game = makeGame()
        
        try game.setRating(5)
        
        #expect(game.rating == 5)
    }
    
    @Test("Clears the existing rating")
    func clearsRating() throws {
        var game = makeGame()
        try game.setRating(4)
        
        try game.setRating(nil)
        
        #expect(game.rating == nil)
    }
}
