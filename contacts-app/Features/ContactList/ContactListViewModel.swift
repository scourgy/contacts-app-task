//
//  ContactListViewModel.swift
//  contacts-app
//
//  Created by Galin Yonchev on 13.12.26.
//

import Foundation
import Combine

final class ContactListViewModel {
    
    // MARK: - Dependencies
    private let contactsStore: ContactsStoreProtocol
    
    // MARK: - Variables and constants
    private static let otherSectionTitle = "#"
    private var sections: [ContactSection] = []
    private var cancellables = Set<AnyCancellable>()

    var numberOfSections: Int {
        return sections.count
    }
    
    // MARK: - Callbacks
    var onContactsChange: (() -> Void)?
    
    // MARK: - Initialization
    init(contactsStore: ContactsStoreProtocol) {
        self.contactsStore = contactsStore
    }
    
    // MARK: - Public
    func start() {
        contactsStore.contactsPublisher
            .sink { [weak self] contacts in
                self?.updateSections(with: contacts)
            }
            .store(in: &cancellables)
    }

    func title(forSection section: Int) -> String? {
        return contactSection(at: section)?.title
    }

    func numberOfContacts(inSection section: Int) -> Int {
        return contactSection(at: section)?.contacts.count ?? 0
    }

    func contact(atRow row: Int, inSection section: Int) -> Contact? {
        guard let contacts = contactSection(at: section)?.contacts, contacts.indices.contains(row) else {
            return nil
        }
        return contacts[row]
    }
    
    // MARK: - Private
    private func contactSection(at index: Int) -> ContactSection? {
        guard sections.indices.contains(index) else {
            return nil
        }
        return sections[index]
    }

    private func updateSections(with contacts: [Contact]) {
        let sortedContacts = contacts.sorted {
            $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending
        }
        
        var contactsByTitle = Dictionary(grouping: sortedContacts) {
            sectionTitle(for: $0)
        }
        
        let otherContacts = contactsByTitle.removeValue(forKey: ContactListViewModel.otherSectionTitle)
        
        sections = contactsByTitle
            .map { ContactSection(title: $0.key, contacts: $0.value) }
            .sorted { $0.title < $1.title }
        
        if let otherContacts {
            sections.append(ContactSection(title: ContactListViewModel.otherSectionTitle, contacts: otherContacts))
        }
        
        onContactsChange?()
    }
    
    private func sectionTitle(for contact: Contact) -> String {
        let foldedName = contact.name.folding(options: String.CompareOptions.diacriticInsensitive, locale: nil)
        guard let firstCharacter = foldedName.first, firstCharacter.isASCII, firstCharacter.isLetter else {
            return ContactListViewModel.otherSectionTitle
        }
        return String(firstCharacter).uppercased()
    }
}
