//
//  Game.swift
//  Shelved
//
//  Created by Pauly Rodriguez on 12/14/26.
//

import Foundation

struct Game: Identifiable, Codable, Equatable {
    static let minRating = 1
    static let maxRating = 5
    
    let id: String
    let name: String
    let coverImageUrl: String?
    var customCoverImagePath: String? = nil
    var status: GameStatus = .backlog
    var hoursPlayed: Int? = nil
    private(set) var rating: Int? = nil
    var review: String = ""
    var notes: [GameNote] = []
    let released: String?
    let playtime: Int?
    let platforms: [String]
    let description: String?
    
    mutating func setRating(_ rating: Int?) throws {
        if let rating = rating {
            guard (Self.minRating...Self.maxRating).contains(rating) else {
                throw GameValidationError.invalidRating
            }
        }

        self.rating = rating
    }
}
