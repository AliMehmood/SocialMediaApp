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
    func getRequestForPosts(userId: Int) -> URLRequest{
        let url = URL.init(string: Constants.URLConstants.getPostsAPI.rawValue)
        var request =  URLRequest.init(url: url! )
        request.httpMethod = "GET"
        
        var jsonPayload : [String: Any] = [:]
        jsonPayload["userId"] = userId
        
        request.httpBody = try? JSONSerialization.data(withJSONObject: jsonPayload, options: [])
        return request
    }
    
    func getRequestForCreatePosts(userId: Int, post: Post) -> URLRequest{
        let url = URL.init(string: Constants.URLConstants.getPostsAPI.rawValue)
        var request =  URLRequest.init(url: url! )
        let postObject =  try? JSONSerialization.data(withJSONObject: post, options: [])
        
        var jsonPayload : [String: Any] = [:]
        jsonPayload["userId"] = userId
        jsonPayload["post"] = postObject
        
        request.httpBody = try? JSONSerialization.data(withJSONObject: jsonPayload)
        return request
    }
    
    func getRequestForPostComment(userId: Int, postId: Int, comment: Comment) -> URLRequest{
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
