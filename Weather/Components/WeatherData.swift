//
//  WeatherData.swift
//  Test
//
//  Created by LinCantao on 8/11/26.
//

import Foundation

struct WeatherData: Identifiable {
    let id = UUID()

    let title: String
    let imageName: String
    let temperature: Int
}
