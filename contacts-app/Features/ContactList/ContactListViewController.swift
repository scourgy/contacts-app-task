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
            guard let self = self else { return }
            self.tableView.reloadData()
            self.setNeedsUpdateContentUnavailableConfiguration()
            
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
    
    override func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        guard let contact = viewModel.contact(atRow: indexPath.row, inSection: indexPath.section) else {
            return nil
        }
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { [weak self] _, _, completion in
            self?.confirmDeletion(of: contact, completion: completion)
        }
        let configuration = UISwipeActionsConfiguration(actions: [deleteAction])
        return configuration
    }
    
    private func confirmDeletion(of contact: Contact, completion: @escaping (Bool) -> Void) {
        let alertController = UIAlertController(title: nil, message: "\(contact.name) will be deleted.", preferredStyle: .actionSheet)
        alertController.addAction(UIAlertAction(title: "Delete Contact", style: .destructive) { [weak self] _ in
            self?.viewModel.deleteContact(withID: contact.id)
            completion(true)
        })
        alertController.addAction(UIAlertAction(title: "Cancel", style: .cancel) { _ in
            completion(false)
        })
        present(alertController, animated: true)
    }
    
    override func updateContentUnavailableConfiguration(using state: UIContentUnavailableConfigurationState) {
        guard viewModel.numberOfSections == 0 else {
            contentUnavailableConfiguration = nil
            return
        }
        var configuration = UIContentUnavailableConfiguration.empty()
        configuration.text = "No Contacts"
        configuration.secondaryText = "Tap + to add your first contact."
        contentUnavailableConfiguration = configuration
    }

}

