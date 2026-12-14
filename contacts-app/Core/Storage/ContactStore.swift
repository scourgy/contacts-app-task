//
//  ContactStore.swift
//  contacts-app
//
//  Created by Galin Yonchev on 12.12.26.
//

import Foundation
import Combine

protocol ContactsStoreProtocol {

    var contactsPublisher: AnyPublisher<[Contact], Never> { get }
    func contact(withID id: Int) -> Contact?
    func updateContact(_ contact: Contact)

}

final class ContactsStore: ContactsStoreProtocol {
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
    func contact(withID id: Int) -> Contact? {
        return subject.value.first { $0.id == id }
    }
    
    func updateContact(_ contact: Contact) {
        guard let index = subject.value.firstIndex(where: { $0.id == contact.id }) else {
            return
        }
        subject.value[index] = contact
    }
}
