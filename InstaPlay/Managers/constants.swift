//
//  constants.swift
//  Instaplay
//
//  Created by Adham Raouf on 13/07/2025.
//

import Foundation
import SwiftUI



struct constants {

    static let baseURL = "https://0b3c58980147.ngrok-free.app"
    static let usernunce = 678557947566965466
    
    static let customGreenColor = UIColor(red: 0/255, green: 120/255, blue: 74/255, alpha: 1.0)
    static let customBlueColor = UIColor(red: 18/255, green: 35/255, blue: 183/255, alpha: 1.0)
    static let customDarkGreenColor = UIColor(red: 6/255, green: 39/255, blue: 26/255, alpha: 1.0)

}



extension Text {
    func defultButton(geo: GeometryProxy, isButtonEnabled: Bool, widthP: CGFloat, height: CGFloat? = 45) -> some View {
        self
            .padding()
            .padding(.horizontal)
            .frame(width: geo.size.width / widthP, height: height)
            .background(Color(isButtonEnabled ? .systemGray4 : constants.customGreenColor))
            .clipShape(.rect(cornerRadius: 50))
            .foregroundStyle(isButtonEnabled ? .gray : .white)
    }
}


struct PressableButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
            .animation(.spring(response: 0.2, dampingFraction: 1.2), value: configuration.isPressed)
    }
}
