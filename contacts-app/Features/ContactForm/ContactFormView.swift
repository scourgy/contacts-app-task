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
    
    // MARK: - Variables and constants
    @State private var isConfirmingDeletion = false
    @State private var isConfirmingDiscard = false

    // MARK: - Body
    var body: some View {
        NavigationStack {
            Form {
                avatarSection
                nameSection
                phoneSection
                emailSection
                if viewModel.canDelete {
                    deleteSection
                }
            }
            .navigationTitle(viewModel.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: ToolbarItemPlacement.cancellationAction) {
                    Button("Cancel") {
                        if viewModel.hasChanges {
                            isConfirmingDiscard = true
                        } else {
                            viewModel.cancel()
                        }
                    }.confirmationDialog("Are you sure you want to discard your changes?", isPresented: $isConfirmingDiscard, titleVisibility: .visible) {
                        Button("Discard changes", role: .destructive) {
                            viewModel.cancel()
                        }
                        Button("Keep editing", role: .cancel) {
                            // Do nothing
                        }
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
        Section {
            HStack(spacing: StyleConfigurator.mediumSpacing) {
                ContactLabelPicker(title: "Phone type", selection: $viewModel.phoneType)
                Divider()
                TextField("Phone number", text: $viewModel.phoneNumber)
                    .keyboardType(.phonePad)
            }
        } header: {
            Text("Phone")
        }
        .frame(height: StyleConfigurator.fieldHeight)
    }

    private var emailSection: some View {
        Section {
            HStack(spacing: StyleConfigurator.mediumSpacing) {
                ContactLabelPicker(title: "Email type", selection: $viewModel.emailType)
                Divider()
                TextField("Email address", text: $viewModel.email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(TextInputAutocapitalization.never)
                    .autocorrectionDisabled()
            }
        } header: {
            Text("Email")
        } footer: {
            if !viewModel.isEmailValid {
                Text("Enter a valid email address.")
                    .foregroundStyle(Color.red)
            }
        }
        .frame(height: StyleConfigurator.fieldHeight)
    }
    
    private var deleteSection: some View {
        Section {
            Button("Delete Contact", role: ButtonRole.destructive) {
                isConfirmingDeletion = true
            }
            .frame(maxWidth: CGFloat.infinity, minHeight: StyleConfigurator.fieldHeight)
            .confirmationDialog("This contact will be deleted.", isPresented: $isConfirmingDeletion, titleVisibility: .visible) {
                Button("Delete Contact", role: ButtonRole.destructive) {
                    viewModel.delete()
                }
            }
        }
    }

}

