//
//  RequestManager.swift
//  SocialMediaApp
//
//  Created by Mehmood on 04/09/2025.
//

import Foundation
import Combine

enum Result<T> {
    case success(T)
    case failure(Error)
}

enum RequestError : Error{
    case badURL
}

final class RequestManager: NSObject {
    
    // use singleton pattern
    static let shared = RequestManager()
    fileprivate override init() {}
    var cancellableBag : Set<AnyCancellable> = []
    
    fileprivate let sessionManager: URLSession = {
        return getSession()
    }()
    
    fileprivate static func getSession() -> URLSession{
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 120.0
        return URLSession(configuration: configuration)
    }
    
    func performRequest<T: Codable>(request:URLRequest) -> AnyPublisher<T, Error>  {
        return Future<T, Error> {promise in
            guard let url = request.url else {
                return promise(.failure(RequestError.badURL))
            }
            
            self.sessionManager.dataTaskPublisher(for: url)
                .map(\.data)
                .decode(type: T.self, decoder: JSONDecoder())
                .receive(on: RunLoop.main)
                .sink { completion in
                    
                    switch completion {
                    case .failure(let error):
                        print("Error: \(error)")
                    case .finished:
                        break
                    }
                    
                } receiveValue: { data in
                    promise(.success(data))
                }
                .store(in: &self.cancellableBag)

            
        }.eraseToAnyPublisher()
        
    }
    
}

