//
//  EmailType.swift
//  contacts-app
//
//  Created by Galin Yonchev on 13.12.26.
//

import Foundation

enum EmailType: String, ContactLabel, Codable {
    
    case school
    case work
    case home
    
    var title: String {
        switch self {
            case .school:
                return "school"
            case .work:
                return "work"
            case .home:
                return "home"
        }
    }
}
