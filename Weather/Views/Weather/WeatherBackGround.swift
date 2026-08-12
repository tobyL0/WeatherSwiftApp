//
//  WeatherBackGround.swift
//  Test
//
//  Created by LinCantao on 8/11/26.
//

import SwiftUI

struct WeatherBackground: View {
    var body: some View {
        LinearGradient(
            colors: [
                .blue,
                .cyan.opacity(0.8),
                .indigo
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}

#Preview {
    WeatherBackground()
}
