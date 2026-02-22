//
//  AuthFactory.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

@MainActor
final class AuthFactory: AuthFactoryProtocol {
    private let session: any SessionServiceProtocol

    init(session: any SessionServiceProtocol) {
        self.session = session
    }

    func makeLoginView() -> some View {
        LoginView(viewModel: LoginViewModel(session: session))
    }
}
