//
//  DBService.swift
//  SocialMediaApp
//
//  Created by Mehmood on 04/09/2025.
//

import Foundation
import Combine
import SwiftData
import SwiftUI


//singleton class
final class DBService: NSObject, ServiceProtocol {
    
    
    
    
    @Environment(\.modelContext) private var modelContext
    @Query var posts : [Post]
    
    static let shared = DBService.init()
    
    fileprivate override init() {}
    
    func fetchPosts(userId: Int, pageIndex: Int, pageSize: Int) -> AnyPublisher<[Post], any Error> {
        return Future<[Post], Error> {[weak self] promise in
            promise(.success(self?.posts ?? []))
        }
        .eraseToAnyPublisher()
    }
    
    func createPost(userId: Int, post: Post) {
        modelContext.insert(post)
    }
    
    func deletePosts(postId: Int) {
        if let post = posts.first(where: { $0.id == postId }) {
            modelContext.delete(post)
        }
    }
    
    func createComment(userId: Int, postId: Int, comment: Comment) {
        if let post = posts.first(where: { $0.id == postId && ($0.user?.id ?? 0 ) == userId  }) {
            modelContext.insert(comment)
        }
    }
    
    
}

enum DBServiceError : Error{
    case dbNotConnected
}
