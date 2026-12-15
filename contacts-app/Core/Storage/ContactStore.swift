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
    func addContact(name: String, phoneType: PhoneType, phoneNumber: String?, emailType: EmailType, email: String?)
    func deleteContact(withID id: Int)

}

final class ContactsStore: ContactsStoreProtocol {
    // MARK: - Variables and constants
    private let subject: CurrentValueSubject<[Contact], Never>
    private var nextContactID: Int
    private var cancellables = Set<AnyCancellable>()
    
    var contacts: [Contact] {
        subject.value
    }
    
    var contactsPublisher: AnyPublisher<[Contact], Never> {
        subject.eraseToAnyPublisher()
    }
    
    // MARK: - Lifecycle
    init(persistence: ContactsPersistenceProtocol, initialContacts: [Contact] = SampleContacts.all) {
        let contacts = persistence.loadContacts() ?? initialContacts
        subject = CurrentValueSubject(contacts)
        nextContactID = (contacts.map { $0.id }.max() ?? 0) + 1
        
        subject
            .dropFirst()
            .sink { contacts in
                persistence.saveContacts(contacts)
            }
            .store(in: &cancellables)
    }
    
    // MARK: - Internal
    func contact(withID id: Int) -> Contact? {
        return subject.value.first { $0.id == id }
    }
    
    func addContact(name: String, phoneType: PhoneType, phoneNumber: String?, emailType: EmailType, email: String?) {
        let contact = Contact(id: nextContactID, name: name, phoneType: phoneType, phoneNumber: phoneNumber, emailType: emailType, email: email)
        nextContactID += 1
        subject.value.append(contact)
    }
    
    func deleteContact(withID id: Int) {
        subject.value.removeAll { $0.id == id }
    }
    
    func updateContact(_ contact: Contact) {
        guard let index = subject.value.firstIndex(where: { $0.id == contact.id }) else {
            return
        }
        subject.value[index] = contact
    }
}
