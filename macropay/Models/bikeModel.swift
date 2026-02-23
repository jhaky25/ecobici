//
//  bikeModel.swift
//  macropay
//
//  Created by Jaqueline Sanchez lopez on 28/07/25.
//

import Foundation

struct bikeResponse: Codable {
    let network: bikeModel
}

struct bikeModel: Codable {
    let name: String
    let location: location
    let stations: [station]
}

struct location: Codable {
    let latitude: Double
    let longitude: Double
    let city: String
    let country: String
}

struct station: Codable, Identifiable {
    let id: String
    let name: String
    let latitude: Double
    let longitude: Double
    let freeBikes: Int
    let emptySlots: Int?
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case latitude
        case longitude
        case freeBikes = "free_bikes"
        case emptySlots = "empty_slots"
    }
}
