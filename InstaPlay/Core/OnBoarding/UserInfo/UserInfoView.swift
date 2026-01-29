//
//  UserInfoView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 01/12/2025.
//

import SwiftUI
import Combine


struct User {
    var FirstName: String
    var LastName: String
    var Email: String
    var PhoneNumber: String
}




struct UserInfoView: View {
//    let emailORphone: String
//    let usePhone: Bool
    
    @EnvironmentObject var router: AppRouterViewModel

    @State private var UserInfo: User = User(FirstName: "", LastName: "", Email: "", PhoneNumber: "")
    

    
    private let requiredPhoneMaxLength = 11
    
    private var isProceedEnabled: Bool {
        !UserInfo.FirstName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !UserInfo.LastName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !UserInfo.Email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        UserInfo.PhoneNumber.count == requiredPhoneMaxLength
    }
    
    
    var body: some View {
            GeometryReader { geo in
                VStack(spacing: 30) {
                    
                    HStack {
                        Text("Let’s Get to Know You")
                            .padding(.horizontal)
                            .bold()
                        Spacer()
                    }
                    
                    
                    MaterialOutlinedTextField(
                        text: $UserInfo.FirstName,
                        geo: geo,
                        label: "First Name",
                        placeholder: "",
                        keyboardType: .default
                    )
                    
                    
                    MaterialOutlinedTextField(
                        text: $UserInfo.LastName,
                        geo: geo,
                        label: "Last Name",
                        placeholder: "",
                        keyboardType: .default
                    )
                    
                    
                    
                    MaterialOutlinedTextField(
                        text: $UserInfo.Email,
                        geo: geo,
                        label: "Email",
                        placeholder: "",
                        keyboardType: .emailAddress,
                        isDisabled: !router.usePhone
                    )
                    
                    
                    MaterialOutlinedTextField(
                        text: $UserInfo.PhoneNumber,
                        geo: geo,
                        label: "Phone",
                        placeholder: "",
                        leadingIcon: Image("EgyptFlag"),
                        keyboardType: .numberPad,
                        maxLength: requiredPhoneMaxLength,
                        isDisabled: router.usePhone,
                        
                        customButton: {
                            AnyView(
                                Text("VERIFY")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundColor(Color(router.usePhone ? .darkGray : constants.customGreenColor))
                            )
                        },
                        customButtonAction: {
                            print("Resend tapped!")
                        }
                    )
                    
                    Spacer()
                    
                    
                    Button {
                        print("PROCEED tapped!")
                        
                        router.push(.selectSport)

                    } label: {
                        Text("PROCEED")
                            .defultButton(geo: geo, isButtonEnabled: !isProceedEnabled, widthP: 1.2)
                        
                    }
                    .buttonStyle(PressableButtonStyle())
                    .disabled(!isProceedEnabled)
                }
                .padding()
                .navigationBarBackButtonHidden(true)

                
                .onAppear {
                    if router.usePhone {
                        UserInfo.PhoneNumber = router.emailOrPhone
                    } else {
                        UserInfo.Email = router.emailOrPhone
                    }
                }
                
            }
        
    }
}


//#Preview {
//    UserInfoView(emailORphone: "01221433106", usePhone: true)
//}




