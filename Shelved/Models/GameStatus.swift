//
//  GameStatus.swift
//  Shelved
//
//  Created by Pauly Rodriguez on 12/14/26.
//

enum GameStatus: String, Codable, CaseIterable {
    case backlog = "BACKLOG"
    case playing = "PLAYING"
    case completed = "COMPLETED"
    
    var displayName: String {
        switch self {
        case .backlog:
            return "Backlog"
        case .playing:
            return "Playing"
        case .completed:
            return "Completed"
        }
    }
}
