//
//  Constants.swift

//
//  Created by Mehmood on 16/05/2022.
//

import Foundation
struct Constants{
    enum URLConstants : String {
        case getPostsAPI = "https://www.example.com/posts/getAll?userId="
        case createPostAPI = "https://www.example.com/posts/create"
        case createCommentAPI = "https://www.example.com/posts/{postId}/comments/create"
    }
}
