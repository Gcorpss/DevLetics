//
//  FavoriteView.swift
//  DevLetics
//
//  Created by Gcorpss on 30/06/2025.
//


import SwiftUI

struct FavoriteView: View {
    var body: some View {
        ZStack{
            Color.blueApp
                .ignoresSafeArea()
                ScrollView {
                    VStack (spacing: 20) {
                        ForEach(activites) { activite in RowFavoriteView(activite: activite)}
                        
                    }
                }
            }
        }
    }




#Preview {
    FavoriteView()
}
