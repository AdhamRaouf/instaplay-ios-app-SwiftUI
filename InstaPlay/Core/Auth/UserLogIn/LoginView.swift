//
//  LoginView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 29/11/2025.
//

import SwiftUI

struct LoginView: View {
    @State private var email: String = ""
    @State private var isChecked: Bool = false
    @State private var usePhone: Bool = false
    @State private var goToVerification = false

    var geo: GeometryProxy
    
    
    private var isSendEnabled: Bool {
           if usePhone {
               // Count digits only
               let digits = phoneDigits(from: email)
               return digits.count == 11
           } else {
               return isValidEmail(email)
           }
       }
    
    
    var body: some View {
        ZStack {
            
            Color(.white)
                .frame(height: geo.size.height / 1.45)
                .clipShape(.rect(cornerRadius: 35))
            VStack(spacing: 17) {
                
                HStack() {
                    Text(usePhone ? "Phone Number" : "Email ID")
                        .padding(.top, 20)
                        .padding(.leading, 10)
                        .font(.system(size: 17, weight: .medium, design: .default))
                    
                    Spacer()
                }
                
                HStack {
                    
                    Button {
                        
                    } label: {
                        Image(usePhone ? "EgyptFlag" : "email")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 25, height: 25)
                            .padding(.leading)

                    }
                    
                    
                 
                    
                    Color(.gray)
                        .frame(width: 1, height: 20)
                    
                    TextField(usePhone ? "01234567895" : "example@gmail,com", text: $email)
                        .textContentType(usePhone ? .telephoneNumber : .emailAddress)
                        .keyboardType(usePhone ? .numberPad : .emailAddress)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                        .padding(.vertical, 15)
                        .onChange(of: email) { oldValue, newValue in
                                              // If we are in phone mode, keep only digits
                                              if usePhone {
                                                  let filtered = phoneDigits(from: newValue)
                                                  if filtered != newValue {
                                                      // update with only digits
                                                      email = filtered
                                                  }
                                                  // also limit to 11 characters (optional)
                                                  if email.count > 11 {
                                                      email = String(email.prefix(11))
                                                  }
                                              }
                                          }
                }
                .background(RoundedRectangle(cornerRadius: 10).stroke(Color(.black).opacity(0.3), lineWidth: 1))
                .padding(.horizontal, 15)

                
                Button {
                    goToVerification = true

                    print("Send OTP for \(usePhone ? "phone" : "email") -> \(email)")
                } label: {
                    Text("SEND OTP")
                        .defultButton(geo: geo)
                }
                .buttonStyle(PressableButtonStyle())
                .disabled(!isSendEnabled)
                .opacity(isSendEnabled ? 1 : 0.6)

              


                

                HStack(spacing: 10) {
                    Button {
                        isChecked.toggle()
                    } label: {
                        Image(systemName: isChecked ? "checkmark.square" : "square")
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
                
                
                                
                GoogleAndAppleSignin(isPhoneMode: $usePhone, email: $email)

                
                Spacer()
            }
            .navigationDestination(isPresented: $goToVerification) {
                VerificationCodeView(
                    email: email,
                    isChecked: isChecked,
                    usePhone: usePhone
                )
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




#Preview {
    GeometryReader { geo in
        LoginView(geo: geo)
    }
}
