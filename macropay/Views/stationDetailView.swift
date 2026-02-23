//
//  stationDetailView.swift
//  macropay
//
//  Created by Jaqueline Sanchez lopez on 28/07/25.
//

import MapKit
import SwiftUI

struct stationDetailView: View {
    let station: station
    
    @State private var position: MapCameraPosition
    
    init(station: station) {
        self.station = station
        _position = State(initialValue: .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: station.latitude, longitude: station.longitude),
                span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
            )
        ))
    }
    
    var body: some View {
        VStack(spacing: 16) {
            Map(position: $position) {
                Marker(station.name, systemImage: "bicycle", coordinate: CLLocationCoordinate2D(latitude: station.latitude, longitude: station.longitude))
                    .tint(.blue)
            }
            .frame(height: 500)
            .cornerRadius(12)
            .padding()
            
            VStack(alignment: .leading, spacing: 8) {
                Text(station.name)
                    .font(.title2)
                    .bold()
                
                Text("Bicicletas libres: \(station.freeBikes)")
                    .font(.headline)
                
                Text("Lugares vacíos: \(station.emptySlots ?? 0)")
                    .font(.headline)
                
                let total = station.freeBikes + (station.emptySlots ?? 0)
                Text("Total de lugares: \(total)")
                    .font(.subheadline)
            }
            .padding()
            
            Spacer()
        }
        .navigationTitle("Detalle")
    }
}
