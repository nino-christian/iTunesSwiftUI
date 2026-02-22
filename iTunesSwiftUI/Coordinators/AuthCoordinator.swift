//
//  AuthCoordinator.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

struct AuthCoordinator<Factory: AuthFactoryProtocol>: View {
    @State private var router = AuthRouter()
    let factory: Factory

    var body: some View {
        NavigationStack(path: $router.path) {
            factory.makeLoginView()
        }
        .environment(router)
    }
}
