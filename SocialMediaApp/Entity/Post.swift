//
//  File.swift
//  SocialMediaApp
//
//  Created by Mehmood on 05/09/2025.
//

import Foundation
import SwiftData


@Model
class Post : Codable {
    var id: Int?
    var text: String?
    var imageUrl: URL?
    var createdAt: Date?
    var likesCount: Int?
    @Relationship(deleteRule: .cascade ) var comments: [Comment]?
    var assets: [AssetsType]?
    
    
    init(id: Int, user: User, text: String, imageUrl: URL? = nil, createdAt: Date, comments: [Comment], assets: [AssetsType], likesCount : Int) {
        self.id = id
//        self.user = user
        self.text = text
        self.imageUrl = imageUrl
        self.createdAt = createdAt
        self.comments = comments
        self.assets = assets
        self.likesCount = likesCount
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id  = try container.decode(Int.self, forKey: .id)
//        user = try container.decode(User.self, forKey: .user)
        text = try container.decode(String.self, forKey: .text)
        imageUrl = try container.decodeIfPresent(URL.self, forKey: .imageUrl)
        createdAt = try container.decode(Date.self, forKey: .createdAt)
        likesCount = try container.decode(Int.self, forKey: .likesCount)
        comments = try container.decode([Comment].self, forKey: .comments)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(id, forKey: .id)
//        try container.encodeIfPresent(user, forKey: .user)
        try container.encodeIfPresent(text, forKey: .text)
        try container.encodeIfPresent(imageUrl, forKey: .imageUrl)
        try container.encodeIfPresent(createdAt, forKey: .createdAt)
        try container.encodeIfPresent(likesCount, forKey: .likesCount)
        try container.encode(comments, forKey: .comments)
    }
    
    
    enum CodingKeys: String, CodingKey {
        case id
//        case user
        case text
        case imageUrl
        case createdAt
        case likesCount
        case comments
        case assets
    }
}
