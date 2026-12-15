//
//  ContactsPersistence.swift
//  contacts-app
//
//  Created by Galin Yonchev on 15.12.26.
//

import Foundation

protocol ContactsPersistenceProtocol {
    
    func loadContacts() -> [Contact]?
    func saveContacts(_ contacts: [Contact])
    
}

final class FileContactsPersistence: ContactsPersistenceProtocol {
    
    // MARK: - Variables and constants
    private let fileURL: URL
    
    // MARK: - Initialization
    init(fileURL: URL = URL.applicationSupportDirectory.appending(path: "contacts.json")) {
        self.fileURL = fileURL
    }
    
    // MARK: - Internal
    func loadContacts() -> [Contact]? {
        guard let data = try? Data(contentsOf: fileURL) else {
            return nil
        }
        
        do {
            return try JSONDecoder().decode([Contact].self, from: data)
        } catch {
            debugPrint("[ERROR] Loading contacts failed: \(error.localizedDescription)")
            return nil
        }
    }
    
    func saveContacts(_ contacts: [Contact]) {
        do {
            try FileManager.default.createDirectory(at: fileURL.deletingLastPathComponent(), withIntermediateDirectories: true)
            let data = try JSONEncoder().encode(contacts)
            try data.write(to: fileURL, options: Data.WritingOptions.atomic)
        } catch {
            debugPrint("[ERROR] Saving contacts failed: \(error.localizedDescription)")
        }
    }
    
}
