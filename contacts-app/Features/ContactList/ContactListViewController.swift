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
        view.backgroundColor = .yellow
        setupNavigationItem()
        bindViewModel()
        viewModel.start()
    }
    
    // MARK: - Setup
    private func setupNavigationItem() {
        title = "Contacts"
    }

    private func bindViewModel() {
        viewModel.onContactsChange = { [weak self] in
            self?.tableView.reloadData()
        }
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
        return UITableViewCell()
    }

}

