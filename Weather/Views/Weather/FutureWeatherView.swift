//
//  Untitled.swift
//  Test
//
//  Created by LinCantao on 8/11/26.
//

import SwiftUI

struct FutureWeatherView: View {
    let data: WeatherData

    var body: some View {
        VStack(spacing: 8) {
            Text(data.title)
                .font(.system(size: 15))
                .foregroundStyle(.secondary)

            Image(systemName: data.imageName)
                .renderingMode(.original)
                .resizable()
                .scaledToFit()
                .frame(width: 32, height: 32)

            Text("\(data.temperature)°")
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(.primary)
            
        }
    }
}

#Preview {
    FutureWeatherView(
        data: WeatherData(
            title: "周一",
            imageName: "cloud.sun.fill",
            temperature: 20
        )
    )
}
