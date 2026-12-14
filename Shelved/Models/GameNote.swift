//
//  GameNote.swift
//  Shelved
//
//  Created by Pauly Rodriguez on 12/14/26.
//

import Foundation

struct GameNote: Codable, Equatable {
    let text: String // stored properties
    let createdAtEpochMillis: Int64
    
    var createdAt: Date {
        Date(
            timeIntervalSince1970:
                Double(createdAtEpochMillis) / 1000
        )
    }
}
