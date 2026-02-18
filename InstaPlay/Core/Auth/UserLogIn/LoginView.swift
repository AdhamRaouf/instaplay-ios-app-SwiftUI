//
//  LoginView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 29/11/2025.
//

import SwiftUI

struct LoginView: View {
//    @State private var email: String = ""
//    @State private var isChecked: Bool = false
//    @State private var usePhone: Bool = false
    @ObservedObject var router: AppRouterViewModel

    var geo: GeometryProxy
    
    
    
//    private var isSendEnabled: Bool {
//        if usePhone {
//            // Count digits only
//            let digits = phoneDigits(from: email)
//            return digits.count == 11
//        } else {
//            return isValidEmail(email)
//        }
//    }
    
    
    
    
    private var isSendEnabled: Bool {
        if router.usePhone {
            let digits = phoneDigits(from: router.emailOrPhone)
            return digits.count == 11
        } else {
            return isValidEmail(router.emailOrPhone)
        }
    }
    
    var body: some View {
        ZStack {
            
            Color(.white)
                .frame(height: geo.size.height / 1.45)
                .clipShape(.rect(cornerRadius: 35))
            VStack(spacing: 17) {
                
                HStack() {
                    Text(router.usePhone ? "Phone Number" : "Email ID")
                        .padding(.top, 20)
                        .padding(.leading, 10)
                        .font(.system(size: 17, weight: .medium, design: .default))
                    
                    Spacer()
                }
                
                HStack {
                    
                    Button {
                        
                    } label: {
                        Image(router.usePhone ? "EgyptFlag" : "email")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 25, height: 25)
                            .padding(.leading)
                        
                    }
                    
                    
                    
                    
                    Color(.gray)
                        .frame(width: 1, height: 20)
                    
//                    TextField(usePhone ? "01234567895" : "example@gmail,com", text: $email)
                    TextField(router.usePhone ? "01234567895" : "example@gmail,com",text: $router.emailOrPhone)
                        .textContentType(router.usePhone ? .telephoneNumber : .emailAddress)
                        .keyboardType(router.usePhone ? .numberPad : .emailAddress)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                        .padding(.vertical, 15)
                        .onChange(of: router.emailOrPhone) { oldValue, newValue in
                            // If we are in phone mode, keep only digits
                            if router.usePhone {
                                let filtered = phoneDigits(from: newValue)
                                if filtered != newValue {
                                    // update with only digits
                                    router.emailOrPhone = filtered
                                }
                                // also limit to 11 characters (optional)
                                if router.emailOrPhone.count > 11 {
                                    router.emailOrPhone = String(router.emailOrPhone.prefix(11))
                                }
                            }
                        }
                }
                .background(RoundedRectangle(cornerRadius: 10).stroke(Color(.black).opacity(0.3), lineWidth: 1))
                .padding(.horizontal, 15)
                
                
                Button {
                    router.pushIntro(.VerificationCodeView)
                    print("Send OTP for \(router.usePhone ? "phone" : "email") -> \(router.emailOrPhone)")
                } label: {
                    Text("SEND OTP")
                        .defultButton(geo: geo, isButtonEnabled: !isSendEnabled, widthP: 1.2)
                    
                }
                .buttonStyle(PressableButtonStyle())
                .disabled(!isSendEnabled)
                
                
                
                
                
                
                HStack(spacing: 10) {
                    Button {
                        router.isChecked.toggle()
                    } label: {
                        Image(systemName: router.isChecked ? "checkmark.square" : "square")
                            .resizable()
                            .frame(width: 16, height: 16)
                            .foregroundColor(.customGreen)
                    }
                    .buttonStyle(PressableButtonStyle())
                    
                    
                    Text("I agree to receive updates over WhatsApp")
                        .font(.system(size: 14))
                        .foregroundColor(.black)
                    
                    Spacer()
                }
                .padding(.horizontal, 15)
                .padding(.top, 5)
                
                TermsOfServiceView()
                    .padding(.horizontal, 20)
                    .padding(.top, 8)
                
                
                
                GoogleAndAppleSignin(isPhoneMode: $router.usePhone, email: $router.emailOrPhone)
                
                
                Spacer()
            }
            
            .padding()
    
            
            
        }
    }
    
    
    private func phoneDigits(from string: String) -> String {
        let filtered = string.filter { "0123456789".contains($0) }
        return filtered
    }
    
    private func isValidEmail(_ input: String) -> Bool {
        // quick fail for empty
        let trimmed = input.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return false }
        
        // basic RFC-ish email regex (not exhaustive)
        let pattern = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        let predicate = NSPredicate(format: "SELF MATCHES %@", pattern)
        return predicate.evaluate(with: trimmed)
    }
    
}







struct TermsOfServiceView: View {
    let termsURL = URL(string: "https://www.example.com/terms")!
    let privacyURL = URL(string: "https://www.example.com/privacy")!
    
    @Environment(\.openURL) private var openURL
    
    private var font: Font {
        UIDevice.current.userInterfaceIdiom == .pad
        ? .system(size: 45, weight: .regular)
        : .system(size: 13.5, weight: .regular)
    }
    
    var body: some View {
        VStack(spacing: 6) {
            Text("By signing up, you agreed to the")
                .font(font)
            HStack(spacing: 6) {
                Button(action: { openURL(termsURL) }) {
                    Text("Terms Of Service")
                        .font(font)
                        .underline()
                }
                .buttonStyle(PressableButtonStyle())
                
                
                Text("and")
                    .font(font)
                
                Button(action: { openURL(privacyURL) }) {
                    Text("Privacy Policy")
                        .font(font)
                        .underline()
                }
                .buttonStyle(PressableButtonStyle())
            }
        }
        .multilineTextAlignment(.center)
        .foregroundColor(.black.opacity(0.75))
    }
}




//#Preview {
//    GeometryReader { geo in
//        LoginView(geo: geo)
//    }
//}
