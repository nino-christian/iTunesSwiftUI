//
//  LoginViewModelProtocol.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

@MainActor
protocol LoginViewModelProtocol: Observable {
    var email:      String { get set }
    var password:   String { get set }
    var loginState: LoginViewModel.LoginViewState { get }

    func login() async
}
