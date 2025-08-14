//
//  CollectionActivity.swift
//  DevLetics
//
//  Created by Gcorpss on 30/06/2025.
//

import Foundation
import Swift
import CoreLocation



struct Activity : Identifiable {
    var id = UUID()
    var icon: String
    var name: String
    var sport: String
    var location: String
    var distance: Int
}




var activites=[
    
    Activity(icon: "figure.run", name: "Trail du Salagou", sport: "Course à pied", location: "Liausson", distance: 20 ),
    Activity(icon: "figure.walk", name: "Randonnée du Pic Baudille", sport: "Randonnée", location: "Saint-Jean-de-Fos", distance: 40 ),
    Activity(icon: "bicycle", name: "Gravel Tour Lodévois", sport: "Vélo", location: "Lodève", distance: 50 ),
    Activity(icon: "figure.cooldown", name: "Yoga au bord du lac", sport: "Yoga", location: "Octon", distance: 60),
    Activity(icon: "figure.surfing", name: "Wake Park du Salagou", sport: "Wakeboard", location: "Clermont-l'Hérault", distance: 80),
    Activity(icon: "figure.skiing.crosscountry", name: "Ski de fond", sport: "Ski nordique", location: "Mont Aigoual", distance: 90),
    Activity(icon: "tennis.racket", name: "Tennis Club", sport: "Tennis", location: "Gignac", distance: 80),
    Activity(icon: "figure.pool.swim", name: "Natation en bassin", sport: "Natation", location: "Canet", distance: 50),
    Activity(icon: "figure.martial.arts", name: "Dojo Zen", sport: "Aïkido", location: "Saint-André-de-Sangonis", distance: 50),
    Activity(icon: "figure.outdoor.cycle", name: "VTT Mont Liausson", sport: "VTT", location: "Liausson", distance: 25),
    Activity(icon: "figure.rolling", name: "Rando Roller", sport: "Roller", location: "Clermont-l'Hérault", distance: 80),
    Activity(icon: "figure.rower", name: "Aviron sur le lac", sport: "Aviron", location: "Celles", distance: 50),
    Activity(icon: "soccerball", name: "Match du dimanche", sport: "Football", location: "Lodève", distance: 50),
    Activity(icon: "basketball", name: "Panier & Détente", sport: "Basketball", location: "Gignac", distance: 50),
    Activity(icon: "figure.fencing", name: "Escrime et précision", sport: "Escrime", location: "Pézenas", distance: 50)
    
]
