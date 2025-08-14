//
//  Onboarding3.swift
//  DevLetics
//
//  Created by Gcorpss on 30/06/2025.
//

import SwiftUI

struct Onboarding3: View {
    @State var goToNextView = false
    @State var distanceValue = 10.0
    @State var goToPreviousView = false
    @State var location = ""
    init() {
        UISlider.appearance().thumbTintColor = .orangeVif
    }
    var body: some View {

        if goToNextView {
            HomeView()
        } else if goToPreviousView {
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
                        .padding(.top, 60)
                        .padding(.bottom, 20)

                    Text("DevLetics")
                        .font(Font.custom("Arial Rounded MT Bold", size: 40))
                        .bold()
                        .foregroundStyle(.blueLogo)
                        .padding(.bottom, 40)

                    Text("Où cherchez vous ?")
                        .font(.title2)
                        .foregroundStyle(.orangeVif)
                        .bold()

                    TextField("Saisissez une ville", text: $location)
                        .accentColor(.orangeVif)
                        .foregroundStyle(.orangeVif)
                        .multilineTextAlignment(.center)
                        .padding()
                        .background()
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Color.orangeVif, lineWidth: 1)
                        )
                        .frame(width: 350)
                        .padding(.bottom, 5)
                        .padding(.horizontal)
                        .padding(.top)
                    Spacer()

                    HStack {
                        Text("Dans un rayon de :  ")
                            .foregroundStyle(.orangeVif)

                        Text("\(String(format: "%.0f", distanceValue)) km")
                            .foregroundStyle(.orangeVif)
                            .bold()
                    }

                    VStack {

                        Slider(value: $distanceValue, in: 0...40, step: 1.0)
                            .frame(width: 325)
                            .tint(.orangeVif)
                            .padding(.top)

                        HStack {
                            Text("0 km")
                                .foregroundStyle(.orangeVif)

                            Spacer()
                            Text("40 km")
                                .foregroundStyle(.orangeVif)
                        }
                        .frame(width: 350)
                    }
                    .padding()

                    Spacer()

                    HStack(spacing: 30) {
                        Button {
                            goToPreviousView = true
                        } label: {
                            CustomButton(
                                text: "Précédent",
                                colorBack: .blueApp,
                                colorText: .blueLogo
                            )
                        }
                        Button {
                            goToNextView = true
                        } label: {
                            CustomButton(
                                text: "Terminer",
                                colorBack: .blueLogo,
                                colorText: .white
                            )

                        }
                    }

                }
            }
        }
    }
}
#Preview {
    Onboarding3()
}
