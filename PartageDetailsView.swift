//
//  PartageDetailsView.swift
//  DevLetics
//
//  Created by Gcorpss on 01/07/2025.
//

import SwiftUI

struct PartageDetailsView: View {
    var body: some View {
        NavigationStack{
     
            HStack (spacing: 30){
                ShareLink(item:
                        URL(string:"htpps://www.facebook.com")!){
                    label : do {
                        Image("facebook")
                            .resizable()
                            .frame(width: 50, height: 50)
                            .foregroundStyle(.gray, Color(.systemGray6))
                    }
                }
                ShareLink(item:
                            URL(string:"https://www.instagram.com")!){
                    label : do {
                        Image("instagram")
                            .resizable()
                            .frame(width: 50, height: 50)
                            .foregroundStyle(.gray, Color(.systemGray6))
                    }
                }
                ShareLink(item:
                            URL(string:"https://messenger.com")!){
                    label : do {
                        Image("messenger")
                            .resizable()
                            .frame(width: 50, height: 50)
                            .foregroundStyle(.gray, Color(.systemGray6))
                    }
                }
                ShareLink(item: URL(string:"https://www.whatsapp.com")!){
                    label : do {
                        Image("whatsapp")
                            .resizable()
                            .frame(width: 50, height: 50)
                            .foregroundStyle(.gray, Color(.systemGray6))
                    }
                }
            }
            .frame(width: 392, height: 219)
        }
    }
}
    

    #Preview {
        PartageDetailsView()
    }

