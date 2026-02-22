//
//  AuthRouter.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

// MARK: - Route

enum AuthRoute: AppRoute { }

// MARK: - Modal

enum AuthModal: AppRoute { }

// MARK: - Router

@Observable
final class AuthRouter: Router {
    typealias Route = AuthRoute
    typealias Modal = AuthModal

    var path = NavigationPath()
    var activeSheet: AuthModal?
    var activeFullScreenCover: AuthModal?
}
