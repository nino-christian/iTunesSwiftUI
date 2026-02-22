//
//  Endpoint.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/20/26.
//

import Foundation

struct Endpoint {
    enum Method: String {
        case get  = "GET"
        case post = "POST"
    }

    let url:        URL
    let method:     Method
    let parameters: [String: String]

    init(url: URL, method: Method = .get, parameters: [String: String] = [:]) {
        self.url        = url
        self.method     = method
        self.parameters = parameters
    }
}
