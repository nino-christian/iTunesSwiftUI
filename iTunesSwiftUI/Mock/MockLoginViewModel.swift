//
//  MockLoginViewModel.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

@Observable
final class MockLoginViewModel: LoginViewModelProtocol {
    var email: String = ""
    var password: String = ""
    var loginState: LoginViewModel.LoginViewState

    init(loginStateStub: LoginViewModel.LoginViewState = .idle) {
        self.loginState = loginStateStub
    }

    func login() async {}
}
