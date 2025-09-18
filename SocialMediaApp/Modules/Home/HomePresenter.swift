//
//  TrendingsPresenter.swift

//
//  Created by Mehmood on 16/05/2022.
//

import Foundation
import Combine
import SwiftUICore

class HomePresenter {
    
    var interactor : PassthroughSubject<HomeInteractor, Never>?
    var router : PassthroughSubject<HomeRouter, Never>?
    
    
    @Published var posts : [Post] = []
    var cancellableBag : Set<AnyCancellable> = []
    
    
    
    
    
    func startFetchingPosts() {
        
        var userId : Int = 1
        var pageIndex : Int = 1
        var pageSize : Int = 10
        
        let _ = self.interactor?.sink {[weak self] interactor in
            guard let self = self else { return }
            
            interactor.fetchPosts(userId: userId, pageIndex: pageIndex, pageSize: pageSize)
                .sink { completion in
                    switch completion {
                    case .finished:
                        print("finished")
                        break
                    case .failure:
                        print("failed")
                    }
                } receiveValue: { posts in
                    self.posts = posts
                }
                .store(in: &self.cancellableBag)
        }
    }
    

}

extension HomePresenter{
    
    func reposFetchedSuccess(postsArray: [Post]) {
        self.posts = postsArray
    }
    
}
