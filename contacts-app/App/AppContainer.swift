//
//  AppContainer.swift
//  contacts-app
//
//  Created by Galin Yonchev on 12.12.26.
//

import Foundation
import UIKit
import SwiftUI

final class AppContainer {
    
    // MARK: - Variables and constants
    private let contactsStore: ContactsStoreProtocol
    
    // MARK: - Initialization
    init() {
        self.contactsStore = ContactsStore(persistence: FileContactsPersistence(), initialContacts: SampleContacts.all)
    }
    
    // MARK: - Internal
    func createContactListViewController() -> ContactListViewController {
        let viewModel = ContactListViewModel(contactsStore: contactsStore)
        return ContactListViewController(viewModel: viewModel)
    }
    
    func createContactDetailViewController(contactID: Int) -> ContactDetailViewController {
        let viewModel = ContactDetailViewModel(contactID: contactID, contactsStore: contactsStore)
        return ContactDetailViewController(viewModel: viewModel)
    }
    
    func createContactFormViewController(mode: ContactFormMode, onFinish: @escaping () -> Void) -> UIViewController {
        let viewModel = ContactFormViewModel(mode: mode, contactsStore: contactsStore, onFinish: onFinish)
        return UIHostingController(rootView: ContactFormView(viewModel: viewModel))
    }
    
}
