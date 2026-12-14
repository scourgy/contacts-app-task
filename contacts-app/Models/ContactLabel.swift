//
//  ContactLabel.swift
//  contacts-app
//
//  Created by Galin Yonchev on 14.12.26.
//

import Foundation

protocol ContactLabel: CaseIterable, Hashable {

    var title: String { get }

}
