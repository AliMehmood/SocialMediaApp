//
//  RequestBuilder.swift
//  SocialMediaApp
//
//  Created by Mehmood on 04/09/2025.
//

import Foundation

final class RequestBuilder{

    static var shared = RequestBuilder()
    fileprivate init(){}
    
    // MARK: Custom Request
    func requestForPosts(userId: Int, post: Post? = nil, httpMethod : String) -> URLRequest{
        let url = URL.init(string: Constants.URLConstants.getPostsAPI.rawValue)
        var request =  URLRequest.init(url: url! )
        request.httpMethod = httpMethod
        
        let postObject = post.flatMap { p in try? JSONSerialization.data(withJSONObject: p, options: []) }
        
        var jsonPayload : [String: Any] = [:]
        jsonPayload["userId"] = userId
        jsonPayload["post"] = postObject.flatMap { $0 }
        
        request.httpBody = try? JSONSerialization.data(withJSONObject: jsonPayload, options: [])
        return request
    }
    
    func requestForComment(userId: Int, postId: Int, comment: Comment, httpMethod : String) -> URLRequest{
        let url = URL.init(string: Constants.URLConstants.getPostsAPI.rawValue)?
            .appendingPathComponent("userId=\(userId)")
        var request =  URLRequest.init(url: url! )
        
        let commentObject =  try? JSONSerialization.data(withJSONObject: comment, options: [])
        
        var jsonPayload : [String: Any] = [:]
        jsonPayload["userId"] = userId
        jsonPayload["postId"] = postId
        jsonPayload["comment"] = commentObject
        
        request.httpBody = try? JSONSerialization.data(withJSONObject: jsonPayload)
        return request
    }
    
    
    
}
