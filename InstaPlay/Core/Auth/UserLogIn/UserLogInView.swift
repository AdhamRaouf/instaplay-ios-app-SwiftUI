//
//  UserLogInView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 29/11/2025.
//

import SwiftUI

struct UserLogInView: View {
    
    @EnvironmentObject var router: AppRouterViewModel


    var body: some View {
            GeometryReader { geo in
                VStack(spacing: -50) {
                    
                    LogoView(geo: geo)
                    
                    LoginView(router: router, geo: geo)
                }
            }
            .ignoresSafeArea()
    }
}




#Preview {
    UserLogInView()
        .ignoresSafeArea()
}

