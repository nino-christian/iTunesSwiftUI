//
//  AuthFactoryProtocol.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

@MainActor
protocol AuthFactoryProtocol: AnyObject {
    associatedtype LoginViewType: View
    func makeLoginView() -> LoginViewType
}
