//
//  LabeledTextField.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

struct LabeledTextField: View {
    let label:    String
    @Binding var text: String
    let isSecure: Bool

    @FocusState private var isFocused: Bool

    init(label: String, text: Binding<String>, isSecure: Bool = false) {
        self.label    = label
        self._text    = text
        self.isSecure = isSecure
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            labelView(label: label, isFocused: isFocused)

            inputField(text: $text, isSecure: isSecure)
                .focused($isFocused)
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .overlay(border(isFocused: isFocused))
        }
    }
}

// MARK: - Subviews

private extension LabeledTextField {
    func labelView(label: String, isFocused: Bool) -> some View {
        Text(label)
            .font(.caption)
            .foregroundStyle(isFocused ? Color.accentColor : .secondary)
            .animation(.easeInOut(duration: 0.2), value: isFocused)
    }

    @ViewBuilder
    func inputField(text: Binding<String>, isSecure: Bool) -> some View {
        if isSecure {
            SecureField("", text: text)
        } else {
            TextField("", text: text)
        }
    }

    func border(isFocused: Bool) -> some View {
        RoundedRectangle(cornerRadius: 8)
            .stroke(
                isFocused ? Color.accentColor : Color(.systemGray4),
                lineWidth: isFocused ? 1.5 : 1
            )
            .animation(.easeInOut(duration: 0.2), value: isFocused)
    }
}

// MARK: - Preview

#Preview {
    @Previewable @State var username = ""
    @Previewable @State var password = ""

    VStack(spacing: 16) {
        LabeledTextField(label: "Username", text: $username)
        LabeledTextField(label: "Password", text: $password, isSecure: true)
    }
    .padding()
}
