//
//  SearchFactoryProtocol.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

@MainActor
protocol SearchFactoryProtocol: AnyObject {
    associatedtype SearchViewType: View
    associatedtype SearchRouteViewType: View
    associatedtype SearchModalViewType: View

    func makeSearchView() -> SearchViewType

    @ViewBuilder
    func makeView(for route: SearchRoute) -> SearchRouteViewType

    @ViewBuilder
    func makeModalView(for modal: SearchModal) -> SearchModalViewType
}
