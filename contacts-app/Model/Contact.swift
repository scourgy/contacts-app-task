//
//  Contact.swift
//  contacts-app
//
//  Created by Galin Yonchev on 12.12.26.
//

import Foundation

// MARK: - Contact
struct Contact: Identifiable, Hashable, Sendable {
    let id: Int
    var name: String
    var phoneType: PhoneType
    var phoneNumber: String?
    var emailType: EmailType
    var email: String?
}

// MARK: - Contact label
protocol ContactLabel: CaseIterable, Hashable, Identifiable, Sendable {
    var title: String { get }
}

extension ContactLabel {
    var id: Self { self }
}

// MARK: - Phone type
enum PhoneType {
    case mobile
    case work
    case home
    
    var title: String {
        switch self {
            case .mobile: String(format: "mobile")
            case .work: String(format: "work")
            case .home: String(format: "home")
        }
    }
}

// MARK: - Email type
enum EmailType {
    case school
    case work
    case home
    
    var title: String {
        switch self {
            case .school: String(format: "school")
            case .work: String(format: "work")
            case .home: String(format: "home")
        }
    }
}
