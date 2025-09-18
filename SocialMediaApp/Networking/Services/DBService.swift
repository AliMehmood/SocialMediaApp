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
    
    
    private var modelContext : ModelContext?
    @Query var posts : [Post]
    @Query var user : User
    
    init(_ context: ModelContext) {
        self.modelContext = context
    }
    
    func fetchPosts(userId: Int, pageIndex: Int, pageSize: Int) -> AnyPublisher<[Post], any Error> {
        return Future<[Post], Error> {[weak self] promise in
            promise(.success(self?.posts ?? []))
        }
        .eraseToAnyPublisher()
    }
    
    func createPost(userId: Int, post: Post) {
        self.user.posts.append(post)
        modelContext?.insert(user)
    }
    
    func deletePosts(postId: Int) {
        if let post = posts.first(where: { $0.id == postId }) {
            modelContext?.delete(post)
        }
    }
    
    func createComment(userId: Int, postId: Int, comment: Comment) {
        
        self.user.posts.first(where: { $0.id == postId })?.comments?.append(comment)
    }
    
    
}

enum DBServiceError : Error{
    case dbNotConnected
}
