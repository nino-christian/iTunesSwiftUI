//
//  LoginView.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

struct LoginView<ViewModel: LoginViewModelProtocol>: View {
    @State private var viewModel: ViewModel

    init(viewModel: ViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        VStack(spacing: 32) {
            headerSection()

            fieldsSection(
                email: $viewModel.email,
                password: $viewModel.password
            )

            actionSection(state: viewModel.loginState)
        }
        .padding(.horizontal, 24)
    }
}

// MARK: - Subviews

private extension LoginView {
    func headerSection() -> some View {
        VStack(spacing: 8) {
            Image(systemName: "music.note")
                .font(.system(size: 48))
                .foregroundStyle(Color.accentColor)

            Text("Welcome back")
                .font(.title2.bold())

            Text("Sign in to continue")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(.top, 48)
    }

    func fieldsSection(email: Binding<String>, password: Binding<String>) -> some View {
        VStack(spacing: 16) {
            LabeledTextField(label: "Email", text: email)
                .keyboardType(.emailAddress)
                .textContentType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

            LabeledTextField(label: "Password", text: password, isSecure: true)
                .textContentType(.password)
        }
    }

    func actionSection(state: LoginViewModel.LoginViewState) -> some View {
        VStack(spacing: 12) {
            if case .failure(let message) = state {
                Text(message)
                    .font(.caption)
                    .foregroundStyle(.red)
            }

            Button {
                Task { await viewModel.login() }
            } label: {
                Group {
                    if case .loading = state {
                        ProgressView()
                            .tint(.white)
                    } else {
                        Text("Sign In")
                            .fontWeight(.semibold)
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 48)
            }
            .buttonStyle(.borderedProminent)
            .disabled(viewModel.email.isEmpty || viewModel.password.isEmpty)
        }
    }
}

// MARK: - Preview

#Preview("Idle") {
    LoginView(viewModel: MockLoginViewModel())
}

#Preview("Loading") {
    LoginView(viewModel: MockLoginViewModel(loginStateStub: .loading))
}

#Preview("Failure") {
    LoginView(viewModel: MockLoginViewModel(loginStateStub: .failure("Invalid credentials.")))
}
