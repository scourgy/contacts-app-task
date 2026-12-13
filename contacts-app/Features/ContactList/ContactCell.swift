//
//  ContactCell.swift
//  contacts-app
//
//  Created by Galin Yonchev on 13.12.26.
//

import Foundation
import UIKit

final class ContactCell: UITableViewCell {
    
    // MARK: - Variables and constants
    static let identifier = "ContactCell"
    private let callButton = UIButton(configuration: UIButton.Configuration.tinted())
    
    // MARK: - Callbacks
    var onCall: (() -> Void)?
    
    // MARK: - Initialization
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupCallButton()
    }
    
    required init?(coder: NSCoder) {
        fatalError("Use init with style and reuseIdentifier")
    }
    
    // MARK: - Lifecycle
    override func prepareForReuse() {
        super.prepareForReuse()
        onCall = nil
    }
    
    // MARK: - Setup
    func configure(with contact: Contact) {
        var content = UIListContentConfiguration.subtitleCell()
        content.text = contact.name
        content.secondaryText = contact.phoneNumber
        content.secondaryTextProperties.color = UIColor.secondaryLabel
        contentConfiguration = content
        accessoryView = contact.phoneNumber == nil ? nil : callButton
    }
    
    // MARK: - Private
    private func setupCallButton() {
        callButton.configuration?.image = UIImage(systemName: "phone.fill")
        callButton.configuration?.cornerStyle = .capsule
        callButton.frame.size = CGSize(width: StyleConfigurator.minimumTouchTarget, height: StyleConfigurator.minimumTouchTarget)
        callButton.addTarget(self, action: #selector(callTapped), for: UIControl.Event.touchUpInside)
    }
    
    // MARK: - Actions
    @objc private func callTapped() {
        onCall?()
    }
    
    
}
