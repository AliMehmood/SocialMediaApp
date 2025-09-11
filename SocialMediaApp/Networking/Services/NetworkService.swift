//  SocialMediaApp
//
//  Created by Mehmood on 04/09/2025.
//

import Foundation
import Combine
//singleton class
final class NetworkService: NSObject, ServiceProtocol {
    
    
    
    let requestManager = RequestManager.shared
    static let shared = NetworkService.init()
    
    fileprivate override init() {}
    
    func fetchPosts(userId: Int, pageIndex: Int, pageSize: Int) -> AnyPublisher<[Post], any Error> {
        let request = RequestBuilder.shared.getRequestForPosts(userId: userId)
        let publisher : AnyPublisher<[Post], Error> = self.requestManager.performRequest(request: request)
        return publisher
    }
    
    func createPost(userId: Int, post: Post) {
        let request = RequestBuilder.shared.getRequestForCreatePosts(userId: userId, post: post)
        let _ : AnyPublisher<[Post], Error> = self.requestManager.performRequest(request: request)
//        return publisher
    }
    
    func createComment(userId: Int, postId: Int, comment: Comment) {
        let request = RequestBuilder.shared.getRequestForPostComment(userId: userId, postId: postId, comment: comment)
        let _ : AnyPublisher<[Post], Error> = self.requestManager.performRequest(request: request)
    }
}

