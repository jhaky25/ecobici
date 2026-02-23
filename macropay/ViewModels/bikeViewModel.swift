//
//  bikeViewModel.swift
//  macropay
//
//  Created by Jaqueline Sanchez lopez on 28/07/25.
//

import Foundation

class bikeViewModel: ObservableObject {
    @Published var stations: [station] = []
    @Published var cityName = ""
    @Published var errorMessage = ""
    @Published var isLoading = false
    
    func fetchStations() {
        guard let url = URL(string: "https://api.citybik.es/v2/networks/ecobici") else {
            self.errorMessage = "URL inválida"
            return
        }
        
        isLoading = true
        
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            DispatchQueue.main.async {
                self?.isLoading = false
            }
            
            if let error = error {
                DispatchQueue.main.async {
                    self?.errorMessage = "Error: \(error.localizedDescription)"
                }
                return
            }
            
            guard let data = data else {
                DispatchQueue.main.async {
                    self?.errorMessage = "Sin datos"
                }
                return
            }
            
            do {
                let decoded = try JSONDecoder().decode(bikeResponse.self, from: data)
                DispatchQueue.main.async {
                    self?.stations = decoded.network.stations
                    self?.cityName = decoded.network.location.city
                }
            } catch {
                DispatchQueue.main.async {
                    self?.errorMessage = "Error decodificando datos: \(error)"
                }
            }
        }.resume()
    }
}
