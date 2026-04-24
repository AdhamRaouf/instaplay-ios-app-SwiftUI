//
//  PriceRulesView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 12/04/2026.
//

//import SwiftUI
//
//struct PriceRulesView: View {
//    var body: some View {
//        GeometryReader { geo in
//            VStack {
//                
//                
//                
//            }
//        }
//        .navigationBarTitleDisplayMode(.automatic)
//        .navigationTitle("Price Rules")
//    }
//}
//
//#Preview {
//    PriceRulesView()
//}
//
//
//
//struct PriceRulesData {
//    var startDay: String
//    var endDay: String?
//    var PriceForTime: [PriceRulesTime]
//
//    
//}
//
//
//struct PriceRulesTime {
//    var startTime: String
//    var endTime: String
//    var price: Int
//}
//

import SwiftUI

struct PriceRulesView: View {
    
    let priceRules: [PriceRulesData] = [
        PriceRulesData(
            startDay: "Monday",
            endDay: "Thursday",
            PriceForTime: [
                PriceRulesTime(startTime: "12Am", endTime: "9Am", price: 150),
                PriceRulesTime(startTime: "9Am", endTime: "5pm", price: 250),
                PriceRulesTime(startTime: "5pm", endTime: "12Am", price: 150)
            ]
        ),
        PriceRulesData(
            startDay: "Friday",
            endDay: nil,
            PriceForTime: [
                PriceRulesTime(startTime: "12Am", endTime: "9Am", price: 520),
                PriceRulesTime(startTime: "9Am", endTime: "5pm", price: 400),
                PriceRulesTime(startTime: "5pm", endTime: "12Am", price: 480)
            ]
        ),
        PriceRulesData(
            startDay: "Saturday",
            endDay: nil,
            PriceForTime: [
                PriceRulesTime(startTime: "12Am", endTime: "9Am", price: 520),
                PriceRulesTime(startTime: "9Am", endTime: "5pm", price: 400),
                PriceRulesTime(startTime: "5pm", endTime: "12Am", price: 480)
            ]
        )
    ]
    
    var body: some View {
            ScrollView {
                VStack(alignment: .leading, spacing: 32) {
                    ForEach(priceRules, id: \.startDay) { rule in
                        PriceRulesSectionView(rule: rule)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 24)
            }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("Price Rules")

    }
}

// MARK: - Section View

struct PriceRulesSectionView: View {
    let rule: PriceRulesData
    
    var sectionTitle: String {
        if let endDay = rule.endDay {
            return "\(rule.startDay)- \(endDay)"
        }
        return rule.startDay
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(sectionTitle)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(Color(red: 0.13, green: 0.18, blue: 0.13))
                .padding(.bottom, 12)
            
            VStack(spacing: 0) {
                ForEach(Array(rule.PriceForTime.enumerated()), id: \.offset) { index, timeSlot in
                    PriceRulesRowView(timeSlot: timeSlot)
                    
                    if index < rule.PriceForTime.count - 1 {
                        Divider()
                            .foregroundColor(Color.gray.opacity(0.3))
                    }
                }
            }
            
            // Bottom divider after last section row
            Divider()
                .foregroundColor(Color.gray.opacity(0.3))
        }
    }
}

// MARK: - Row View

struct PriceRulesRowView: View {
    let timeSlot: PriceRulesTime
    
    var timeLabel: String {
        "\(timeSlot.startTime)- \(timeSlot.endTime)"
    }
    
    var priceLabel: String {
        "EGP \(timeSlot.price)/H"
    }
    
    var body: some View {
        HStack {
            Text(timeLabel)
                .font(.system(size: 16, weight: .regular))
                .foregroundColor(Color(red: 0.25, green: 0.25, blue: 0.25))
            
            Spacer()
            
            Text(priceLabel)
                .font(.system(size: 16, weight: .regular))
                .foregroundColor(Color(red: 0.35, green: 0.35, blue: 0.35))
        }
        .padding(.vertical, 18)
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        PriceRulesView()
    }
}

// MARK: - Data Models

struct PriceRulesData {
    var startDay: String
    var endDay: String?
    var PriceForTime: [PriceRulesTime]
}

struct PriceRulesTime {
    var startTime: String
    var endTime: String
    var price: Int
}
