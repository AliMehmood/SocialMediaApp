//
//  DBService.swift
//  SocialMediaApp
//
//  Created by Mehmood on 04/09/2025.
//

import Combine
import SwiftData


//singleton class
final class DBService: ServiceProtocol {
    
    
    private var modelContext : ModelContext?
    var users : [User]?
    var userId : Int = 1
    
    init(_ context: ModelContext) {
        self.modelContext = context
        
    }
    
    func fetchPosts(userId: Int, pageIndex: Int, pageSize: Int) -> AnyPublisher<[Post], any Error> {
        Future<[Post], any Error> { promise in
            self.users = try? self.modelContext?.fetch(FetchDescriptor<User>())
            promise(.success(self.users?.first(where: {$0.id == userId})?.posts ?? []))
        }.eraseToAnyPublisher()
    }
    
    func createPost(userId: Int, post: Post) {
        self.users?.first(where: {$0.id == userId})?.posts.append(post)
    }
    
    func deletePosts(postId: Int) {
        users?.first(where: {$0.id == userId })?.posts.removeAll(where: { $0.id == postId })
    }
    
    func createComment(userId: Int, postId: Int, comment: Comment) {
        self.users?.first(where: {$0.id == userId})?.posts.first(where: { $0.id == postId })?.comments?.append(comment)
    }
    
    
}

enum DBServiceError : Error{
    case dbNotConnected
}
