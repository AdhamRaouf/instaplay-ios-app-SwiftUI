//
//  ReviewBookingView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 14/04/2026.
//

import SwiftUI

// MARK: - Data Model

struct BookingReviewData {
    var selectedPackagePrice: Int
    var duration: String
    var dateTime: String
    var courtName: String
    var courtLocation: String
    
    var courtType: String
    var totalPrice: Int
}

// MARK: - Main View

struct ReviewBookingView: View {
    
    var booking: BookingReviewData = BookingReviewData(
        selectedPackagePrice: 160,
        duration: "1hr",
        dateTime: "11:30 Today",
        courtName: "Football 1",
        courtLocation: "Al Bidda Park Football Area",
        courtType: "Football",
        totalPrice: 160
    )
    
    
    @Binding var bookingPath: NavigationPath
    @Binding var selectedTab: AppTab
    var venue: Venue

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .bottom) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        DividerLine()
                        // MARK: Booking Details Section
                        SectionHeaderView(title: "Booking Details")
                        
                        DetailRowView(label: "Selected Package", value: "EGP\(booking.selectedPackagePrice)")
                        
                        DetailRowView(label: "Duration", value: booking.duration)
                        
                        // Date & Time
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Date & Time")
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55))
                            
                            DateTimeBadgeView(dateTime: booking.dateTime)
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 16)
                        
                        DividerLine()
                            .padding(.top, 4)
                        
                        // MARK: Court Details Section
                        SectionHeaderView(title: "Court Details")
                        
                        // Court Name
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Court Name")
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55))
                            
                            HStack(spacing: 6) {
                                Text(booking.courtName)
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(Color(red: 0.1, green: 0.1, blue: 0.1))
                                
                                Text("IN")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(Color(red: 0.18, green: 0.44, blue: 0.85))
                                
                                Text(booking.courtLocation)
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(Color(red: 0.1, green: 0.1, blue: 0.1))
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 16)
                        
                        // Court Type
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Court Type")
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55))
                            
                            CourtTypeBadgeView(type: booking.courtType)
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                        
                        DividerLine()
                        
                        // MARK: Total Price
                        HStack {
                            Text("Total Match Price")
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55))
                            Spacer()
                            Text("EGP\(booking.totalPrice)")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(Color(red: 0.1, green: 0.1, blue: 0.1))
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 20)
                        
                        Spacer(minLength: 100)
                    }
                }
                
                // MARK: Confirm Button
                VStack {
                    Button {
                        bookingPath = NavigationPath() 
                        selectedTab = .activities
                    } label: {
                        Text("CONFIRM BOOKING")
                            .defultButton(geo: geo, isButtonEnabled: false, widthP: 1.2)
                            .textCase(.uppercase)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, geo.safeAreaInsets.bottom > 0 ? geo.safeAreaInsets.bottom : 20)
                }
                .background(Color.white.ignoresSafeArea(edges: .bottom))
            }
            .ignoresSafeArea(edges: .bottom)
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("Review Booking")
    }
}

// MARK: - Subviews

struct SectionHeaderView: View {
    let title: String
    
    var body: some View {
        Text(title)
            .font(.system(size: 20, weight: .bold))
            .foregroundColor(Color(red: 0.1, green: 0.1, blue: 0.1))
            .padding(.horizontal, 20)
            .padding(.top, 24)
            .padding(.bottom, 12)
    }
}

struct DetailRowView: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .font(.system(size: 15, weight: .regular))
                .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55))
            Spacer()
            Text(value)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(Color(red: 0.1, green: 0.1, blue: 0.1))
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
    }
}

struct DividerLine: View {
    var body: some View {
        Rectangle()
            .fill(Color(red: 0.88, green: 0.88, blue: 0.88))
            .frame(height: 1)
            .padding(.horizontal, 20)
    }
}

struct DateTimeBadgeView: View {
    let dateTime: String
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "calendar")
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(Color(red: 0.10, green: 0.45, blue: 0.22))
            
            Text(dateTime)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(Color(red: 0.10, green: 0.45, blue: 0.22))
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color(red: 0.10, green: 0.45, blue: 0.22).opacity(0.12))
        )
    }
}

struct CourtTypeBadgeView: View {
    let type: String
    
    var body: some View {
        Text(type)
            .font(.system(size: 15, weight: .semibold))
            .foregroundColor(Color(red: 0.28, green: 0.35, blue: 0.78))
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color(red: 0.28, green: 0.35, blue: 0.78).opacity(0.12))
            )
    }
}

