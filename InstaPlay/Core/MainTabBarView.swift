//
//  MainTabBarView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 28/11/2025.
//

import SwiftUI


struct MainNavBarView: View {
    
    
    let onBellTap: () -> Void
    let onLocationTap: () -> Void
    let selectedTab: AppTab
    
    private var isActivities: Bool { selectedTab == .activities }
    
    
    @ObservedObject var router: AppCoordinator
    
    var body: some View {
        VStack(spacing: 0) {
            
            HStack {
                
                // LEFT SECTION
                Button {
                    onLocationTap()
                } label: {
                    HStack(spacing: 6) {
                        Image("mappin")
                            .renderingMode(.template)
                            .foregroundColor(isActivities ? .white : Color(red: 0/255, green: 120/255, blue: 74/255))
                        
                        Text(router.selectedLocation ?? "Select Location")
                            .lineLimit(1)
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(isActivities ? .white : Color(red: 18/255, green: 52/255, blue: 38/255))
                        
                        Image(systemName: "chevron.down")
                            .foregroundColor(isActivities ? .white.opacity(0.7) : .gray)
                    }
                }
                
                Spacer()
                
                // RIGHT SECTION
                HStack(spacing: 12) {
                    
                    HStack(spacing: 6) {
                        Image("placeholder")
                            .resizable()
                            .frame(width: 20, height: 20)
                        Text("30")
                            .font(.system(size: 14, weight: .semibold))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(isActivities ? Color(constants.customGreenColor) : Color(red: 0/255, green: 120/255, blue: 74/255))
                    .clipShape(Capsule())
                    
                    Button {
                        onBellTap()
                        
                    } label: {
                        Image("bell")
                            .renderingMode(.template)
                            .foregroundColor(isActivities ? .white : Color(red: 0/255, green: 120/255, blue: 74/255))
                    }
                    
                    
                    
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 12)
            .background(
                isActivities
                ? Color(red: 0/255, green: 60/255, blue: 37/255)  // dark green
                : Color.white
            )
            .background(.white)
            
        }
        
    }
    
}


struct WithMainNavBar<Content: View>: View {
    
    let content: Content
    let onBellTap: () -> Void
    let onLocationTap: () -> Void
    let router: AppCoordinator
    let selectedTab: AppTab  // ADD THIS

    init(
        router: AppCoordinator,
        selectedTab: AppTab,  // ADD THIS
        @ViewBuilder content: () -> Content,
        onBellTap: @escaping () -> Void,
        onLocationTap: @escaping () -> Void
    ) {
        self.router = router
        self.selectedTab = selectedTab  // ADD THIS
        self.content = content()
        self.onBellTap = onBellTap
        self.onLocationTap = onLocationTap
    }
    
    var body: some View {
        VStack(spacing: 0) {
            MainNavBarView(onBellTap: onBellTap, onLocationTap: onLocationTap, selectedTab: selectedTab, router: router)
            content
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .background(Color.white)
    }
}







struct MainTabBarView: View {
    
    @State private var selectedTab: AppTab = .activities
    @ObservedObject var router: AppCoordinator
    
    // Navigation state for each tab that needs it
    @State private var homePath = NavigationPath()
    @State private var bookingPath = NavigationPath()
    @State private var roundPath = NavigationPath()
    @State private var activitiesPath = NavigationPath()
    @State private var morePath = NavigationPath()

    // Location sheet
    @State private var showLocationSheet = false
    
    var body: some View {
        TabView(selection: $selectedTab) {
            
            // HOME
            NavigationStack(path: $homePath) {
                WithMainNavBar(router: router, selectedTab: selectedTab) {
                    HomeView()
                } onBellTap: {
                    homePath.append("notifications")
                } onLocationTap: {
                    showLocationSheet = true
                }
                .navigationDestination(for: String.self) { route in
                    if route == "notifications" { NotificationView() }
                }
            }
            .tabItem {
                Label {
                    Text("Home")
                } icon: {
                    Image("Home")
                        .renderingMode(.template)
                }
            }
            .tag(AppTab.home)
            
            // BOOKING
            NavigationStack(path: $bookingPath) {
                WithMainNavBar(router: router, selectedTab: selectedTab) {
                    BookingView(bookingPath: $bookingPath)
                } onBellTap: {
                    bookingPath.append("notifications")
                } onLocationTap: {
                    showLocationSheet = true
                }
                .navigationDestination(for: String.self) { route in
                    if route == "notifications" { NotificationView() }
                }
                .navigationDestination(for: BookingRoute.self) { route in
                    switch route {
                    case .venueDetails(let venue):
                        VenueDetailsView(venue: venue, bookingPath: $bookingPath)
                    case .bookingRate(let venue):
                        VenueBookingRate(venue: venue, bookingPath: $bookingPath)
                    case .selectDate(let venue):
                        SelectBookingDateView(bookingPath: $bookingPath, venue: venue)
                    case .reviewBooking(let venue):
                        ReviewBookingView(bookingPath: $bookingPath, selectedTab: $selectedTab, venue: venue)
                    }
                }
            }
            .tabItem {
                Label {
                    Text("Booking")
                } icon: {
                    Image("Calendar")
                        .renderingMode(.template)
                }
            }
            .tag(AppTab.booking)
            
            // ROUND
            NavigationStack(path: $roundPath) {
                WithMainNavBar(router: router, selectedTab: selectedTab) {
                    RoundView()
                } onBellTap: {
                    roundPath.append("notifications")
                } onLocationTap: {
                    showLocationSheet = true
                }
                .navigationDestination(for: String.self) { route in
                    if route == "notifications" { NotificationView() }
                }
            }
            .tabItem {
                Label {
                    Text("Round")
                } icon: {
                    Image("boxing")
                        .renderingMode(.template)
                }
            }
            .tag(AppTab.round)
            
            // ACTIVITIES
            NavigationStack(path: $activitiesPath) {
                WithMainNavBar(router: router, selectedTab: selectedTab) {
                    ActivitiesView()
                } onBellTap: {
                    activitiesPath.append("notifications")
                } onLocationTap: {
                    showLocationSheet = true
                }
                .navigationDestination(for: String.self) { route in
                    if route == "notifications" { NotificationView() }
                }
            }
            .tabItem {
                Label {
                    Text("Activities")
                } icon: {
                    Image("Football")
                        .renderingMode(.template)
                }
            }
            .tag(AppTab.activities)
            
            // MORE — no nav bar
            NavigationStack(path: $morePath) {
                MoreView()
            }
            .tabItem {
                Label {
                    Text("More")
                } icon: {
                    Image("menu")
                        .renderingMode(.template)
                }
            }
            .tag(AppTab.more)
        }
        .tint(Color(hex: "#00784A"))
        // Location sheet — shared across all tabs
        .sheet(isPresented: $showLocationSheet) {
            SetLocationView(router: router, isSaveButtonHidden: true)
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
        .onAppear {
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            
            let unselected = appearance.stackedLayoutAppearance.normal
            unselected.iconColor = .systemGray
            unselected.titleTextAttributes = [.foregroundColor: UIColor.systemGray]
            
            let selected = appearance.stackedLayoutAppearance.selected
            selected.iconColor = UIColor(Color(hex: "#00784A"))
            selected.titleTextAttributes = [
                .foregroundColor: UIColor(Color(hex: "#00784A")),
                .font: UIFont.systemFont(ofSize: 10, weight: .bold)
            ]
            
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
    }
}



// MARK: - Tab enum
enum AppTab { case home, booking, round, activities, more }





struct NotificationView: View {
    
    var body: some View {
        VStack {
            Text("Notifications")
                .font(.largeTitle)
                .bold()
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("Notifications")
        .toolbar(.hidden, for: .tabBar)
    }
    
}



enum BookingRoute: Hashable {
    case venueDetails(Venue)
    case bookingRate(Venue)
    case selectDate(Venue)
    case reviewBooking(Venue)
}
