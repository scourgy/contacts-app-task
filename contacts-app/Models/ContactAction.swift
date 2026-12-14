//
//  ContactAction.swift
//  contacts-app
//
//  Created by Galin Yonchev on 13.12.26.
//

import Foundation

enum ContactAction {

    case call(phoneNumber: String)
    case message(phoneNumber: String)
    case email(address: String)

    var url: URL? {
        var components = URLComponents()
        switch self {
            case .call(let phoneNumber):
                components.scheme = "tel"
                components.path = ContactAction.dialableNumber(from: phoneNumber)
            case .message(let phoneNumber):
                components.scheme = "sms"
                components.path = ContactAction.dialableNumber(from: phoneNumber)
            case .email(let address):
                components.scheme = "mailto"
                components.path = address
        }
        guard !components.path.isEmpty else {
            return nil
        }
        return components.url
    }

    private static func dialableNumber(from phoneNumber: String) -> String {
        return phoneNumber.filter { ($0.isASCII && $0.isNumber) || $0 == "+" }
    }

}
