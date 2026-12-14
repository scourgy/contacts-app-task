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
    
    func deleteContact(withID id: Int) {
        contactsStore.deleteContact(withID: id)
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
            .sorted { $0.title.localizedStandardCompare($1.title) == .orderedAscending }
        
        if let otherContacts {
            sections.append(ContactSection(title: ContactListViewModel.otherSectionTitle, contacts: otherContacts))
        }
        
        onContactsChange?()
    }
    
    private func sectionTitle(for contact: Contact) -> String {
        guard let firstCharacter = contact.name.first, firstCharacter.isLetter else {
            return ContactListViewModel.otherSectionTitle
        }
        let letter = String(firstCharacter)
        let foldedLetter = letter.folding(options: String.CompareOptions.diacriticInsensitive, locale: nil)
        let isLatinLetter = foldedLetter.unicodeScalars.allSatisfy { $0.isASCII }
        return (isLatinLetter ? foldedLetter : letter).uppercased()
    }
}
