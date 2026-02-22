//
//  SessionService.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

@Observable
final class SessionService: SessionServiceProtocol {
    private enum Keys {
        static let isAuthenticated = "session_isAuthenticated"
    }

    private(set) var isAuthenticated: Bool {
        didSet {
            print("[DEBUG] > \(isAuthenticated)")
        }
    }

    init() {
        isAuthenticated = UserDefaults.standard.bool(forKey: Keys.isAuthenticated)
    }

    @MainActor
    func login() {
        isAuthenticated = true
        UserDefaults.standard.set(true, forKey: Keys.isAuthenticated)
    }

    @MainActor
    func logout() {
        isAuthenticated = false
        Task(priority: .background) {
            UserDefaults.standard.set(true, forKey: Keys.isAuthenticated)
        }
    }
}
