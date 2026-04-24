//
//  VerificationCodeView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 30/11/2025.
//

import SwiftUI


struct VerificationRoute: Hashable {
    let email: String
    let usePhone: Bool
}


struct VerificationCodeView: View {
    
    @State private var otp: String = ""
    private let maxDigits = 6
    
    // Timer state (start at 1:30 = 90s)
    @State private var starterSeconds: Int = 10
    @State private var remainingSeconds: Int = 5
    @State private var timer: Timer? = nil
    

    @State private var hasSubmitted: Bool = false
    
    @EnvironmentObject var router: AppCoordinator

    
    var body: some View {
            GeometryReader { geo in
                VStack(alignment: .center, spacing: 12 ) {
                    
                    // Back button
                    HStack {
                        Button {
                            router.goBack()
                        } label: {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.primary)
                                .frame(width: 40, height: 40)
                                .background(.ultraThinMaterial)
                                .clipShape(Circle())
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 8)

                    
                    Text("Verifying:")
                    Text(router.emailOrPhone)
                        .font(.headline)

                    
                    
                    OTPTextField(otp: $otp, maxDigits: maxDigits, geo: geo)
                    
                    Button {
                        print("Verify OTP: \(otp) for \(router.emailOrPhone)")
                        submitAndNavigate()
                        
                        
                    } label: {
                        Text("VERIFY NOW")
                            .defultButton(geo: geo, isButtonEnabled: !(otp.count == maxDigits), widthP: 1.2)
                    }
                    .buttonStyle(PressableButtonStyle())
                    .disabled(otp.count != maxDigits)
                    
                    
                    Text("Didn't get OTP code? \(formattedTime(remainingSeconds))")
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(.black)
                    
                    Button {
                        resendOTP()
                        
                    } label: {
                        Text("RESEND OTP")
                            .defultButton(geo: geo, isButtonEnabled: !(remainingSeconds == 0), widthP: 1.2)
                    }
                    .buttonStyle(PressableButtonStyle())
                    .disabled(remainingSeconds > 0)
                }
                .onAppear {
                    startTimerIfNeeded()
                }
                .onDisappear {
                    stopTimer()
                }
                .onChange(of: otp) { oldValue, newValue in
                    if newValue.count >= maxDigits && !hasSubmitted {
                        // small async hop to let UI update before navigating
                        DispatchQueue.main.async {
                            submitAndNavigate()
                        }
                    }
                }
            }
        
    }
    
    
    private func submitAndNavigate() {
        guard otp.count >= maxDigits, !hasSubmitted else { return }
        hasSubmitted = true
        // perform verification logic here if needed, then navigate
        router.show("userInfo")

    }
    
    
    private func startTimerIfNeeded() {
        // If there is already remaining time (>0) continue counting, otherwise start only if we want initial timer
        if remainingSeconds > 0 {
            startTimer()
        }
    }
    
    private func startTimer() {
        stopTimer()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            if remainingSeconds > 0 {
                remainingSeconds -= 1
            } else {
                stopTimer()
            }
        }
        // Ensure timer fires during runloop common modes (so it works while UI interacting)
        RunLoop.current.add(timer!, forMode: .common)
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    private func addTime(_ seconds: Int) {
        remainingSeconds = seconds + starterSeconds
        starterSeconds = starterSeconds + seconds
        startTimer()
    }
    
    private func resendOTP() {
        // Your resend network call / logic here...
        print("Resend OTP requested for \(router.emailOrPhone)")
        // Add 60 seconds and restart timer
        addTime(5)
    }
    
    private func formattedTime(_ seconds: Int) -> String {
        let s = max(0, seconds)
        let minutes = s / 60
        let secs = s % 60
        return String(format: "%02d:%02d", minutes, secs)
    }
    
    
    
    
}

//#Preview {
//    VerificationCodeView(email: "wfsf", isChecked: true, usePhone: true)
//}
