//
//  AppContainer.swift
//  contacts-app
//
//  Created by Galin Yonchev on 12.12.26.
//

import Foundation
import UIKit

final class AppContainer {
    
    // MARK: - Variables and constants
    private let contactsStore: ContactsStoreProtocol
    
    // MARK: - Lifecycle
    init() {
        self.contactsStore = ContactsStore(contacts: SampleContacts.all)
    }
    
    // MARK: - Internal
    func createContactListViewController() -> ContactListViewController {
        let viewModel = ContactListViewModel(contactsStore: contactsStore)
        return ContactListViewController(viewModel: viewModel)
    }
    
}
