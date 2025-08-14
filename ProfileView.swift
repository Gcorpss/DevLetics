//
//  ProfileView.swift
//  Devletics
//
//  Created by Gcorpss on 25/06/2025.
//

import SwiftUI

struct ProfileView: View {
    @State var username = ""
    @State var age = ""
    @State var localisation = ""
    @State var niveau = ""
    @State var preferences = ""

    var body: some View {
        ZStack {
            Color(.blueApp)
                .ignoresSafeArea()
            VStack(alignment: .center) {
                Image("nadal")
                    .resizable()
                    .scaledToFill()
                    .clipShape(Circle())
                    .frame(width: 100, height: 100)

                Text("\(username)")
                
                Text("Nom d'utilisateur")
                    .foregroundStyle(.orangeVif)
                    .padding(.bottom, -10)
                TextField("Rafael", text: $username)
                    .accentColor(.orangeVif)
                    .foregroundStyle(.orangeVif)
                    .multilineTextAlignment(.center)
                    .padding(10)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .overlay(
                        RoundedRectangle(cornerRadius: 15).stroke(
                            .orangeVif,
                            lineWidth: 1
                        )
                    )
                    .padding()
                Text("Âge")
                    .foregroundStyle(.orangeVif)
                    .padding(.bottom, -10)
                TextField("38", text: $age)
                    .accentColor(.orangeVif)
                    .foregroundStyle(.orangeVif)
                    .multilineTextAlignment(.center)
                    .padding(10)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(.orangeVif, lineWidth: 1)
                    )
                    .padding()
                Text("Lieu")
                    .foregroundStyle(.orangeVif)
                    .padding(.bottom, -10)
                TextField("Paris", text: $localisation)
                    .accentColor(.orangeVif)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.orangeVif)
                    .padding(10)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .overlay(
                        RoundedRectangle(cornerRadius: 15).stroke(
                            .orangeVif,
                            lineWidth: 1
                        )
                    )
                    .padding()
                Text("Niveau de sport")
                    .foregroundStyle(.orangeVif)
                    .padding(.bottom, -10)
                TextField("Intermédiaire", text: $niveau)
                    .accentColor(.orangeVif)
                    .foregroundStyle(.orangeVif)
                    .multilineTextAlignment(.center)
                    .padding(10)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .overlay(
                        RoundedRectangle(cornerRadius: 15).stroke(
                            .orangeVif,
                            lineWidth: 1
                        )
                    )
                    .padding()
                Text("Sport favoris")
                    .foregroundStyle(.orangeVif)
                    .padding(.bottom, -10)
                TextField("Tennis, vainqueur de Grand Chelem.", text: $preferences)
                    .accentColor(.orangeVif)
                    .foregroundStyle(.orangeVif)
                    .multilineTextAlignment(.center)
                    .frame(height: 50)
                    .padding()
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .overlay(
                        RoundedRectangle(cornerRadius: 15).stroke(
                            .orangeVif,
                            lineWidth: 1
                        )
                    )
                    .padding()

                Button {

                } label: {

                    CustomButton(
                        text: "Modifier",
                        colorBack: .blueLogo,
                        colorText: .white
                    )

                }

                Spacer()

            }
        }
    }
}

#Preview {
    ProfileView()
}


//Text("Dans un rayon de :  ")
//.foregroundStyle(.orangeVif)
