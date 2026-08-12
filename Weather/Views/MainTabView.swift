//
//  MainTabView.swift
//  Weather
//
//  Created by LinCantao on 8/12/26.
//


import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            ContentView()
                .tabItem {
                    Label("天气", systemImage: "cloud.sun.fill")
                }

            FavoritesView()
                .tabItem {
                    Label("收藏", systemImage: "star.fill")
                }

            SettingsView()
                .tabItem {
                    Label("设置", systemImage: "gearshape.fill")
                }
        }
    }
}