//
//  GoogleSignInManager.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/03/2026.
//

import GoogleSignIn
import SwiftUI

class GoogleSignInManager {
    
    static let shared = GoogleSignInManager()
    
    func signIn(presenting: UIViewController,
                completion: @escaping (String?, String?, String?, String?) -> Void) {
        
        GIDSignIn.sharedInstance.signIn(withPresenting: presenting) { result, error in
            
            if let error = error {
                print("Google Sign In Error:", error.localizedDescription)
                completion(nil, nil, nil, nil)
                return
            }
            
            guard let user = result?.user else {
                completion(nil, nil, nil, nil)
                return
            }
            
            let idToken = user.idToken?.tokenString
            let email = user.profile?.email
            let name = user.profile?.name
            let imageURL = user.profile?.imageURL(withDimension: 200)?.absoluteString
            
            completion(idToken, email, name, imageURL)
        }
    }
}
