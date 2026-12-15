//
//  Contact.swift
//  contacts-app
//
//  Created by Galin Yonchev on 12.12.26.
//

import Foundation

struct Contact: Codable {
    
    let id: Int
    var name: String
    var phoneType: PhoneType
    var phoneNumber: String?
    var emailType: EmailType
    var email: String?
}
