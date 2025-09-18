//
//  HomeInteractor.swift

//
//  Created by Mehmood on 16/05/2022.
//

import Foundation
import Combine
import SwiftUICore

class HomeInteractor : ObservableObject {
    
    //Important: Router will initialize these 2 services
    var networkService: NetworkService?
    var dbService: DBService?
    
    private var cancellableBag = Set<AnyCancellable>()
    
    init(dbService : DBService?, networkService : NetworkService?){
        self.dbService = dbService
        self.networkService = networkService
    }
    
    func fetchPosts(userId: Int, pageIndex: Int, pageSize: Int) -> Future<[Post], Never>{
        return Future<[Post], Never>{ promise in
            
            self.networkService?.fetchPosts(userId: userId, pageIndex: pageIndex, pageSize: pageSize)
                .receive(on: RunLoop.main)
                .sink(receiveCompletion: { completion in
                    
                    switch completion {
                    case .failure(let error):
                        print("Error: \(error)")
                    case .finished:
                        break
                    }
                    
                }, receiveValue: {posts in
                    promise(.success(posts))
                })
                .store(in: &self.cancellableBag)
        }
        
    }
}

