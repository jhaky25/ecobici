//
//  homeView.swift
//  macropay
//
//  Created by Jaqueline Sanchez lopez on 28/07/25.
//

import SwiftUI

struct homeView: View {
    @ObservedObject var authViewModel: authViewModel
    @StateObject var bikViewModel = bikeViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                
                if bikViewModel.isLoading {
                    ProgressView("Cargando estaciones...")
                } else if !bikViewModel.errorMessage.isEmpty {
                    Text(bikViewModel.errorMessage)
                        .foregroundColor(.red)
                        .padding()
                } else {
                    List(bikViewModel.stations.prefix(50)) { station in
                        NavigationLink(destination: stationDetailView(station: station)) {
                            VStack(alignment: .leading) {
                                Text(station.name)
                                    .font(.headline)
                                Text("Bicicletas disponibles: \(station.freeBikes)")
                                    .font(.subheadline)
                            }
                            
                        }
                    }
                }
            }
            .navigationTitle("Ecobici \(bikViewModel.cityName)")
            .onAppear {
                bikViewModel.fetchStations()
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        authViewModel.signOut()
                    }) {
                        Image("logout")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 50, height: 50)
                    }
                }
            }
        }
    }
}
