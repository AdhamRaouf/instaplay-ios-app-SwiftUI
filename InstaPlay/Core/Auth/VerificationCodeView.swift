//
//  VerificationCodeView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 29/11/2025.
//

import SwiftUI

struct VerificationCodeView: View {
    let email: String
    let isChecked: Bool
    let usePhone: Bool

    var body: some View {
        VStack {
            Text("Verification Screen")
                .font(.largeTitle)
                .padding()

            Text("Email/Phone: \(email)")
            Text("Whatsapp Updates: \(isChecked ? "Yes" : "No")")
            Text("Using Phone: \(usePhone ? "Phone" : "Email")")
            
            Spacer()
        }
        .padding()
    }

}

#Preview {
    VerificationCodeView(email: "hbh@gmail.com", isChecked: true, usePhone: true)
}
