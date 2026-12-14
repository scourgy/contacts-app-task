//
//  ContactFormView.swift
//  contacts-app
//
//  Created by Galin Yonchev on 14.12.26.
//

import SwiftUI

struct ContactFormView: View {

    // MARK: - Dependencies
    @Bindable var viewModel: ContactFormViewModel

    // MARK: - Body
    var body: some View {
        NavigationStack {
            Form {
                avatarSection
                nameSection
                phoneSection
                emailSection
            }
            .navigationTitle(viewModel.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: ToolbarItemPlacement.cancellationAction) {
                    Button("Cancel") {
                        viewModel.cancel()
                    }
                }
                ToolbarItem(placement: ToolbarItemPlacement.confirmationAction) {
                    Button("Save") {
                        viewModel.save()
                    }
                    .disabled(!viewModel.canSave)
                }
            }
        }
    }

    // MARK: - Sections
    private var avatarSection: some View {
        Section {
            Image(systemName: StyleConfigurator.avatarSymbolName)
                .resizable()
                .scaledToFit()
                .frame(height: StyleConfigurator.avatarDiameter)
                .frame(maxWidth: CGFloat.infinity)
                .foregroundStyle(Color(UIColor.systemGray3))
                .accessibilityHidden(true)
        }
        .listRowBackground(Color.clear)
    }

    private var nameSection: some View {
        Section {
            TextField("Name", text: $viewModel.name)
                .textInputAutocapitalization(TextInputAutocapitalization.words)
                .onChange(of: viewModel.name) {
                    viewModel.limitName()
                }
        } footer: {
            Text(viewModel.nameCounterText)
                .frame(maxWidth: CGFloat.infinity, alignment: Alignment.trailing)
        }
        .frame(height: StyleConfigurator.fieldHeight)
    }

    private var phoneSection: some View {
        Section("Phone") {
            HStack(spacing: StyleConfigurator.mediumSpacing) {
                ContactLabelPicker(title: "Phone type", selection: $viewModel.phoneType)
                Divider()
                TextField("Phone number", text: $viewModel.phoneNumber)
                    .keyboardType(.phonePad)
            }
        }
        .frame(height: StyleConfigurator.fieldHeight)
    }

    private var emailSection: some View {
        Section("Email") {
            HStack(spacing: StyleConfigurator.mediumSpacing) {
                ContactLabelPicker(title: "Email type", selection: $viewModel.emailType)
                Divider()
                TextField("Email address", text: $viewModel.email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(TextInputAutocapitalization.never)
                    .autocorrectionDisabled()
            }
        }
        .frame(height: StyleConfigurator.fieldHeight)
    }

}

