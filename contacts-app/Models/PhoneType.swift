//
//  PhoneType.swift
//  contacts-app
//
//  Created by Galin Yonchev on 13.12.26.
//

import Foundation

enum PhoneType: String, ContactLabel, Codable {
    
    case mobile
    case work
    
    var title: String {
        switch self {
            case .mobile:
                return "mobile"
            case .work:
                return "work"
        }
    }
}
