//
//  FavoritesCoordinator.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

struct FavoritesCoordinator<Factory: FavoritesFactoryProtocol>: View {
    @State private var router = FavoritesRouter()
    let factory: Factory

    var body: some View {
        NavigationStack(path: $router.path) {
            factory.makeFavoritesView()
                .navigationDestination(for: FavoritesRoute.self) { route in
                    factory.makeView(for: route)
                }
        }
        .sheet(item: $router.activeSheet) { modal in
            factory.makeModalView(for: modal)
        }
        .fullScreenCover(item: $router.activeFullScreenCover) { modal in
            factory.makeModalView(for: modal)
        }
        .environment(router)
    }
}
