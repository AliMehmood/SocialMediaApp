//
//  User.swift
//  SocialMediaApp
//
//  Created by Mehmood on 05/09/2025.
//

import Foundation
import SwiftData


@Model
class User : Codable{
    var id: Int
    var name: String
    var email: String
    var avatar: String
    @Relationship(deleteRule: .cascade ) var posts: [Post]
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case email
        case avatar
        case posts
    }
    
    init(id: Int, name: String, email: String, avatar: String, posts: [Post]) {
        self.id = id
        self.name = name
        self.email = email
        self.avatar = avatar
        self.posts = posts
    }
    // MARK: Encodable and Decodable mandatory methods
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(Int.self, forKey: .id)
        name = try container.decode(String.self, forKey: .name)
        email = try container.decode(String.self, forKey: .email)
        avatar = try container.decode(String.self, forKey: .avatar)
        posts = try container.decode([Post].self, forKey: .posts)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encode(email, forKey: .email)
        try container.encode(avatar, forKey: .avatar)
        try container.encode(posts, forKey: .posts)
    }
    
}
