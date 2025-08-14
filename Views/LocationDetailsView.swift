//
//  LocationDetailsView.swift
//  DevLetics
//
//  Created by Gcorpss on 30/06/2025.
//

import MapKit
import SwiftUI

struct LocationDetailsView: View {
    @State var showActivity = false
    @Binding var mapSelection: MKMapItem?
    @State var show: Bool
    var body: some View {
            VStack(alignment: .center, spacing: 20) {
                HStack {
                    VStack(alignment: .leading) {
                        Text(mapSelection?.placemark.name ?? "")
                            .font(.title2)
                            .fontWeight(.semibold)

                        Text(mapSelection?.placemark.title ?? "")
                            .font(.footnote)
                            .foregroundStyle(.gray)
                            .lineLimit(2)
                            .padding(.trailing)
                    }
                    Spacer()
                    Button {
                        show.toggle()
                        mapSelection = nil
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .resizable()
                            .frame(width: 24, height: 24)
                            .foregroundStyle(.gray, Color(.systemGray6))
                    }

                }
                .padding(.vertical, 30)

                HStack(spacing: 40) {
                    Button {
                        if let mapSelection {
                            mapSelection.openInMaps()
                        }

                    } label: {
                        VStack {
                            Image(
                                systemName:
                                    "arrow.trianglehead.turn.up.right.circle.fill"
                            )
                            .font(.system(size: 35))
                            .foregroundStyle(Color.blueLogo)

                            CustomButton(
                                text: "Itinéraire",
                                colorBack: .blueLogo,
                                colorText: .white
                            )
                        }

                    }

                    VStack {
                        Image(systemName: "info.circle.fill")
                            .font(.system(size: 35))
                            .foregroundStyle(Color.blueLogo)

                        Button {
                            showActivity = true
                        } label: {
                            CustomButton(
                                text: "Plus d'infos",
                                colorBack: .blueLogo,
                                colorText: .white
                            )
                        }
                        .fullScreenCover(isPresented: $showActivity) {
                            ActivityView()
                        }
                    }

                }
            }
            .padding()


        
    }

}

#Preview {
    LocationDetailsView(mapSelection: .constant(nil), show: false)
}
