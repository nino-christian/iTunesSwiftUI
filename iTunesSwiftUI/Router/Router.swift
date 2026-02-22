//
//  Router.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

protocol Router: AnyObject, Observable {
    associatedtype Route: AppRoute
    associatedtype Modal: AppRoute

    var path: NavigationPath { get set }
    var activeSheet: Modal? { get set }
    var activeFullScreenCover: Modal? { get set }
}

// MARK: - Stack Navigation

extension Router {
    func navigate(to route: Route) { path.append(route) }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() { path.removeLast(path.count) }
}

// MARK: - Modal Navigation

extension Router {
    func presentSheet(_ modal: Modal) { activeSheet = modal }
    func presentFullScreen(_ modal: Modal) { activeFullScreenCover = modal }

    func dismiss() {
        activeSheet = nil
        activeFullScreenCover = nil
    }
}
