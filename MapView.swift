//
//  MapView.swift
//  DevLetics
//
//  Created by Gcorpss on 30/06/2025.
//

import MapKit
import SwiftUI

struct MapView: View {
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(
                latitude: 48.8566,
                longitude: 2.3522
            ),
            span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
        )
    )
    @State private var ville = ""
    @State private var activite = ""
    @State private var villeCoord: CLLocationCoordinate2D? = nil
    @State private var results: [MKMapItem] = []
    @State private var mapSelection: MKMapItem? = nil
    @State private var showDetails = false

    var body: some View {

        ZStack {
            Map(position: $cameraPosition, selection: $mapSelection) {
                UserAnnotation()

                ForEach(results, id: \.self) { item in
                    let placemark = item.placemark
                    Marker(
                        placemark.name ?? "",
                        coordinate: placemark.coordinate
                    )
                }
            }
            .ignoresSafeArea()

            VStack {
                HStack {
                    TextField("Ville", text: $ville)
                        .accentColor(.orangeVif)
                        .foregroundStyle(.orangeVif)
                        .frame(width: 150)
                        .padding(12)
                        .background(.white)
                        .multilineTextAlignment(.center)
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                        .overlay(RoundedRectangle(cornerRadius: 15).stroke(.orangeVif, lineWidth: 2))
                        .onSubmit {
                            Task { await searchVille() }
                        }

                    //                SportIconView()

                    TextField("Activités", text: $activite)
                        .accentColor(.orangeVif)
                        .foregroundStyle(.orangeVif)
                        .frame(width: 150)
                        .padding(12)
                        .background(.white)
                        .multilineTextAlignment(.center)
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                        .overlay(RoundedRectangle(cornerRadius: 15).stroke(.orangeVif, lineWidth: 2))
                        .onSubmit {
                            Task { await searchActivite() }
                        }

                }
                .padding(.top, 30)
                Spacer()

            }

        }
        .onChange(of: mapSelection) { old, newValue in
            showDetails = newValue != nil
        }
        .sheet(isPresented: $showDetails) {
            LocationDetailsView(mapSelection: $mapSelection, show: showDetails)
                .presentationDetents([.height(230), .large])
                .presentationDragIndicator(.visible)
                .presentationCornerRadius(10)
        }
    }

    func searchVille() async {
        let geocoder = CLGeocoder()
        do {
            let placemarks = try await geocoder.geocodeAddressString(ville)
            if let coord = placemarks.first?.location?.coordinate {
                await MainActor.run {
                    self.villeCoord = coord
                    self.cameraPosition = .region(
                        MKCoordinateRegion(
                            center: coord,
                            latitudinalMeters: 10000,
                            longitudinalMeters: 10000
                        )
                    )
                }
            }
        } catch {
            print("Ville non trouvée : \(error.localizedDescription)")
        }
    }

    func searchActivite() async {
        guard let coord = villeCoord else { return }
        let region = MKCoordinateRegion(
            center: coord,
            latitudinalMeters: 10000,
            longitudinalMeters: 10000
        )

        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = activite
        request.region = region

        do {
            let response = try await MKLocalSearch(request: request).start()
            await MainActor.run {
                self.results = response.mapItems
            }
        } catch {
            print("Erreur recherche activité : \(error.localizedDescription)")
        }
    }
}

#Preview {
    MapView()
}
