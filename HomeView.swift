//
//  HomeView.swift
//  DevLetics
//
//  Created by Gcorpss on 30/06/2025.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        TabView {
            MapView()
                .tabItem {
                    Label ("Accueil", systemImage: "map")
                
                }
                .toolbarBackground(.blueLogo.opacity(0.1), for: .tabBar)
                .toolbarBackground(.visible, for: .tabBar)
            
            ProfileView()
                .tabItem {
                    Label("Profil", systemImage: "person")
                }
                .toolbarBackground(.blueLogo.opacity(0.1), for: .tabBar)
                .toolbarBackground(.visible, for: .tabBar)
            
            
            FavoriteView()
                .tabItem {
                    Label("Favoris", systemImage: "heart")
                }
                .toolbarBackground(.blueLogo.opacity(0.1), for: .tabBar)
                .toolbarBackground(.visible, for: .tabBar)
        }
        .tint(.orangeVif)
        .tabViewStyle(.automatic)

    }

}

#Preview {
    HomeView()
}
