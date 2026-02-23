//
//  authViewModel.swift
//  macropay
//
//  Created by Jaqueline Sanchez lopez on 28/07/25.
//

import FirebaseAuth

class authViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var currentUser: userModel?
    @Published var errorMessage = ""
    
    init() {
        checkCurrentUser()
    }
    
    func checkCurrentUser() {
        if let user = Auth.auth().currentUser {
            self.currentUser = userModel(id: user.uid, email: user.email ?? "")
        }
    }
    
    func login() {
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] res, err in
            DispatchQueue.main.async {
                if let err = err {
                    self?.errorMessage = err.localizedDescription
                    return
                }
                if let user = res?.user {
                    self?.currentUser = userModel(id: user.uid, email: user.email ?? "")
                    self?.errorMessage = ""
                }
            }
        }
    }
    
    func signUp() {
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] res, err in
            DispatchQueue.main.async {
                if let err = err {
                    self?.errorMessage = err.localizedDescription
                    return
                }
                if let user = res?.user {
                    self?.currentUser = userModel(id: user.uid, email: user.email ?? "")
                    self?.errorMessage = ""
                }
            }
        }
    }
    
    func signOut() {
        try? Auth.auth().signOut()
        DispatchQueue.main.async {
            self.currentUser = nil
            self.email = ""
            self.password = ""
            self.errorMessage = ""
        }
    }
}
