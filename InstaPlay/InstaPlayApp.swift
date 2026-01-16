//
//  InstaPlayApp.swift
//  InstaPlay
//
//  Created by Adham Raouf on 28/11/2025.
//

import SwiftUI
import IQKeyboardManagerSwift
import IQKeyboardToolbarManager

@main
struct InstaPlayApp: App {
    
    init() {
         IQKeyboardManager.shared.isEnabled = true
         IQKeyboardManager.shared.resignOnTouchOutside = true
         IQKeyboardToolbarManager.shared.isEnabled = false
     }
    
    var body: some Scene {
        WindowGroup {
//            VerificationCodeView(email: "01221433106", isChecked: true, usePhone: true)
//            UserLogInView()
//                .ignoresSafeArea()
//            SelectSportView()
            SetLocationView()
//                .ignoresSafeArea()
        }
    }
}
