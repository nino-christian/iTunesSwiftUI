//
//  APIResponse.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/20/26.
//

import Foundation

struct APIResponse<T: Decodable>: Decodable {
    let resultCount: Int
    let results:     [T]
}
