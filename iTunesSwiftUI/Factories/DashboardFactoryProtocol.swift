//
//  DashboardFactoryProtocol.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

@MainActor
protocol DashboardFactoryProtocol: AnyObject {
    associatedtype SearchCoordType: View
    associatedtype FavoritesCoordType: View
    
    func makeSearchCoordinator() -> SearchCoordType
    func makeFavoritesCoordinator() -> FavoritesCoordType
}
