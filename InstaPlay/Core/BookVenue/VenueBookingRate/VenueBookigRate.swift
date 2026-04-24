//
//  VenueBookigRate.swift
//  InstaPlay
//
//  Created by Adham Raouf on 10/04/2026.
//

import SwiftUI

struct VenueBookingRate: View {
    
    var venue: Venue
    @Binding var bookingPath: NavigationPath

    
    var body: some View {
            GeometryReader { geo in
                ScrollView(showsIndicators: false) {
                VStack(alignment: .center) {
    
                    VenueDirectionViewCard(geo: geo)
                    
                    GameTypeSectionView(geo: geo)
                    
                    BookingRateSection()
                    
                    PromoCodeField(geo: geo) { code in
                        return code == "5050"
                    }
                    
                    Button {
                        bookingPath.append(BookingRoute.selectDate(venue))
                    } label: {
                        Text("Select Date and Time")
                            .defultButton(geo: geo, isButtonEnabled: false, widthP: 1.2)
                            .textCase(.uppercase)
                    }

                    .padding()
                    
                    
                }
            }
        }
            .navigationBarTitleDisplayMode(.automatic)
            .navigationTitle("Booking")
    }
}

//#Preview {
//    VenueBookingRate()
//}



struct VenueDirectionViewCard: View {
    var geo: GeometryProxy
    
    var body: some View {
        ZStack {
            Color(.white)
                .frame(height: geo.size.height / 9)
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                .padding(.horizontal)
            HStack {
                
                VStack(alignment: .leading, spacing: 10 ) {
                    Text("FootBall 1")
                        .font(.system(size: 19, weight: .medium))
                    
                    Text("Al Bidda Park Football area")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(Color(.secondaryLabel))
                    
                }
                .padding()
                
                Spacer()
                
                
                Image("direction")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .padding()
                
                
            }
            .padding()
            // 👇 First soft wide shadow
            
        }
        .shadow(color: Color.black.opacity(0.18),
                radius: 15,
                x: 0,
                y: 5)
        // 👇 Second tighter shadow for depth
        .shadow(color: Color.black.opacity(0.12),
                radius: 5,
                x: 0,
                y: 5)
        
    }
}


enum GameType {
    case `public`
    case `private`
    case `none`
}




struct GameTypeSectionView: View {
    
    @State private var selectedType: GameType = .public
    var geo: GeometryProxy
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Game Type")
                .font(.system(size: 19, weight: .medium))
                .padding(.horizontal)
                .padding(.vertical, 10)
            
            
            
            VStack(spacing: 12) {
                
                GameTypeCard(
                    type: .public,
                    isSelected: selectedType == .public
                ) {
                    selectedType = .public
                }
                
                GameTypeCard(
                    type: .private,
                    isSelected: selectedType == .private
                ) {
                    selectedType = .private
                }
            }
            .padding(.horizontal)
            
        }
    }
}



struct GameTypeCard: View {
    
    var type: GameType
    var isSelected: Bool
    var action: () -> Void
    
    var title: String {
        switch type {
        case .public: return "Public"
        case .private: return "Private"
        case .none: return "none"
        }
    }
    
    var subtitle: String {
        switch type {
        case .public: return "Game can be discovered by all players"
        case .private: return "Game can be discovered by your teams"
        case .none: return "none"
            
        }
    }
    
    var icon: String {
        switch type {
        case .public: return "publicicon"
        case .private: return "lockicon"
        case .none: return "none"
            
        }
    }
    
    var body: some View {
        Button(action: action) {
            HStack {
                
                
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        
                        Image(icon)
                            .renderingMode(.template)
                            .font(.system(size: 22))
                            .foregroundColor(
                                isSelected
                                ? Color(constants.customGreenColor)
                                : Color.black.opacity(0.7)
                            )
                        
                        Text(title)
                            .font(.system(size: 20, weight: .medium))
                            .foregroundColor(isSelected ? .black : .black)
                    }
                    
                    Text(subtitle)
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                }
                
                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(
                        isSelected
                        ? Color(constants.customGreenColor)
                        : Color(.systemGray4),
                        lineWidth: isSelected ? 2 : 1
                    )
            )
            .scaleEffect(isSelected ? 1.02 : 1)
            .animation(.easeInOut(duration: 0.2), value: isSelected)

        }
        .buttonStyle(PlainButtonStyle())
    }
}




struct BookingRate: Identifiable {
    let id = UUID()
    let minutes: Int
    let price: String
}




struct BookingRateRow: View {
    
    var rate: BookingRate
    var isSelected: Bool
    var action: () -> Void
    
