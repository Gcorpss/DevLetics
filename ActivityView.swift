//
//  Test.swift
//  DevLetics
//
//  Created by Gcorpss on 30/06/2025.
//

import MapKit
import SwiftUI

struct ActivityView: View {
    @Environment(\.dismiss) var dismiss
    @State private var showShares = false
    @State var isSelected = false
    @State private var region: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(
                latitude: 48.8566,
                longitude: 2.3522,
            ),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )
    )
    
    var body: some View {
        ScrollView {
            ZStack {
                Color(.blueApp)
                VStack {
                    HStack {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "arrow.backward.circle")
                                .font(.largeTitle)
                                .foregroundStyle(.grayApp)
                        }
                        .padding(.leading, 25)
                        .padding(.top, 60)
                        Spacer()
                    }
                    HStack(alignment: .center, spacing: 20) {
                        
                        Text("Tennis\rde\rl'Atlantique")
                            .font(
                                Font.custom("Arial Rounded MT Bold", size: 20)
                            )
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.blueLogo)
                        
                            .frame(height: 100)
                        
                        Image("TennisAtlantique")
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(15)
                            .frame(width: 140, height: 100)
                            .shadow(radius: 5)
                        
                        VStack {
                            Button {
                                isSelected.toggle()
                            } label: {
                                Image(
                                    systemName: isSelected
                                    ? "heart.fill" : "heart"
                                )
                                .font(.system(size: 35))
                                .foregroundStyle(.orangeVif)
                                
                            }
                            .padding(.bottom, 3)
                            Button {
                                showShares.toggle()
                            } label: {
                                Image(systemName: "square.and.arrow.up.circle")
                                    .font(.system(size: 40))
                                    .foregroundStyle(.orangeVif)
                            }
                            .sheet(isPresented: $showShares) {
                                PartageDetailsView()
                                    .presentationDetents([.height(150), .large])
                                    .presentationDragIndicator(.visible)
                                    .presentationCornerRadius(10)
                                
                            }
                            
                        }
                    }
                    .frame(width: 350)
                    
                    VStack(alignment: .leading, spacing: 5) {
                        HStack(alignment: .center) {
                            Image(systemName: "mappin")
                                .foregroundStyle(.orangeVif)
                                .font(.system(size: 35))
                            
                            Text("Adresse :")
                                .foregroundStyle(.orangeVif)
                                .bold()
                        }
                        
                        Text(
                            "Tennis de l'Atlantique \r25 allee du Capitaine Dronne, \r75015 Paris 15e"
                        )
                        .padding(.leading, 55.0)
                        .foregroundStyle(.grayApp)
                        .padding(.bottom, 8)
                        
                        HStack {
                            Image(systemName: "phone.connection")
                                .foregroundStyle(.orangeVif)
                                .font(.system(size: 35))
                            
                            Text("Téléphone :")
                                .bold()
                                .foregroundStyle(.orangeVif)
                        }
                        Text("01 43 35 06 24")
                            .padding(.leading, 55.0)
                            .foregroundStyle(.grayApp)
                            .padding(.bottom, 8)
                        
                        Spacer()
                        
                        HStack {
                            Image(systemName: "clock")
                            
                                .foregroundStyle(.orangeVif)
                                .font(.system(size: 35))
                            Text("Horaires d'ouverture :")
                                .bold()
                                .foregroundStyle(.orangeVif)
                        }
                        .padding(.bottom, 8)
                        HStack {
                            Text("Lundi")
                                .padding(.leading, 55.0)
                                .foregroundStyle(.grayApp)
                            Spacer()
                            Text("8h30 - 22h00")
                                .padding(.trailing)
                                .foregroundStyle(.grayApp)
                        }
                        HStack {
                            Text("Mardi")
                                .padding(.leading, 55.0)
                                .foregroundStyle(.grayApp)
                            Spacer()
                            Text("8h30 - 22h00")
                                .padding(.trailing)
                                .foregroundStyle(.grayApp)
                        }
                        HStack {
                            Text("Mercredi")
                                .padding(.leading, 55.0)
                                .foregroundStyle(.grayApp)
                            Spacer()
                            Text("8h30 - 22h00")
                                .padding(.trailing)
                                .foregroundStyle(.grayApp)
                        }
                        HStack {
                            Text("Jeudi")
                                .padding(.leading, 55.0)
                                .foregroundStyle(.grayApp)
                            Spacer()
                            Text("8h30 - 22h00")
                                .padding(.trailing)
                                .foregroundStyle(.grayApp)
                            
                        }
                        HStack {
                            Text("Vendredi")
                                .padding(.leading, 55.0)
                                .foregroundStyle(.grayApp)
                            Spacer()
                            Text("8h30 - 22h00")
                                .padding(.trailing)
                                .foregroundStyle(.grayApp)
                            
                        }
                        HStack {
                            Text("Samedi")
                                .padding(.leading, 55.0)
                                .foregroundStyle(.grayApp)
                            Spacer()
                            Text("8h30 - 17h00")
                                .padding(.trailing)
                                .foregroundStyle(.grayApp)
                            
                        }
                        HStack {
                            Text("Dimanche")
                                .padding(.leading, 55.0)
                                .foregroundStyle(.grayApp)
                            Spacer()
                            Text("8h30 - 17h00")
                                .padding(.trailing)
                                .foregroundStyle(.grayApp)
                            
                        }
                        
                    }
                    .frame(width: 350)
                    .padding()
                    
                    Map(position: $region)
                        .frame(width: 350, height: 200)
                        .cornerRadius(15)
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Color.orangeVif, lineWidth: 1).frame(
                                    width: 350
                                )
                        )
                    
                    ZStack {
                        
                        Link(
                            destination: URL(
                                string:
                                    "https://www.paris.fr/lieux/tennis-de-l-atlantique-3372")!
                        ) {
                            CustomButton(
                                text: "Réserver",
                                colorBack: .blueLogo,
                                colorText: .white
                            )
                            .padding(.top, 30)
                            
                        }
                        
                    }
                    
                }
                
            }
        }
        .ignoresSafeArea()
    }
}

#Preview {
    ActivityView()
}

//        NavigationLink {
//            PartageDetailsView()
//        } label: {
//            Image(systemName: "square.and.arrow.up.circle")
//                .font(.system(size: 40))
//                .foregroundStyle(.black)
//
//        }
//        .sheet(isPresented: $showShares) {
//            PartageDetailsView()
//                .presentationDetents([.height(150), .large])
//                .presentationDragIndicator(.visible)
//                .presentationCornerRadius(10)
//
//            }
