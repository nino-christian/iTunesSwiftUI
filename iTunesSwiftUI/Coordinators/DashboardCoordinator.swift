//
//  DashboardCoordinator.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

struct DashboardCoordinator<Factory: DashboardFactoryProtocol>: View {
    @State private var router = DashboardRouter()
    let factory: Factory

    var body: some View {
        @Bindable var router = router

        TabView(selection: $router.selectedTab) {
            factory.makeSearchCoordinator()
                .tabItem { Label("Search", systemImage: "magnifyingglass") }
                .tag(DashboardTab.search)

            factory.makeFavoritesCoordinator()
                .tabItem { Label("Favorites", systemImage: "heart") }
                .tag(DashboardTab.favorites)
        }
    }
}
