//
//  LogoView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 29/11/2025.
//

import SwiftUI

struct LogoView: View {
    var geo: GeometryProxy
    var body: some View {
        ZStack {
            Color(constants.customGreenColor)
            VStack() {
                Image("Logo")
                    .resizable()
                    .frame(width: geo.size.width / 1.2 , height: 60)
                
                Text("               Welcome in our community.")
                    .foregroundStyle(.white)
                    .font(Font.custom("", size: 15))
                    .fontWeight(.medium)
                    
            }

            
        }
    }
}

#Preview {
    GeometryReader { geo in
        LogoView(geo: geo)
    }
}
