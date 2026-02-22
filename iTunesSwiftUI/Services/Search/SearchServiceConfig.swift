//
//  SearchServiceConfig.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

struct SearchServiceConfig {
    let baseURL: URL
    let limit: Int

    static let `default` = SearchServiceConfig(
        baseURL: URL(string: "https://itunes.apple.com/search")!,
        limit: 50
    )
}
