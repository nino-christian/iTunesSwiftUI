//
//  AppCoordinator.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

struct AppCoordinator: View {
    @Environment(SessionService.self) private var session
    
    let factory: AppFactory

    var body: some View {
        let _ = print("[DEBUG] > isAuthenticated: \(session.isAuthenticated)")
        
        if session.isAuthenticated {
            DashboardCoordinator(factory: factory.makeDashboardFactory())
        } else {
            AuthCoordinator(factory: factory.makeAuthFactory())
        }
    }
}
