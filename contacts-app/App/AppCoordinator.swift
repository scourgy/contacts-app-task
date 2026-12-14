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
        let contactListViewController = appContainer.createContactListViewController()
        contactListViewController.onContactAction = { [weak self] action in
            guard let self = self else { return }
            self.perform(action)
        }
        contactListViewController.onSelectContact = { [weak self] contactID in
            guard let self = self else { return }
            self.showContactDetail(contactID: contactID)
        }
        contactListViewController.onAddContact = { [weak self] in
            guard let self = self else { return }
            self.showContactForm(mode: ContactFormMode.add)
        }
        navigationController.setViewControllers([contactListViewController], animated: false)
    }
    
    // MARK: - Private
    private func showContactDetail(contactID: Int) {
        let contactDetailViewController = appContainer.createContactDetailViewController(contactID: contactID)
        contactDetailViewController.onContactAction = { [weak self] action in
            guard let self = self else { return }
            self.perform(action)
        }
        contactDetailViewController.onEditContact = { [weak self] contactID in
            guard let self = self else { return }
            self.showContactForm(mode: ContactFormMode.edit(contactID: contactID))
        }
        contactDetailViewController.onContactDelete = { [weak self] in
            guard let self = self else { return }
            self.navigationController.popToRootViewController(animated: true)
        }
        navigationController.pushViewController(contactDetailViewController, animated: true)
    }
    
    private func showContactForm(mode: ContactFormMode) {
        let viewController = appContainer.createContactFormViewController(mode: mode) { [weak self] in
            guard let self = self else { return }
            self.navigationController.dismiss(animated: true)
        }
        viewController.modalPresentationStyle = .fullScreen
        viewController.isModalInPresentation = true
        navigationController.present(viewController, animated: true)
    }
    
    private func perform(_ action: ContactAction) {
        guard let url = action.url else {
            showActionUnavailableAlert()
            return
        }
        UIApplication.shared.open(url) { [weak self] isOpened in
            guard let self = self else { return }
            if !isOpened {
                self.showActionUnavailableAlert()
            }
        }
    }

    private func showActionUnavailableAlert() {
        let alertController = UIAlertController(title: nil, message: "This action isn't available on this device.", preferredStyle: .alert)
        alertController.addAction(UIAlertAction(title: "OK", style: .default))
        navigationController.present(alertController, animated: true)
    }
}


