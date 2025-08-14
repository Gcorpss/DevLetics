//
//  RowFavoriteView.swift
//  DevLetics
//
//  Created by Gcorpss on 30/06/2025.
//
import SwiftUI
import CoreLocation


struct RowFavoriteView: View {
    var activite : Activity
    var body: some View {
        
        ZStack (alignment:.center){
            
            RoundedRectangle(cornerRadius: 6)
                .fill(Color.white)
                .stroke(.orangeApp, lineWidth: 1)
                .frame(width:350,height:100)
                .padding(1)
            
            HStack (alignment:.center ) {
                VStack (alignment:.leading){
                    Text(activite.name)
                        .foregroundStyle(.blueLogo)
                        .padding(.leading,40)
                        .font(.system(size: 18,weight:.bold))
                    
                    
                    HStack {
                        Image(systemName:"mappin")
                            .font(.subheadline)
                            .foregroundColor(.orangeVif)
                            .padding(.leading,36)
                        
                        Text(activite.location)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    Text(activite.sport)
                        .font(.subheadline)
                        .padding(.leading,40)
                        .foregroundColor(.gray)
                    
                    Text("à \(activite.distance) km")
                        .font(.subheadline)
                        .padding(.leading,40)
                        .foregroundColor(.gray)
                    
                    /*
                     
                     CLGeocoder() convertit l’adresse en coordonnées GPS.
                     
                     CLLocation.distance(from:) calcule la distance en mètres entre deux localisations.
                     var distance = activite.location(from:user.location)
                     
                     var distance = CLLocationDistance(from: <#T##any Decoder#>)
                     https://cocoacasts.com/how-to-calculate-the-distance-between-two-locations-in-swift
                     */
                    
                    
                }
                Spacer()
                Image(systemName:activite.icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width:50,height:60)
                    .padding(.trailing,60)
                    .foregroundStyle(.orangeVif)

            }
        }
    }
}


#Preview {
    RowFavoriteView(activite: Activity(icon: "figure.climbing", name: "Escalagou", sport:"Escalade" , location: "Nébian", distance: 20))
}
