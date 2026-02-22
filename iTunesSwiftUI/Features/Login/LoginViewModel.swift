//
//  LoginViewModel.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

@Observable
final class LoginViewModel: LoginViewModelProtocol {

    // MARK: - State Machine

    enum LoginViewState {
        case idle
        case loading
        case success
        case failure(String)
    }

    // MARK: - Properties

    var email:    String = ""
    var password: String = ""

    private(set) var loginState: LoginViewState = .idle

    // MARK: - Dependencies

    private let session: any SessionServiceProtocol

    // MARK: - Init

    init(session: any SessionServiceProtocol) {
        self.session = session
    }
}

// MARK: - Public Methods

extension LoginViewModel {
    func login() async {
        loginState = .loading

        do {
            try await Task.sleep(for: .seconds(1))
            session.login()
            loginState = .success
        } catch {
            loginState = .failure("Something went wrong. Please try again.")
        }
    }
}
