//
//  ActivitiesView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 28/11/2025.
//

import SwiftUI

struct ActivitiesView: View {
    
    @State private var selectedTab: ActivityTab = .calendar
    
    var body: some View {
        VStack(spacing: 0) {
            ActivityTabBar(selectedTab: $selectedTab)
            
            TabView(selection: $selectedTab) {
                CalendarActivityView()
                    .tag(ActivityTab.calendar)
                
                MySportsActivityView()
                    .tag(ActivityTab.mySports)
                
                OtherSportsActivityView()
                    .tag(ActivityTab.otherSports)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
        }
    }
}

// MARK: - Tab Enum
enum ActivityTab: CaseIterable {
    case calendar, mySports, otherSports
    
    var title: String {
        switch self {
        case .calendar:    return "Calendar"
        case .mySports:    return "My Sports"
        case .otherSports: return "Other sports"
        }
    }
}

// MARK: - Custom Tab Bar
struct ActivityTabBar: View {
    
    @Binding var selectedTab: ActivityTab
    @Namespace private var underlineNS
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(ActivityTab.allCases, id: \.self) { tab in
                Button {
                    withAnimation(.spring(response: 0.2, dampingFraction: 2.0)) {
                        selectedTab = tab
                    }
                } label: {
                    VStack(spacing: 0) {
                        Text(tab.title)
                            .font(.system(size: 14, weight: selectedTab == tab ? .bold : .regular))
                            .foregroundColor(selectedTab == tab ? .white : Color.white.opacity(0.5))
                            .padding(.vertical, 12)
                        
                        // Underline indicator
                        if selectedTab == tab {
                            Color.white
                                .frame(width: 60, height: 5)
                                .clipShape(
                                    UnevenRoundedRectangle(
                                        topLeadingRadius: 10,
                                        bottomLeadingRadius: 0,
                                        bottomTrailingRadius: 0,
                                        topTrailingRadius: 10
                                    )
                                )
                            .matchedGeometryEffect(id: "underline", in: underlineNS)
                        } else {
                                Color.clear.frame(height: 2)
                            }
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
        .background(Color(red: 0/255, green: 60/255, blue: 37/255)) // dark green from screenshot
    }
}

// MARK: - Placeholder Tab Content Views
struct CalendarActivityView: View {
    var body: some View {
        GeometryReader { geo in
            VStack {
                Color(red: 0/255, green: 60/255, blue: 37/255)
                    .frame(width: geo.size.width, height: 60)
                
                
                ScrollView {
                    Text("Calendar Content")
                        .padding()
                }
            }
        }
    }
}

struct MySportsActivityView: View {
    var body: some View {
        GeometryReader { geo in
            VStack {
                Color(red: 0/255, green: 60/255, blue: 37/255)
                    .frame(width: geo.size.width, height: 60)
                
                ScrollView {
                    Text("My Sports Content")
                        .padding()
                }
            }
        }
    }
}

struct OtherSportsActivityView: View {
    var body: some View {
        GeometryReader { geo in
            VStack {
                Color(red: 0/255, green: 60/255, blue: 37/255)
                    .frame(width: geo.size.width, height: 60)
                
                ScrollView {
                    Text("Other Sports Content")
                        .padding()
                }
            }
        }
    }
}

#Preview {
    ZStack {
        //        Color(red: 0/255, green: 60/255, blue: 37/255).ignoresSafeArea()
        ActivitiesView()
    }
}
