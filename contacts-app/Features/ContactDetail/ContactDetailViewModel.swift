//
//  ContactDetailViewModel.swift
//  contacts-app
//
//  Created by Galin Yonchev on 13.12.26.
//

import Foundation
import Combine

final class ContactDetailViewModel {
    
    // MARK: - Dependencies
    private let contactsStore: ContactsStoreProtocol
    
    // MARK: - Variables and constants
    let contactID: Int
    private(set) var contact: Contact?
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Initialization
    init(contactID: Int, contactsStore: ContactsStoreProtocol) {
        self.contactID = contactID
        self.contactsStore = contactsStore
    }
    
    // MARK: - Public
    func start() {
        contactsStore.contactsPublisher
            .sink { [weak self] _ in
                self?.loadContact()
            }
            .store(in: &cancellables)
    }

    // MARK: - Private
    private func loadContact() {
        contact = contactsStore.contact(withID: contactID)
    }
    
}
