//
//  test.swift
//  DevLetics
//
//  Created by Gcorpss on 02/07/2025.
//

//import SwiftUI
//
//
//struct test: View {
//    
//    @State var isSelected = false
//    @State private var region: MapCameraPosition = .region(
//        MKCoordinateRegion(
//            center: CLLocationCoordinate2D(
//                latitude: 43.48333,
//                longitude: -1.48333
//            ),
//            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
//        )
//    )
//    @State private var showShares = false
//    var body: some View {
//        
//        ZStack {
//            Color(.blueApp)
//                .ignoresSafeArea()
//            VStack(spacing: 20) {
//                
//                HStack {
//                    VStack(alignment: .leading) {
//                        Text("Tennis de l'Atlantique")
//                            .font(.title)
//                            .fontWeight(.bold)
//                            .multilineTextAlignment(.leading)
//                        Text("25 allee du Capitaine Dronne, Paris 15e")
//                            .font(.body)
//                        
//                    }
//                    Spacer()
//                    Image(systemName: "figure.tennis")
//                        .font(.system(size: 50))
//                        .foregroundColor(.orangeVif)
//                }
//                .padding(.horizontal, 20)
//                .frame(width: 321, height: 100)
//                .background(.white)
//                .clipShape(RoundedRectangle(cornerRadius: 10))
//                .overlay(
//                    RoundedRectangle(cornerRadius: 10).stroke(
//                        .orangeApp,
//                        lineWidth: 1
//                    )
//                )
//                
//                VStack(alignment: .leading, spacing: 10) {
//                    HStack {
//                        Text("Information")
//                            .font(.title)
//                            .bold()
//                        Spacer()
//                    }
//                    
//                    HStack {
//                        Text("Tous les jours:")
//                        Text("8:30-22:00")
//                    }
//                    HStack {
//                        Text("Téléphone:")
//                        Text("06 33 26 42 90")
//                        
//                    }
//                    HStack {
//                        Text("Site web:")
//                        Text("www.paris.fr/lieux/tennis-de-l-atlantique-3372")
//                    }
//                    
//                }
//                .padding(.leading, 20)
//                .frame(width: 321, height: 180)
//                .background(.white)
//                .clipShape(RoundedRectangle(cornerRadius: 10))
//                .overlay(
//                    RoundedRectangle(cornerRadius: 10).stroke(
//                        .orangeApp,
//                        lineWidth: 1
//                    )
//                )
//                Map(position: $region) {}
//                    .frame(width: 321, height: 240)
//                    .cornerRadius(10)
//                    .overlay(
//                        RoundedRectangle(cornerRadius: 10)
//                            .stroke(Color.orange, lineWidth: 1)
//                    )
//                
//                HStack(spacing: 30) {
//                    Button {
//                        isSelected.toggle()
//                    } label: {
//                        Image(
//                            systemName: isSelected ? "heart.fill" : "heart"
//                        )
//                        .font(.system(size: 40))
//                        .foregroundStyle(.black)
//                    }
//                    
//                    
//                    NavigationLink {
//                        PartageDetailsView()
//                    } label: {
//                        Image(systemName: "square.and.arrow.up.circle")
//                            .font(.system(size: 40))
//                            .foregroundStyle(.black)
//                        
//                    }
//                    //                        .onChange(of: ActivityView) { old, newValue in
//                    //                        showShares = newValue != nil
//                }
//                .sheet(isPresented: $showShares) {
//                    PartageDetailsView()
//                        .presentationDetents([.height(150), .large])
//                        .presentationDragIndicator(.visible)
//                        .presentationCornerRadius(10)
//                }
//            }
//            ZStack {
//                RoundedRectangle(cornerRadius: 10)
//                    .stroke(Color.orange, lineWidth: 1)
//                    .foregroundColor(.black)
//                    .background(.white)
//                    .cornerRadius(10)
//                    .frame(width: 99, height: 40)
//                
//                Link(
//                    "Réserver",
//                    destination: URL(
//                        string: "https://www.saintpierredirube.fr"
//                    )!
//                )
//                .foregroundStyle(.black.opacity(0.8))
//            }
//            
//        }
//        .padding()
//        
//    }
//}
//// }
//
//#Preview {
//    test()
//}
