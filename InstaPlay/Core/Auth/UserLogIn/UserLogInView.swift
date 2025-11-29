//
//  UserLogInView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 29/11/2025.
//

import SwiftUI

struct UserLogInView: View {
    var body: some View {
        NavigationStack {
            GeometryReader { geo in
                VStack(spacing: -50) {
                    
                    LogoView(geo: geo)
                    
                    LoginView(geo: geo)
                }
            }
            .ignoresSafeArea()
        }
    }
}




#Preview {
    UserLogInView()
        .ignoresSafeArea()
}

