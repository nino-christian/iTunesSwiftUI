//
//  SearchCoordinator.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

struct SearchCoordinator<Factory: SearchFactoryProtocol>: View {
    @State private var router = SearchRouter()
    let factory: Factory

    var body: some View {
        NavigationStack(path: $router.path) {
            factory.makeSearchView()
                .navigationDestination(for: SearchRoute.self) { route in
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
