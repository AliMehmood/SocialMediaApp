//
//  Comment.swift
//  SocialMediaApp
//
//  Created by Mehmood on 05/09/2025.
//

import Foundation
import SwiftData

@Model
class Comment : Codable {
    var id: Int
    var text: String
    var commenter: User
    var createdAt: Date
    var assets: [String]
//    var comments: [Comment]
    
    
    init(id: Int, text: String, user: User, createdAt: Date, assets: [String], comments: [Comment]) {
        self.id = id
        self.text = text
        self.commenter = user
        self.createdAt = createdAt
        self.assets = assets
//        self.comments = comments
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case text
        case user
        case createdAt
        case assets
        case comments
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(Int.self, forKey: .id)
        text = try container.decode(String.self, forKey: .text)
        commenter = try container.decode(User.self, forKey: .user)
        createdAt = try container.decode(Date.self, forKey: .createdAt)
        assets = try container.decode([String].self, forKey: .assets)
//        comments = try container.decode([Comment].self, forKey: .comments)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(text, forKey: .text)
        try container.encode(commenter, forKey: .user)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(assets, forKey: .assets)
//        try container.encode(comments, forKey: .comments)
    }
}
