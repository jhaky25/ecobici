//
//  ContentView.swift
//  macropay
//
//  Created by Jaqueline Sanchez lopez on 28/07/25.
//

import SwiftUI
import FirebaseAuth
import FirebaseCore

struct ContentView: View {
    @StateObject var authVM = authViewModel()
    
    var body: some View {
        NavigationView {
            if (authVM.currentUser != nil) {
                homeView(authViewModel: authVM)
            } else {
                
                VStack(spacing: 20) {
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150, height: 150)
                        .padding(.bottom, 50)
                    
                    Text("Iniciar Sesión")
                        .font(.largeTitle)
                        .bold()
                    
                    TextField("Correo electrónico", text: $authVM.email)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(8)
                    
                    SecureField("Contraseña", text: $authVM.password)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(8)
                    
                    if !authVM.errorMessage.isEmpty {
                        Text(authVM.errorMessage)
                            .foregroundColor(.red)
                            .font(.caption)
                    }
                    
                    Button("Entrar") {
                        authVM.login()
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
                    .foregroundColor(.blue)
                }
                .padding()
            }
        }
    }
}

#Preview {
    ContentView()
}
