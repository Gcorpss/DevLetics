//
//  Onboarding2.swift
//  DevLetics
//
//  Created by Gcorpss on 30/06/2025.
//

import SwiftUI

struct Onboarding2: View {
    @State var selectedLevel = 0
    @State var goToNextView = false
    @State var goToPreviousView = false
    @State var activity = ""
    @State var age = ""
    @State var imageName: String = "logoDevl"
    init(){
        UISegmentedControl.appearance().selectedSegmentTintColor = .white
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor.orangeVif], for: .selected)
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor.white], for: .normal)
        UISegmentedControl.appearance().backgroundColor = .blueApp1    }
    
    var body: some View {
        if goToNextView {
            Onboarding3()
        } else if goToPreviousView {
            Onboarding1()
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
                    
                    Text("Quels sports préférez-vous ? ")
                        .font(.title2)
                        .foregroundColor(.orangeVif)
                        .multilineTextAlignment(.center)
                        .bold()
                    
                    TextField("Saisissez vos sports préférés", text: $activity)
                        .accentColor(.orangeVif)
                        .foregroundStyle(.orangeVif)
                        .padding()
                        .background()
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                        .overlay(RoundedRectangle(cornerRadius: 15)
                            .stroke(Color.orangeVif, lineWidth: 1)
                        )
                        .frame(width:350)
                        .multilineTextAlignment(.center)
                        .padding(.bottom,80)
                        .padding(.top)
                    
                    Text("Quel niveau avez-vous ?")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.orangeVif)
                    
                    Picker("Niveau", selection: $selectedLevel) {
                        Text("Débutant").tag(0)
                        Text("Intermédiaire").tag(1)
                        Text("Confirmé").tag(2)
                    }
                    .padding(.top)
                    .pickerStyle(SegmentedPickerStyle())
                    .frame(width:350)
                    
                    Spacer()
                    
                    HStack (spacing: 30) {
                        Button {
                            goToPreviousView = true
                        }
                        
                        
                        label: {
                            CustomButton(text: "Précédent", colorBack: .blueApp, colorText: .blueLogo)
                            
                        }
                        
                        
                        Button {
                            goToNextView = true
                        }
                        label: {
                            CustomButton(text: "Suivant", colorBack: .blueLogo, colorText: .white)
                            
                        }
                        
                        
                    }
                    
                }
            }
        }
    }
}

    
#Preview {
    Onboarding2()
}