    var body: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                action()
            }
        } label: {
            HStack {
                
                ZStack {
                    Circle()
                        .stroke(
                            isSelected
                            ? Color(constants.customGreenColor)
                            : Color.gray,
                            lineWidth: 1.5
                        )
                        .frame(width: 20, height: 20)
                    
                    if isSelected {
                        Circle()
                            .fill(Color(constants.customGreenColor))
                            .frame(width: 10, height: 10)
                    }
                }
                
                Text(rate.minutes.formattedDuration)
                    .font(.system(size: 16))
                
                Spacer()
                
                Text(rate.price)
                    .font(.system(size: 16, weight: .medium))
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        isSelected
                        ? Color(constants.customGreenColor).opacity(0.05)
                        : Color.white
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(
                        isSelected
                        ? Color(constants.customGreenColor)
                        : Color(.systemGray4),
                        lineWidth: 1
                    )
            )
            .scaleEffect(isSelected ? 1.02 : 1) // ✅ added here
            .animation(.easeInOut(duration: 0.2), value: isSelected)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct BookingRateSection: View {
    
    @State private var selectedRateIndex: Int? = nil
    
    let rates: [BookingRate] = [
        BookingRate(minutes: 60, price: "EGP100"),
        BookingRate(minutes: 90, price: "EGP150"),
        BookingRate(minutes: 120, price: "EGP200"),
        BookingRate(minutes: 180, price: "EGP250"),
        BookingRate(minutes: 180, price: "EGP250"),
        BookingRate(minutes: 180, price: "EGP250"),
        BookingRate(minutes: 180, price: "EGP250"),
        BookingRate(minutes: 180, price: "EGP250"),
        BookingRate(minutes: 180, price: "EGP250"),

    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            
            // Header
            HStack {
                Text("Booking Rate")
                    .font(.system(size: 19, weight: .medium))
                
                Spacer()
                
           
                NavigationLink(destination: PriceRulesView()) {
                    Text("20% off from 9 Am to 5 pm")
                        .font(.system(size: 12))
                        .foregroundColor(Color(constants.customGreenColor))
                }
                
                
                
            }
            .padding(.horizontal)
            
            ScrollView(.vertical, showsIndicators: true) {
                VStack(spacing: 10) {
                    ForEach(Array(rates.enumerated()), id: \.offset) { index, rate in
                        BookingRateRow(
                            rate: rate,
                            isSelected: selectedRateIndex == index
                        ) {
                            selectedRateIndex = index
                        }
                    }
                }
                .padding()
            }
            .frame(height: 250)
         }
         .padding(.vertical)
            
            
    }
}


extension Int {
    var formattedDuration: String {
        let hours = self / 60
        let minutes = self % 60
        
        if hours > 0 && minutes > 0 {
            return "\(hours) hr \(minutes) min"
        } else if hours > 0 {
            return "\(hours) hr"
        } else {
            return "\(minutes) min"
        }
    }
}






struct PromoCodeField: View {
    
    @State private var code: String = ""
    @State private var isLoading = false
    @State private var toastMessage: String = ""
    @State private var showToast = false
    @State private var isSuccess = false
    
    var geo: GeometryProxy

    var onApply: (String) -> Bool // return success/failure
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            Text("Get Offer")
                .font(.system(size: 18, weight: .medium))
            
            HStack(spacing: 10) {
                
                Image("badge-percent")
                    .resizable()
                    .frame(width: 25, height: 25)
                
                TextField("Enter promo code", text: $code)
                    .textInputAutocapitalization(.characters)
                    .disableAutocorrection(true)
                    .onChange(of: code) {
                        code = code.uppercased()
                    }
                
                // APPLY BUTTON
                Button {
                    applyCode()
                } label: {
                    
                    if isLoading {
                        ProgressView()
                            .tint(Color(constants.customGreenColor))
                            .frame(width: 50)
                    } else {
                        Text("APPLY")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(code.isEmpty
                                             ? Color.gray
                                             : Color(constants.customGreenColor))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                    }
                }

                .disabled(code.isEmpty || isLoading)
            }
            .padding()
            .frame(height: 50)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color(.systemGray4), lineWidth: 1)
            )
        }
        .padding(.horizontal)
        
        // ✅ FLOATING MESSAGE
        .overlay(
            VStack {
                if showToast {
                    Text(toastMessage)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                        .padding()
                        .background(
                            Capsule()
                                .fill(isSuccess ? Color.green : Color.red)
                        )
                        .transition(.move(edge: .top).combined(with: .opacity))
                        .padding(.top, 10)
                }
                Spacer()
            }
        )
        .animation(.easeInOut, value: showToast)
    }
}


private extension PromoCodeField {
    
    func applyCode() {
        guard !code.isEmpty else { return }
        
        isLoading = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            
            let success = onApply(code)
            
            isLoading = false
            isSuccess = success
            toastMessage = success ? "Code Applied ✅" : "Invalid Code ❌"
            
            showToast = true
            
            // Hide after 2 sec
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                showToast = false
                UIImpactFeedbackGenerator(style: .medium).impactOccurred()
            }
        }
    }
}
