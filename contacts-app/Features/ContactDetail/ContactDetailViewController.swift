//
//  ContactDetailViewController.swift
//  contacts-app
//
//  Created by Galin Yonchev on 13.12.26.
//

import Foundation
import UIKit

final class ContactDetailViewController: UIViewController {
    
    // MARK: - Dependencies
    private let viewModel: ContactDetailViewModel
    
    // MARK: - Variables and constants
    private let avatarImageView = UIImageView(image: UIImage(systemName: StyleConfigurator.avatarSymbolName))
    private let nameLabel = UILabel()
    private lazy var callButton = makeActionButton(title: "call", systemImageName: "phone.fill", action: #selector(callTapped))
    private lazy var messageButton = makeActionButton(title: "message", systemImageName: "message.fill", action: #selector(messageTapped))
    private lazy var mailButton = makeActionButton(title: "mail", systemImageName: "envelope.fill", action: #selector(mailTapped))
    private let phoneRowView = ContactDetailRowView()
    private let emailRowView = ContactDetailRowView()
    private let bottomSeparatorView = SeparatorView()
    
    // MARK: - Callbacks
    var onContactAction: ((_ action: ContactAction) -> Void)?
    var onEditContact: ((_ contactID: Int) -> Void)?
    var onContactDelete: (() -> Void)?
    
    // MARK: - Initialization
    init(viewModel: ContactDetailViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("Use init with viewModel.")
    }
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationItem()
        setupViews()
        setupLayout()
        bindViewModel()
        viewModel.start()
    }
    
    // MARK: - Setup
    private func setupNavigationItem() {
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .edit, target: self, action: #selector(editTapped))
    }
    
    private func setupViews() {
        view.backgroundColor = UIColor.systemBackground

        avatarImageView.contentMode = .scaleAspectFit
        avatarImageView.tintColor = UIColor.systemGray3

        nameLabel.font = UIFont.preferredFont(forTextStyle: UIFont.TextStyle.title1)
        nameLabel.adjustsFontForContentSizeCategory = true
        nameLabel.textAlignment = .center
        nameLabel.numberOfLines = 0
    }

    private func setupLayout() {
        let buttonsStackView = UIStackView(arrangedSubviews: [callButton, messageButton, mailButton])
        buttonsStackView.distribution = .fillEqually
        buttonsStackView.spacing = StyleConfigurator.mediumSpacing

        let contentStackView = UIStackView(arrangedSubviews: [avatarImageView, nameLabel, buttonsStackView, phoneRowView, emailRowView, bottomSeparatorView])
        contentStackView.axis = .vertical
        contentStackView.setCustomSpacing(StyleConfigurator.mediumSpacing, after: avatarImageView)
        contentStackView.setCustomSpacing(StyleConfigurator.largeSpacing, after: nameLabel)
        contentStackView.setCustomSpacing(StyleConfigurator.extraLargeSpacing, after: buttonsStackView)
        contentStackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(contentStackView)

        let safeArea = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            contentStackView.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: StyleConfigurator.largeSpacing),
            contentStackView.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: StyleConfigurator.largeSpacing),
            contentStackView.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -StyleConfigurator.largeSpacing),
            avatarImageView.heightAnchor.constraint(equalToConstant: StyleConfigurator.avatarDiameter),
            buttonsStackView.heightAnchor.constraint(equalToConstant: StyleConfigurator.actionButtonHeight)
        ])
    }

    private func bindViewModel() {
        viewModel.onContactChange = { [weak self] contact in
            self?.show(contact)
        }
        viewModel.onContactDelete = { [weak self] in
            self?.onContactDelete?()
        }
    }
    
    // MARK: - Private
    private func makeActionButton(title: String, systemImageName: String, action: Selector) -> UIButton {
        var configuration = UIButton.Configuration.tinted()
        configuration.title = title
        configuration.image = UIImage(systemName: systemImageName)
        configuration.imagePlacement = NSDirectionalRectEdge.top
        configuration.imagePadding = StyleConfigurator.smallSpacing

        let button = UIButton(configuration: configuration)
        button.addTarget(self, action: action, for: UIControl.Event.touchUpInside)
        return button
    }

    private func show(_ contact: Contact) {
        nameLabel.text = contact.name

        callButton.isEnabled = contact.phoneNumber != nil
        messageButton.isEnabled = contact.phoneNumber != nil
        mailButton.isEnabled = contact.email != nil

        phoneRowView.configure(caption: contact.phoneType.title, value: contact.phoneNumber ?? "")
        phoneRowView.isHidden = contact.phoneNumber == nil

        emailRowView.configure(caption: contact.emailType.title, value: contact.email ?? "")
        emailRowView.isHidden = contact.email == nil

        bottomSeparatorView.isHidden = phoneRowView.isHidden && emailRowView.isHidden
    }
    
    // MARK: - Actions
    @objc private func editTapped() {
        onEditContact?(viewModel.contactID)
    }
    
    @objc private func callTapped() {
        guard let phoneNumber = viewModel.contact?.phoneNumber else {
            return
        }
        let callAction = ContactAction.call(phoneNumber: phoneNumber)
        onContactAction?(callAction)
    }

    @objc private func messageTapped() {
        guard let phoneNumber = viewModel.contact?.phoneNumber else {
            return
        }
        let messageAction = ContactAction.message(phoneNumber: phoneNumber)
        onContactAction?(messageAction)
    }

    @objc private func mailTapped() {
        guard let email = viewModel.contact?.email else {
            return
        }
        let emailAction = ContactAction.email(address: email)
        onContactAction?(emailAction)
    }
    
}
