//
//  iTunesSwiftUIApp.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/20/26.
//

import SwiftUI

@main
struct iTunesSwiftUIApp: App {
    @State private var session: SessionService
    private let factory: AppFactory

    init() {
        let client = APIClient()
        let session = SessionService()
        let searchService = SearchService(client: client)

        self._session = State(initialValue: session)
        self.factory = AppFactory(
            sessionService: session,
            searchService: searchService
        )
    }

    var body: some Scene {
        WindowGroup {
            AppCoordinator(factory: factory)
                .environment(session)
        }
    }
}
