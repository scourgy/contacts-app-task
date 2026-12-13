//
//  SeparatorView.swift
//  contacts-app
//
//  Created by Galin Yonchev on 13.12.26.
//

import Foundation
import UIKit

final class SeparatorView: UIView {

    // MARK: - Variables and constants
    override var intrinsicContentSize: CGSize {
        return CGSize(width: UIView.noIntrinsicMetric, height: 1)
    }

    // MARK: - Initialization
    init() {
        super.init(frame: CGRect.zero)
        backgroundColor = UIColor.separator
    }

    required init?(coder: NSCoder) {
        fatalError("Use init().")
    }

}
