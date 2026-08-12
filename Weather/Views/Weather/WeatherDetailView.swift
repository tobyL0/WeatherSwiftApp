//
//  WeatherDetailView.swift
//  Test
//
//  Created by LinCantao on 8/11/26.
//
import SwiftUI

struct WeatherDetailView: View {
    let data: WeatherData

    var body: some View {
        ZStack {
            WeatherBackground()

            VStack(spacing: 30) {
                Text(data.title)
                    .font(.largeTitle)
                    .fontWeight(.medium)

                Image(systemName: data.imageName)
                    .renderingMode(.original)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150, height: 150)

                Text("\(data.temperature)°")
                    .font(.system(size: 70, weight: .thin))
            }
            .foregroundStyle(.white)
        }
        .navigationTitle("天气详情")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        WeatherDetailView(
            data: WeatherData(
                title: "周四",
                imageName: "cloud.rain.fill",
                temperature: 18
            )
        )
    }
}
