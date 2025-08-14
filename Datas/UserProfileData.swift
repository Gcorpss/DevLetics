//
//  UserProfil.swift
//  DevLetics
//
//  Created by Gcorpss on 30/06/2025.
//

import Foundation

class UserProfile: ObservableObject {
    @Published var name: String = ""
    @Published var age: String = ""
    @Published var sport: String = ""
}
