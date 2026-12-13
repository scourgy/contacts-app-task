//
//  ContactStore.swift
//  contacts-app
//
//  Created by Galin Yonchev on 12.12.26.
//

import Foundation
import Combine

final class ContactsStore {
    // MARK: - Variables and constants
    private let subject: CurrentValueSubject<[Contact], Never>
    
    var contacts: [Contact] {
        subject.value
    }
    
    var contactsPublisher: AnyPublisher<[Contact], Never> {
        subject.eraseToAnyPublisher()
    }
    
    // MARK: - Lifecycle
    init(contacts: [Contact] = SampleContacts.all) {
        subject = CurrentValueSubject(contacts)
    }
    
    // MARK: - Internal
    func contact(withID id: Contact.ID) -> Contact? {
        contacts.first { $0.id == id }
    }
}
