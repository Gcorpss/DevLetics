//
//  ContentView.swift
//  DevLetics
//
//  Created by Gcorpss on 30/06/2025.
//

import SwiftUI

struct Onboarding1: View {
    @State private var goToNextView = false
    @EnvironmentObject var profile: UserProfile
    @State var nameInput = ""
    @State var ageInput = ""
    
    var body: some View {
        
        if goToNextView {
            Onboarding2()
        } else {
            
            ZStack {
                Color(.blueApp)
                    .ignoresSafeArea()
                VStack(alignment: .center) {
                    
                    
                    Image(.logoDevl)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 200, height: 100)
                        .padding(.top,60)
                        .padding(.bottom,20)
                    
                    Text("DevLetics")
                        .font(Font.custom("Arial Rounded MT Bold", size: 40))
                        .bold()
                        .foregroundStyle(.blueLogo)
                        .padding(.bottom, 40)
                    
                    HStack {
                        VStack {
                            Text("Nom d'utilisateur")
                                .font(.title2)
                                .bold()
                                .foregroundStyle(.orangeVif)
                            
                            TextField(
                                "Saisissez votre nom d'utilisateur",
                                text: $nameInput
                            )
                            .multilineTextAlignment(.center)
                            .accentColor(.orangeVif)
                            .foregroundStyle(.orangeVif)
                            .padding()
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                            .overlay(RoundedRectangle(cornerRadius: 15)
                                .stroke(Color.orange, lineWidth: 1)
                            )
                            .frame(width: 350)
                            .padding(.bottom,40)
                            .padding(.top)
                            
                        }
                        
                    }
                    
                    VStack {
                        Text("Âge")
                            .font(.title2)
                            .bold()
                            .foregroundStyle(.orangeVif)
                        
                        TextField("Saisissez votre âge", text: $ageInput)
                            .accentColor(.orangeVif)
                            .foregroundStyle(.orangeVif)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.black)
                            .padding()
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.orange, lineWidth: 1)
                            )
                            .frame(width: 350)
                            .padding(.bottom,80)
                            .padding(.top)
                        
                    }
                    .padding(20)
                    Spacer()
                    
                    Button {
                        goToNextView = true
                    } label: {
                        CustomButton(text: "Suivant", colorBack: .blueLogo, colorText: .white)
                    }
                    
                }
                
            }
        }
    }
    
}


#Preview {
    Onboarding1()
}
