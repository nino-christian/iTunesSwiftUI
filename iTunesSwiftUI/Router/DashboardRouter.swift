//
//  DashboardRouter.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation


// MARK: - Tab

enum DashboardTab: Hashable {
    case search
    case favorites
}

@Observable
final class DashboardRouter {

    // MARK: - Properties

    var selectedTab: DashboardTab = .search
}
