//
//  SearchErrorView.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

struct SearchErrorView: View {
    let message: String

    var body: some View {
        Spacer()
        Text(message)
            .foregroundStyle(.red)
            .multilineTextAlignment(.center)
            .padding()
        Spacer()
    }
}
