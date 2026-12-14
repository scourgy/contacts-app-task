//
//  ViewController.swift
//  contacts-app
//
//  Created by Galin Yonchev on 12.12.26.
//

import UIKit

class ContactListViewController: UITableViewController {
    
    // MARK: - Dependencies
    private let viewModel: ContactListViewModel
    
    // MARK: - Callbacks
    var onContactAction: ((_ action: ContactAction) -> Void)?
    var onSelectContact: ((_ contactID: Int) -> Void)?
    var onAddContact: (() -> Void)?
    
    // MARK: - Initialization
    init(viewModel: ContactListViewModel) {
        self.viewModel = viewModel
        super.init(style: .plain)
    }

    required init?(coder: NSCoder) {
        fatalError("Use init with viewModel.")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationItem()
        setupTableView()
        bindViewModel()
        viewModel.start()
    }
    
    // MARK: - Setup
    private func setupNavigationItem() {
        title = "Contacts"
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addTapped))
    }
    
    private func setupTableView() {
        tableView.register(ContactCell.self, forCellReuseIdentifier: ContactCell.identifier)
    }

    private func bindViewModel() {
        viewModel.onContactsChange = { [weak self] in
            self?.tableView.reloadData()
        }
    }
    
    // MARK: - Actions
    @objc private func addTapped() {
        onAddContact?()
    }

    // MARK: - UITableViewDataSource
    override func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.numberOfSections
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfContacts(inSection: section)
    }

    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return viewModel.title(forSection: section)
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ContactCell.identifier, for: indexPath)
        guard let contactCell = cell as? ContactCell, let contact = viewModel.contact(atRow: indexPath.row, inSection: indexPath.section) else {
            return UITableViewCell()
        }
        contactCell.selectionStyle = .none
        contactCell.configure(with: contact)
        contactCell.onCall = { [weak self] in
            guard let phoneNumber = contact.phoneNumber, let self = self else {
                return
            }
            let callAction = ContactAction.call(phoneNumber: phoneNumber)
            self.onContactAction?(callAction)
        }
        return contactCell
    }
    
    // MARK: - UITableViewDelegate
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let contact = viewModel.contact(atRow: indexPath.row, inSection: indexPath.section) else {
            return
        }
        onSelectContact?(contact.id)
    }

}

