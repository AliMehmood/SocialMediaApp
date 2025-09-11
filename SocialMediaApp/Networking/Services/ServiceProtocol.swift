//
//  ServiceProtocol.swift

//
//  Created by Mehmood on 18/05/2022.
//

import Foundation
import Combine

protocol ServiceProtocol{
    func fetchPosts(userId: Int, pageIndex: Int, pageSize: Int)  -> AnyPublisher<[Post], Error>
    func createPost(userId: Int, post: Post)
    func createComment(userId: Int, postId: Int, comment : Comment)
}
