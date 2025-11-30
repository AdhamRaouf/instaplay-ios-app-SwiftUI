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



struct OTPTextField: View {
    @State private var otp: String = ""
    private let maxDigits = 6

    @FocusState private var isFocused: Bool

    @State private var showCursor: Bool = true
    @State private var timerCancellable: AnyCancellable?

    var body: some View {
        GeometryReader { geo in
            VStack(alignment: .leading, spacing: 12) {
                Text("Enter OTP")
                    .padding(.leading, 5)
                    .foregroundStyle(Color(constants.customDarkGreenColor))
                    .font(.system(size: 16, weight: .medium))
                
                ZStack {
                    HStack(spacing: 12) {
                        ForEach(0..<maxDigits, id: \.self) { index in
                            ZStack {
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.black.opacity(0.5), lineWidth: 1)
                                    .frame(width: 50, height: 50)
                                
                                if index < otp.count {
                                    Text(String(otp[otp.index(otp.startIndex, offsetBy: index)]))
                                        .font(.system(size: 20, weight: .regular))
                                        .foregroundStyle(.black)
                                } else {
                                    if index == otp.count && isFocused && otp.count < maxDigits {
                                        Rectangle()
                                            .frame(width: 2, height: 24)
                                            .cornerRadius(1)
                                            .opacity(showCursor ? 1 : 0)
                                            .animation(.easeInOut(duration: 0.4).repeatForever(autoreverses: true), value: showCursor)
                                    }
                                }
                            }
                        }

                    }
                  

                    
                    TextField("", text: $otp)
                        .keyboardType(.numberPad)
                        .textContentType(.oneTimeCode)
                        .focused($isFocused)
                        .accentColor(.clear)
                        .foregroundColor(.clear)
                        .tint(.clear)
                        .frame(width: geo.size.width, height: 60)
                        .disableAutocorrection(true)
                        .onChange(of: otp) { _, newValue in
                            let filtered = newValue.filter { $0.isNumber }
                            if filtered != newValue {
                                otp = filtered
                            }
                            if otp.count > maxDigits {
                                otp = String(otp.prefix(maxDigits))
                            }
                        }
                        .border(Color.clear)
                        .opacity(1)
                }
                .padding(.top, 8)
                .onTapGesture {
                    isFocused = true
                    startCursorTimer()
                }
                .onAppear {
                    startCursorTimer()
                }
                .onChange(of: isFocused) { _, focused in
                    showCursor = true
                    if focused {
                        startCursorTimer()
                    } else {
                        stopCursorTimer()
                    }
                }
                .onChange(of: otp) { _, newValue in
                    if newValue.count >= maxDigits {
                        stopCursorTimer()
                    } else if isFocused {
                        startCursorTimer()
                    }
                }
            }
            
        }
    }

    // MARK: - Cursor Timer Handling

    private func startCursorTimer() {
        stopCursorTimer()
        timerCancellable = Timer.publish(every: 0.4, on: .main, in: .common)
            .autoconnect()
            .sink { _ in
                showCursor.toggle()
            }
    }

    private func stopCursorTimer() {
        timerCancellable?.cancel()
        timerCancellable = nil
        showCursor = false
    }
}









#Preview {
    VerificationCodeView(email: "hbh@gmail.com", isChecked: true, usePhone: true)
}
