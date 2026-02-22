//
//  SessionServiceProtocol.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

protocol SessionServiceProtocol: AnyObject {
    var isAuthenticated: Bool { get }
    func login()
    func logout()
}
