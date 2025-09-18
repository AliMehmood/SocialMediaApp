//
//  TrendingRouter.swift

//
//  Created by Mehmood on 16/05/2022.
//

import Foundation
import UIKit
import SwiftData
import Combine

class HomeRouter {
    
    func createModule(dbContext : ModelContext) -> HomeView {
        // Clean Arch style initialization, bottom-up
        
        let interactor = HomeInteractor.init(dbService: DBService.init(dbContext), networkService: NetworkService.shared)
        
        let presenter = HomePresenter()
        presenter.router =  PassthroughSubject<HomeRouter, Never>()
        presenter.router?.send(self)
        presenter.interactor = PassthroughSubject<HomeInteractor, Never>()
        presenter.interactor?.send(interactor)
        
        var view = HomeView()
        
        view.presenter = PassthroughSubject<HomePresenter, Never>()
        view.presenter.send(presenter)
        return view
        
    }
    
}
