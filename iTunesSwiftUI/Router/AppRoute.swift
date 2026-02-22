//
//  AppRoute.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

protocol AppRoute: Hashable, Identifiable {}

extension AppRoute {
    var id: Self { self }
}
