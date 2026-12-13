//
//  AppCoordinator.swift
//  contacts-app
//
//  Created by Galin Yonchev on 13.12.26.
//

import Foundation
import UIKit

final class AppCoordinator {
    
    // MARK: - Dependencies
    private let appContainer: AppContainer
    
    // MARK: - Variables and constants
    private let navigationController = UINavigationController()

    var rootViewController: UIViewController {
        return navigationController
    }
    
    // MARK: - Initialization
    init(appContainer: AppContainer) {
        self.appContainer = appContainer
    }
    
    // MARK: - Public
    func start() {
        let viewController = appContainer.createContactListViewController()
        navigationController.setViewControllers([viewController], animated: false)
    }
}


