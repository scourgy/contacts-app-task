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
        switch self {
            case .call(let phoneNumber):
                return URL(string: "tel:\(ContactAction.dialableNumber(from: phoneNumber))")
            case .message(let phoneNumber):
                return URL(string: "sms:\(ContactAction.dialableNumber(from: phoneNumber))")
            case .email(let address):
                return URL(string: "mailto:\(address)")
        }
    }

    private static func dialableNumber(from phoneNumber: String) -> String {
        return phoneNumber.filter { $0.isNumber || $0 == "+" }
    }

}
