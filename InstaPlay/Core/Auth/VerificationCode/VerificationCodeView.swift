//
//  VerificationCodeView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 29/11/2025.
//

import SwiftUI
import Combine


struct VerificationCodeView: View {
    let email: String
    let isChecked: Bool
    let usePhone: Bool
    
    var body: some View {
        VStack {
            OTPTextField()
        }
        .navigationTitle(
            Text(usePhone ? "Verify your Mobile number" : "Verify your Email adress"))
        
        .padding()
    }
    
    
}







#Preview {
    VerificationCodeView(email: "hbh@gmail.com", isChecked: true, usePhone: true)
}
