//
//  ContactFormViewModel.swift
//  contacts-app
//
//  Created by Galin Yonchev on 14.12.26.
//

import Foundation
import Observation

@Observable
final class ContactFormViewModel {
    
    // MARK: - Dependencies
    private let mode: ContactFormMode
    private let contactsStore: ContactsStoreProtocol
    
    // MARK: - Variables and constants
    static let nameLimit = 50
    var name = ""
    var phoneType = PhoneType.mobile
    var phoneNumber = ""
    var emailType = EmailType.home
    var email = ""

    var title: String {
        switch mode {
            case .add:
                return "New Contact"
            case .edit:
                return "Edit Contact"
        }
    }
    
    var nameCounterText: String {
        return "\(name.count)/\(ContactFormViewModel.nameLimit)"
    }
    
    var isEmailValid: Bool {
        let trimmedEmail = trimmed(email)
        guard !trimmedEmail.isEmpty else {
            return true
        }
        return trimmedEmail.wholeMatch(of: #/[^@\s]+@[^@\s]+\.[^@\s]+/#) != nil
    }

    var canSave: Bool {
        return !trimmed(name).isEmpty && isEmailValid
    }
    
    var canDelete: Bool {
        switch mode {
            case .add:
                return false
            case .edit:
                return true
        }
    }
    
    var hasChanges: Bool {
        switch mode {
            case .add:
                return !name.isEmpty || !phoneNumber.isEmpty || !email.isEmpty
            case .edit(let contactID):
                guard let contact = contactsStore.contact(withID: contactID) else {
                    return false
                }
                return name != contact.name
                    || phoneType != contact.phoneType
                    || phoneNumber != (contact.phoneNumber ?? "")
                    || emailType != contact.emailType
                    || email != (contact.email ?? "")
        }
    }
    
    // MARK: - Callbacks
    private let onFinish: () -> Void

    // MARK: - Initialization
    init(mode: ContactFormMode, contactsStore: ContactsStoreProtocol, onFinish: @escaping () -> Void) {
        self.mode = mode
        self.contactsStore = contactsStore
        self.onFinish = onFinish
        loadContact()
    }

    // MARK: - Internal
    func limitName() {
        guard name.count > ContactFormViewModel.nameLimit else {
            return
        }
        name = String(name.prefix(ContactFormViewModel.nameLimit))
    }
    
    func save() {
        let savedName = trimmed(name)
        let savedPhoneNumber = optionalText(phoneNumber)
        let savedEmail = optionalText(email)

        switch mode {
            case .add:
                contactsStore.addContact(name: savedName, phoneType: phoneType, phoneNumber: savedPhoneNumber, emailType: emailType, email: savedEmail)
            case .edit(let contactID):
                let contact = Contact(
                    id: contactID,
                    name: savedName,
                    phoneType: phoneType,
                    phoneNumber: savedPhoneNumber,
                    emailType: emailType,
                    email: savedEmail)
                contactsStore.updateContact(contact)
        }
        onFinish()
    }
    
    func delete() {
        guard case .edit(let contactID) = mode else {
            return
        }
        contactsStore.deleteContact(withID: contactID)
        onFinish()
    }

    func cancel() {
        onFinish()
    }

    // MARK: - Private
    private func loadContact() {
        guard case .edit(let contactID) = mode, let contact = contactsStore.contact(withID: contactID) else {
            return
        }
        name = contact.name
        phoneType = contact.phoneType
        phoneNumber = contact.phoneNumber ?? ""
        emailType = contact.emailType
        email = contact.email ?? ""
    }

    private func trimmed(_ text: String) -> String {
        return text.trimmingCharacters(in: CharacterSet.whitespaces)
    }

    private func optionalText(_ text: String) -> String? {
        let trimmedText = trimmed(text)
        return trimmedText.isEmpty ? nil : trimmedText
    }

}
