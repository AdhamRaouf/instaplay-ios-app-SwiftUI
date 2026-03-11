//
//  GoogleAndAppleSignin.swift
//  InstaPlay
//
//  Created by Adham Raouf on 29/11/2025.
//

import SwiftUI

struct GoogleAndAppleSignin: View {
    @ObservedObject var router: AppRouterViewModel
    @Binding var isPhoneMode: Bool
    @Binding var email: String

    
    var body: some View {
        
        
        
        VStack(spacing: 30) {

            VStack(spacing: -11) {

            
            HStack(spacing: 20) {
                
                Color(.systemGray4)
                    .frame(height: 1)
                
                
                Text("OR")
                    .bold()
                    .font(.system(size: 16))

                
                Color(.systemGray4)
                    .frame(height: 1)
                
            }
            .padding(.top)
            .padding(.horizontal, 40)
            
            
            HStack {
                Color(.systemGray4)
                    .frame(width: 1)
                
                Spacer()
                
                Color(.systemGray4)
                    .frame(width: 1)
                
            }
            .padding(.horizontal, 40)
            
        }
            
            
            HStack {
                // APPLE BUTTON
                Button {
                    print("Apple tapped")
                } label: {
                    ZStack {
                        Color(.systemGray4)
                            .frame(width: 50, height: 50)

                        Image("apple")
                            .resizable()
                            .frame(width: 30, height: 30)
                    }
                    .clipShape(Circle())
                }
                .buttonStyle(PressableButtonStyle())

                
                Spacer()
                
                
                // PHONE BUTTON
                Button {
                    withAnimation(.spring(response: 0.25, dampingFraction: 0.6)) {
                        isPhoneMode.toggle()
                    }
                    email = ""

                    
                    print("Mode toggled. Now usePhone = \(isPhoneMode)")

                } label: {
                    ZStack {
                        Color(.systemGray4)
                            .frame(width: 50, height: 50)

                        Image(isPhoneMode ? "email" : "phone")
                            .resizable()
                            .frame(width: 30, height: 30)
                    }
                    .clipShape(Circle())
                }
                .buttonStyle(PressableButtonStyle())


                Spacer()
                
                
                // GOOGLE BUTTON
                Button {
                    
                    guard let root = UIApplication.shared.rootController() else { return }
                    
                    GoogleSignInManager.shared.signIn(presenting: root) { token, email, name, image in
                        
                        print("GOOGLE TOKEN:", token ?? "")
                        print("EMAIL:", email ?? "")
                        print("NAME:", name ?? "")
                        print("IMAGE:", image ?? "")
                        
                        if let email = email {
                            self.email = email
                        }
                        
                        router.pushIntro(.userInfo)

                    }
                    
                } label: {
                    ZStack {
                        Color(.systemGray4)
                            .frame(width: 50, height: 50)

                        Image("google")
                            .resizable()
                            .frame(width: 30, height: 30)
                    }
                    .clipShape(Circle())
                }
                .buttonStyle(PressableButtonStyle())
            }

            .padding(.horizontal)
            
            
            Spacer()
            Spacer()


            
        }
    }
}


//#Preview {
//    GoogleAndAppleSignin(isPhoneMode: .constant(true), email: .constant(""))
//}



// 922194602930-8ifm477mffteui114e842qpo5brb2mn2.apps.googleusercontent.com
