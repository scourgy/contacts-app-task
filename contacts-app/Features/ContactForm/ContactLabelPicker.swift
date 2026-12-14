//
//  ContactLabelPicker.swift
//  contacts-app
//
//  Created by Galin Yonchev on 14.12.26.
//

import SwiftUI

struct ContactLabelPicker<Value: ContactLabel>: View {

    // MARK: - Variables and constants
    let title: String
    @Binding var selection: Value

    // MARK: - Body
    var body: some View {
        Menu {
            Picker(title, selection: $selection) {
                ForEach(Array(Value.allCases), id: \.self) { value in
                    Text(value.title)
                        .tag(value)
                }
            }
        } label: {
            HStack(spacing: StyleConfigurator.smallSpacing) {
                Text(selection.title)
                Image(systemName: "chevron.up.chevron.down")
                    .imageScale(.small)
            }
            .frame(width: StyleConfigurator.typeColumnWidth, alignment: Alignment.leading)
            .frame(minHeight: StyleConfigurator.minimumTouchTarget)
            .contentShape(Rectangle())
        }
    }

}
