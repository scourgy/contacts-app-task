//
//  ContactDetailRowView.swift
//  contacts-app
//
//  Created by Galin Yonchev on 13.12.26.
//

import Foundation
import UIKit

final class ContactDetailRowView: UIStackView {
    
    // MARK: - Variables and constants
    private let separatorView = SeparatorView()
    private let captionLabel = UILabel()
    private let valueLabel = UILabel()
    
    // MARK: - Initialization
    init() {
        super.init(frame: CGRect.zero)
        setupLabels()
        setupLayout()
    }

    required init(coder: NSCoder) {
        fatalError("Use init().")
    }
    
    // MARK: - Setup
    func configure(caption: String, value: String) {
        captionLabel.text = caption
        valueLabel.text = value
    }

    // MARK: - Private
    private func setupLabels() {
        captionLabel.font = UIFont.preferredFont(forTextStyle: UIFont.TextStyle.subheadline)
        captionLabel.textColor = UIColor.secondaryLabel
        captionLabel.adjustsFontForContentSizeCategory = true

        valueLabel.font = UIFont.preferredFont(forTextStyle: UIFont.TextStyle.body)
        valueLabel.numberOfLines = 0
        valueLabel.adjustsFontForContentSizeCategory = true
    }

    private func setupLayout() {
        axis = NSLayoutConstraint.Axis.vertical
        spacing = StyleConfigurator.smallSpacing
        addArrangedSubview(separatorView)
        addArrangedSubview(captionLabel)
        addArrangedSubview(valueLabel)
        setCustomSpacing(StyleConfigurator.mediumSpacing, after: separatorView)
        isLayoutMarginsRelativeArrangement = true
        directionalLayoutMargins = NSDirectionalEdgeInsets(top: 0, leading: 0, bottom: StyleConfigurator.mediumSpacing, trailing: 0)
    }
    
}
