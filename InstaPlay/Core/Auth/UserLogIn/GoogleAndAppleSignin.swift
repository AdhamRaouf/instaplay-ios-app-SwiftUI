//
//  GoogleAndAppleSignin.swift
//  InstaPlay
//
//  Created by Adham Raouf on 29/11/2025.
//

import SwiftUI

struct GoogleAndAppleSignin: View {
    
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
                    print("Google tapped")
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


#Preview {
    GoogleAndAppleSignin(isPhoneMode: .constant(false), email: .constant(""))
}
