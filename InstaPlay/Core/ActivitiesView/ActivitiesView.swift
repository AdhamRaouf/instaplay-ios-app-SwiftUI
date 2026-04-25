//
//  ActivitiesView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 28/11/2025.
//




//var activities: [ActivityByID] = [ActivityByID(id: 777,
//                                               startAt: "",
//                                               endAt: "",
//                                               activityType: "BOOKED",
//                                               location: ActivityByIDLocation(latitude: 123123.3123213,
//                                                                              longitude: 3123213.312321,
//                                                                              city: "alex",
//                                                                              district: "smoha",
//                                                                              distance: 12.21),
//                                               totalParticipants: 29,
//                                               skillLevel: SkillLevel(minimumSkillLevel: "good",
//                                                                      maximumSkillLevel: "good",
//                                                                      skillLevelRequired: true,
//                                                                      skillColor: "431",
//                                                                      percentage: 31.2),
//                                               isPublic: true,
//                                               host: Host(id: 777,
//                                                          firstName: "Adham",
//                                                          LastName: "Raouf",
//                                                          avatar: "",
//                                                          imageUrl: "",
//                                                          role: "Host",
//                                                          joinedAt: "",
//                                                          overallSkillLevel: "",
//                                                          skillColor: "423",
//                                                          percentage: 73.5),
//                                               totalJoinedParticipants: 9,
//                                               sport: ActivityByIDSport(id: 4,
//                                                                        name: "Football",
//                                                                        imageUrl: "Football"),
//                                               rateExpiryTime: "",
//                                               queries: [Queries(id: 3,
//                                                                 question: "",
//                                                                 answer: "",
//                                                                 sendBy: sendBy(id: 3,
//                                                                                firstName: "",
//                                                                                lastName: "",
//                                                                                avatar: "",
//                                                                                imageUrl: ""),
//                                                                 createdAt: "")],
//                                               status: status(id: 3,
//                                                              key: "",
//                                                              displayName: ""),
//                                               totalQueries: 43,
//                                               coach: coach(id: 312,
//                                                            firstName: "",
//                                                            lastName: "",
//                                                            email: "",
//                                                            phoneNumber: "",
//                                                            rating: 13.31,
//                                                            totalReviews: 321,
//                                                            bio: "",
//                                                            imageUrl: ""),
//                                               coachSession: coachSession(id: 32,
//                                                                          activity: 32,
//                                                                          coach: 32,
//                                                                          title: "",
//                                                                          description: "",
//                                                                          money: 321.312,
//                                                                          currency: "",
//                                                                          maxParticipant: 321,
//                                                                          currentParticipant: 312))]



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
    
    var activities: [ActivityByID] = [
        ActivityByID(id: 777,
                     startAt: "",
                     endAt: "",
                     activityType: "BOOKED",
                     location: ActivityByIDLocation(latitude: 123123.3123213,
                                                    longitude: 3123213.312321,
                                                    city: "alex",
                                                    district: "smoha",
                                                    distance: 12.21),
                     totalParticipants: 29,
                     skillLevel: SkillLevel(minimumSkillLevel: "good",
                                            maximumSkillLevel: "good",
                                            skillLevelRequired: true,
                                            skillColor: "431",
                                            percentage: 31.2),
                     isPublic: true,
                     host: Host(id: 777,
                                firstName: "Adham",
                                LastName: "Raouf",
                                avatar: "",
                                imageUrl: "",
                                role: "Host",
                                joinedAt: "",
                                overallSkillLevel: "",
                                skillColor: "423",
                                percentage: 73.5),
                     totalJoinedParticipants: 9,
                     sport: ActivityByIDSport(id: 4,
                                              name: "Football",
                                              imageUrl: "Football"),
                     rateExpiryTime: "",
                     queries: [Queries(id: 3,
                                       question: "",
                                       answer: "",
                                       sendBy: sendBy(id: 3,
                                                      firstName: "",
                                                      lastName: "",
                                                      avatar: "",
                                                      imageUrl: ""),
                                       createdAt: "")],
                     status: status(id: 3,
                                    key: "",
                                    displayName: ""),
                     totalQueries: 43,
                     coach: coach(id: 312,
                                  firstName: "",
                                  lastName: "",
                                  email: "",
                                  phoneNumber: "",
                                  rating: 13.31,
                                  totalReviews: 321,
                                  bio: "",
                                  imageUrl: ""),
                     coachSession: coachSession(id: 32,
                                                activity: 32,
                                                coach: 32,
                                                title: "",
                                                description: "",
                                                money: 321.312,
                                                currency: "",
                                                maxParticipant: 321,
                                                currentParticipant: 312)),
        ActivityByID(id: 888,
                     startAt: "",
                     endAt: "",
                     activityType: "BOOKED",
                     location: ActivityByIDLocation(latitude: 123123.3123213,
                                                    longitude: 3123213.312321,
                                                    city: "alex",
                                                    district: "smoha",
                                                    distance: 12.21),
                     totalParticipants: 29,
                     skillLevel: SkillLevel(minimumSkillLevel: "good",
                                            maximumSkillLevel: "good",
                                            skillLevelRequired: true,
                                            skillColor: "431",
                                            percentage: 31.2),
                     isPublic: true,
                     host: Host(id: 777,
                                firstName: "Adham",
                                LastName: "Raouf",
                                avatar: "",
                                imageUrl: "",
                                role: "Host",
                                joinedAt: "",
                                overallSkillLevel: "",
                                skillColor: "423",
                                percentage: 73.5),
                     totalJoinedParticipants: 9,
                     sport: ActivityByIDSport(id: 4,
                                              name: "Football",
                                              imageUrl: "Football"),
                     rateExpiryTime: "",
                     queries: [Queries(id: 3,
                                       question: "",
                                       answer: "",
                                       sendBy: sendBy(id: 3,
                                                      firstName: "",
                                                      lastName: "",
                                                      avatar: "",
                                                      imageUrl: ""),
                                       createdAt: "")],
                     status: status(id: 3,
                                    key: "",
                                    displayName: ""),
                     totalQueries: 43,
                     coach: coach(id: 312,
                                  firstName: "",
                                  lastName: "",
                                  email: "",
                                  phoneNumber: "",
                                  rating: 13.31,
                                  totalReviews: 321,
                                  bio: "",
                                  imageUrl: ""),
                     coachSession: coachSession(id: 32,
                                                activity: 32,
                                                coach: 32,
                                                title: "",
                                                description: "",
                                                money: 321.312,
                                                currency: "",
                                                maxParticipant: 321,
                                                currentParticipant: 312)),
        ActivityByID(id: 999,
                     startAt: "",
                     endAt: "",
                     activityType: "BOOKED",
                     location: ActivityByIDLocation(latitude: 123123.3123213,
                                                    longitude: 3123213.312321,
                                                    city: "alex",
                                                    district: "smoha",
                                                    distance: 12.21),
                     totalParticipants: 29,
                     skillLevel: SkillLevel(minimumSkillLevel: "good",
                                            maximumSkillLevel: "good",
                                            skillLevelRequired: true,
                                            skillColor: "431",
                                            percentage: 31.2),
                     isPublic: true,
                     host: Host(id: 777,
                                firstName: "Adham",
                                LastName: "Raouf",
                                avatar: "",
                                imageUrl: "",
                                role: "Host",
                                joinedAt: "",
                                overallSkillLevel: "",
                                skillColor: "423",
                                percentage: 73.5),
                     totalJoinedParticipants: 9,
                     sport: ActivityByIDSport(id: 4,
                                              name: "Football",
                                              imageUrl: "Football"),
                     rateExpiryTime: "",
                     queries: [Queries(id: 3,
                                       question: "",
                                       answer: "",
                                       sendBy: sendBy(id: 3,
                                                      firstName: "",
                                                      lastName: "",
                                                      avatar: "",
                                                      imageUrl: ""),
                                       createdAt: "")],
                     status: status(id: 3,
                                    key: "",
                                    displayName: ""),
                     totalQueries: 43,
                     coach: coach(id: 312,
                                  firstName: "",
                                  lastName: "",
                                  email: "",
                                  phoneNumber: "",
                                  rating: 13.31,
                                  totalReviews: 321,
                                  bio: "",
                                  imageUrl: ""),
                     coachSession: coachSession(id: 32,
                                                activity: 32,
                                                coach: 32,
                                                title: "",
                                                description: "",
                                                money: 321.312,
                                                currency: "",
                                                maxParticipant: 321,
                                                currentParticipant: 312))]
    
    var body: some View {
        GeometryReader { geo in
            VStack {
                Color(red: 0/255, green: 60/255, blue: 37/255)
                    .frame(width: geo.size.width, height: 60)
                
                
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(activities, id: \.id) { activity in
                            ActivityCard(activity: activity)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                }
            }
        }
    }
}

struct MySportsActivityView: View {
    var activities: [ActivityByID] = [
        ActivityByID(id: 777,
                     startAt: "",
                     endAt: "",
                     activityType: "BOOKED",
                     location: ActivityByIDLocation(latitude: 123123.3123213,
                                                    longitude: 3123213.312321,
                                                    city: "alex",
                                                    district: "smoha",
                                                    distance: 12.21),
                     totalParticipants: 29,
                     skillLevel: SkillLevel(minimumSkillLevel: "good",
                                            maximumSkillLevel: "good",
                                            skillLevelRequired: true,
                                            skillColor: "431",
                                            percentage: 31.2),
                     isPublic: true,
                     host: Host(id: 777,
                                firstName: "Adham",
                                LastName: "Raouf",
                                avatar: "",
                                imageUrl: "",
                                role: "Host",
                                joinedAt: "",
                                overallSkillLevel: "",
                                skillColor: "423",
                                percentage: 73.5),
                     totalJoinedParticipants: 9,
                     sport: ActivityByIDSport(id: 4,
                                              name: "Football",
                                              imageUrl: "Football"),
                     rateExpiryTime: "",
                     queries: [Queries(id: 3,
                                       question: "",
                                       answer: "",
                                       sendBy: sendBy(id: 3,
                                                      firstName: "",
                                                      lastName: "",
                                                      avatar: "",
                                                      imageUrl: ""),
                                       createdAt: "")],
                     status: status(id: 3,
                                    key: "",
                                    displayName: ""),
                     totalQueries: 43,
                     coach: coach(id: 312,
                                  firstName: "",
                                  lastName: "",
                                  email: "",
                                  phoneNumber: "",
                                  rating: 13.31,
                                  totalReviews: 321,
                                  bio: "",
                                  imageUrl: ""),
                     coachSession: coachSession(id: 32,
                                                activity: 32,
                                                coach: 32,
                                                title: "",
                                                description: "",
                                                money: 321.312,
                                                currency: "",
                                                maxParticipant: 321,
                                                currentParticipant: 312)),
        ActivityByID(id: 888,
                     startAt: "",
                     endAt: "",
                     activityType: "BOOKED",
                     location: ActivityByIDLocation(latitude: 123123.3123213,
                                                    longitude: 3123213.312321,
                                                    city: "alex",
                                                    district: "smoha",
                                                    distance: 12.21),
                     totalParticipants: 29,
                     skillLevel: SkillLevel(minimumSkillLevel: "good",
                                            maximumSkillLevel: "good",
                                            skillLevelRequired: true,
                                            skillColor: "431",
                                            percentage: 31.2),
                     isPublic: true,
                     host: Host(id: 777,
                                firstName: "Adham",
                                LastName: "Raouf",
                                avatar: "",
                                imageUrl: "",
                                role: "Host",
                                joinedAt: "",
                                overallSkillLevel: "",
                                skillColor: "423",
                                percentage: 73.5),
                     totalJoinedParticipants: 9,
                     sport: ActivityByIDSport(id: 4,
                                              name: "Football",
                                              imageUrl: "Football"),
                     rateExpiryTime: "",
                     queries: [Queries(id: 3,
                                       question: "",
                                       answer: "",
                                       sendBy: sendBy(id: 3,
                                                      firstName: "",
                                                      lastName: "",
                                                      avatar: "",
                                                      imageUrl: ""),
                                       createdAt: "")],
                     status: status(id: 3,
                                    key: "",
                                    displayName: ""),
                     totalQueries: 43,
                     coach: coach(id: 312,
                                  firstName: "",
                                  lastName: "",
                                  email: "",
                                  phoneNumber: "",
                                  rating: 13.31,
                                  totalReviews: 321,
                                  bio: "",
                                  imageUrl: ""),
                     coachSession: coachSession(id: 32,
                                                activity: 32,
                                                coach: 32,
                                                title: "",
                                                description: "",
                                                money: 321.312,
                                                currency: "",
                                                maxParticipant: 321,
                                                currentParticipant: 312)),
        ActivityByID(id: 999,
                     startAt: "",
                     endAt: "",
                     activityType: "BOOKED",
                     location: ActivityByIDLocation(latitude: 123123.3123213,
                                                    longitude: 3123213.312321,
                                                    city: "alex",
                                                    district: "smoha",
                                                    distance: 12.21),
                     totalParticipants: 29,
                     skillLevel: SkillLevel(minimumSkillLevel: "good",
                                            maximumSkillLevel: "good",
                                            skillLevelRequired: true,
                                            skillColor: "431",
                                            percentage: 31.2),
                     isPublic: true,
                     host: Host(id: 777,
                                firstName: "Adham",
                                LastName: "Raouf",
                                avatar: "",
                                imageUrl: "",
                                role: "Host",
                                joinedAt: "",
                                overallSkillLevel: "",
                                skillColor: "423",
                                percentage: 73.5),
                     totalJoinedParticipants: 9,
                     sport: ActivityByIDSport(id: 4,
                                              name: "Football",
                                              imageUrl: "Football"),
                     rateExpiryTime: "",
                     queries: [Queries(id: 3,
                                       question: "",
                                       answer: "",
                                       sendBy: sendBy(id: 3,
                                                      firstName: "",
                                                      lastName: "",
                                                      avatar: "",
                                                      imageUrl: ""),
                                       createdAt: "")],
                     status: status(id: 3,
                                    key: "",
                                    displayName: ""),
                     totalQueries: 43,
                     coach: coach(id: 312,
                                  firstName: "",
                                  lastName: "",
                                  email: "",
                                  phoneNumber: "",
                                  rating: 13.31,
                                  totalReviews: 321,
                                  bio: "",
                                  imageUrl: ""),
                     coachSession: coachSession(id: 32,
                                                activity: 32,
                                                coach: 32,
                                                title: "",
                                                description: "",
                                                money: 321.312,
                                                currency: "",
                                                maxParticipant: 321,
                                                currentParticipant: 312))]
    
    var body: some View {
        GeometryReader { geo in
            VStack {
                Color(red: 0/255, green: 60/255, blue: 37/255)
                    .frame(width: geo.size.width, height: 60)
                
                
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(activities, id: \.id) { activity in
                            ActivityCard(activity: activity)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                }
            }
        }
    }
}

struct OtherSportsActivityView: View {
    var activities: [ActivityByID] = [
        ActivityByID(id: 777,
                     startAt: "",
                     endAt: "",
                     activityType: "BOOKED",
                     location: ActivityByIDLocation(latitude: 123123.3123213,
                                                    longitude: 3123213.312321,
                                                    city: "alex",
                                                    district: "smoha",
                                                    distance: 12.21),
                     totalParticipants: 29,
                     skillLevel: SkillLevel(minimumSkillLevel: "good",
                                            maximumSkillLevel: "good",
                                            skillLevelRequired: true,
                                            skillColor: "431",
                                            percentage: 31.2),
                     isPublic: true,
                     host: Host(id: 777,
                                firstName: "Adham",
                                LastName: "Raouf",
                                avatar: "",
                                imageUrl: "",
                                role: "Host",
                                joinedAt: "",
                                overallSkillLevel: "",
                                skillColor: "423",
                                percentage: 73.5),
                     totalJoinedParticipants: 9,
                     sport: ActivityByIDSport(id: 4,
                                              name: "Football",
                                              imageUrl: "Football"),
                     rateExpiryTime: "",
                     queries: [Queries(id: 3,
                                       question: "",
                                       answer: "",
                                       sendBy: sendBy(id: 3,
                                                      firstName: "",
                                                      lastName: "",
                                                      avatar: "",
                                                      imageUrl: ""),
                                       createdAt: "")],
                     status: status(id: 3,
                                    key: "",
                                    displayName: ""),
                     totalQueries: 43,
                     coach: coach(id: 312,
                                  firstName: "",
                                  lastName: "",
                                  email: "",
                                  phoneNumber: "",
                                  rating: 13.31,
                                  totalReviews: 321,
                                  bio: "",
                                  imageUrl: ""),
                     coachSession: coachSession(id: 32,
                                                activity: 32,
                                                coach: 32,
                                                title: "",
                                                description: "",
                                                money: 321.312,
                                                currency: "",
                                                maxParticipant: 321,
                                                currentParticipant: 312)),
        ActivityByID(id: 888,
                     startAt: "",
                     endAt: "",
                     activityType: "BOOKED",
                     location: ActivityByIDLocation(latitude: 123123.3123213,
                                                    longitude: 3123213.312321,
                                                    city: "alex",
                                                    district: "smoha",
                                                    distance: 12.21),
                     totalParticipants: 29,
                     skillLevel: SkillLevel(minimumSkillLevel: "good",
                                            maximumSkillLevel: "good",
                                            skillLevelRequired: true,
                                            skillColor: "431",
                                            percentage: 31.2),
                     isPublic: true,
                     host: Host(id: 777,
                                firstName: "Adham",
                                LastName: "Raouf",
                                avatar: "",
                                imageUrl: "",
                                role: "Host",
                                joinedAt: "",
                                overallSkillLevel: "",
                                skillColor: "423",
                                percentage: 73.5),
                     totalJoinedParticipants: 9,
                     sport: ActivityByIDSport(id: 4,
                                              name: "Football",
                                              imageUrl: "Football"),
                     rateExpiryTime: "",
                     queries: [Queries(id: 3,
                                       question: "",
                                       answer: "",
                                       sendBy: sendBy(id: 3,
                                                      firstName: "",
                                                      lastName: "",
                                                      avatar: "",
                                                      imageUrl: ""),
                                       createdAt: "")],
                     status: status(id: 3,
                                    key: "",
                                    displayName: ""),
                     totalQueries: 43,
                     coach: coach(id: 312,
                                  firstName: "",
                                  lastName: "",
                                  email: "",
                                  phoneNumber: "",
                                  rating: 13.31,
                                  totalReviews: 321,
                                  bio: "",
                                  imageUrl: ""),
                     coachSession: coachSession(id: 32,
                                                activity: 32,
                                                coach: 32,
                                                title: "",
                                                description: "",
                                                money: 321.312,
                                                currency: "",
                                                maxParticipant: 321,
                                                currentParticipant: 312)),
        ActivityByID(id: 999,
                     startAt: "",
                     endAt: "",
                     activityType: "BOOKED",
                     location: ActivityByIDLocation(latitude: 123123.3123213,
                                                    longitude: 3123213.312321,
                                                    city: "alex",
                                                    district: "smoha",
                                                    distance: 12.21),
                     totalParticipants: 29,
                     skillLevel: SkillLevel(minimumSkillLevel: "good",
                                            maximumSkillLevel: "good",
                                            skillLevelRequired: true,
                                            skillColor: "431",
                                            percentage: 31.2),
                     isPublic: true,
                     host: Host(id: 777,
                                firstName: "Adham",
                                LastName: "Raouf",
                                avatar: "",
                                imageUrl: "",
                                role: "Host",
                                joinedAt: "",
                                overallSkillLevel: "",
                                skillColor: "423",
                                percentage: 73.5),
                     totalJoinedParticipants: 9,
                     sport: ActivityByIDSport(id: 4,
                                              name: "Football",
                                              imageUrl: "Football"),
                     rateExpiryTime: "",
                     queries: [Queries(id: 3,
                                       question: "",
                                       answer: "",
                                       sendBy: sendBy(id: 3,
                                                      firstName: "",
                                                      lastName: "",
                                                      avatar: "",
                                                      imageUrl: ""),
                                       createdAt: "")],
                     status: status(id: 3,
                                    key: "",
                                    displayName: ""),
                     totalQueries: 43,
                     coach: coach(id: 312,
                                  firstName: "",
                                  lastName: "",
                                  email: "",
                                  phoneNumber: "",
                                  rating: 13.31,
                                  totalReviews: 321,
                                  bio: "",
                                  imageUrl: ""),
                     coachSession: coachSession(id: 32,
                                                activity: 32,
                                                coach: 32,
                                                title: "",
                                                description: "",
                                                money: 321.312,
                                                currency: "",
                                                maxParticipant: 321,
                                                currentParticipant: 312))]
    
    var body: some View {
        GeometryReader { geo in
            VStack {
                Color(red: 0/255, green: 60/255, blue: 37/255)
                    .frame(width: geo.size.width, height: 60)
                
                
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(activities, id: \.id) { activity in
                            ActivityCard(activity: activity)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                }
            }
        }
    }

}

#Preview {
    ZStack {
        ActivitiesView()
    }
}




import SwiftUI

// MARK: - Activity Card
struct ActivityCard: View {
    let activity: ActivityByID
    
    // MARK: Derived helpers
    private var formattedDate: String {
        let iso = ISO8601DateFormatter()
        iso.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        guard let date = iso.date(from: activity.startAt) else { return activity.startAt }
        let f = DateFormatter()
        f.dateFormat = "d MMM, h:mm a"
        return f.string(from: date)
    }
    
    private var distanceText: String {
        let d = activity.location.distance
        return d >= 1000
        ? String(format: "%.2f km", d / 1000)
        : String(format: "%.2f m", d)
    }
    
    private var hostInitials: String {
        guard let host = activity.host else { return "?" }
        let f = String(host.firstName.prefix(1)).uppercased()
        let l = String(host.LastName.prefix(1)).uppercased()
        return f + l
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            // ── Row 1: avatars + going count + badge ──────────────────
            HStack(alignment: .center, spacing: 0) {
                ZStack(alignment: .leading) {
                    // Sport image (back)
                    AsyncImage(url: URL(string: activity.sport.imageUrl ?? "")) { phase in
                        if let img = phase.image {
                            img.resizable().scaledToFill()
                        } else {
                            Circle().fill(Color.gray.opacity(0.3))
                        }
                    }
                    .frame(width: 36, height: 36)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
                    .offset(x: 20)
                    
                    // Host avatar (front)
                    AsyncImage(url: URL(string: activity.host?.imageUrl ?? "")) { phase in
                        if let img = phase.image {
                            img.resizable().scaledToFill()
                        } else {
                            Circle().fill(Color.gray.opacity(0.4))
                                .overlay(
                                    Text(hostInitials)
                                        .font(.system(size: 12, weight: .semibold))
                                        .foregroundColor(.white)
                                )
                        }
                    }
                    .frame(width: 44, height: 44)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
                }
                .frame(width: 64, height: 44) // enough space for both circles
                
                Text("· \(activity.totalJoinedParticipants) Going")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.primary)
                    .padding(.leading, 8)
                
                Spacer()
                
                // Activity type badge
                Text(activity.activityType.uppercased())
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color(red: 0/255, green: 120/255, blue: 74/255))
                    .cornerRadius(6)
            }
            
            // ── Row 2: Host name + HOST pill ──────────────────────────
            if let host = activity.host {
                HStack(spacing: 6) {
                    Text("\(host.firstName) \(host.LastName)")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.primary)
                    
                    Text("HOST")
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundColor(Color(red: 0/255, green: 120/255, blue: 74/255))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color(red: 0/255, green: 120/255, blue: 74/255), lineWidth: 1)
                        )
                }
            }
            
            // ── Row 3: Date & time ────────────────────────────────────
            HStack(spacing: 6) {
                Image(systemName: "clock")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                Text(formattedDate)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.primary)
            }
            
            // ── Row 4: Location ───────────────────────────────────────
            HStack(spacing: 6) {
                Image(systemName: "mappin.circle")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                Text("\(activity.location.city) | \(activity.location.district) | \(distanceText)")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }
            
            // ── Row 5: Skill level + participants ─────────────────────
            HStack(spacing: 8) {
                // Skill level badge (sport icon placeholder)
                if activity.sport.imageUrl != nil {
                    Image(systemName: "figure.run.circle")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                } else {
                    Image(systemName: "person.2")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }
                
                // Skill pill
                Text("\(activity.skillLevel.minimumSkillLevel.capitalized) +")
                    .font(.system(size: 12))
                    .foregroundColor(.primary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                    )
                
                // Participant initials dark pill
                Text("MH")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.black)
                    .clipShape(Capsule())
            }
        }
        .padding(16)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.18), radius: 15, x: 0, y: 5)
    }
}


struct ActivityByID: Codable {
    let id: Int
    let startAt: String
    let endAt: String?
    let activityType: String
    let location: ActivityByIDLocation
    let totalParticipants: Int
    let skillLevel: SkillLevel
    let isPublic: Bool
    let host: Host?
    let totalJoinedParticipants: Int
    let sport: ActivityByIDSport
    let rateExpiryTime: String?
    let queries: [Queries]
    let status: status
    let totalQueries: Int
    let coach: coach?
    let coachSession: coachSession?
}

struct ActivityByIDLocation: Codable {
    let latitude: Double
    let longitude: Double
    let city: String
    let district: String
    let distance: Double
}

struct SkillLevel: Codable {
    let minimumSkillLevel: String
    let maximumSkillLevel: String
    let skillLevelRequired: Bool
    let skillColor: String?
    let percentage: Double
}

struct Host: Codable {
    let id: Int
    let firstName: String
    let LastName: String
    let avatar: String?
    let imageUrl: String?
    let role: String
    let joinedAt: String
    let overallSkillLevel: String
    let skillColor: String?
    let percentage: Float
}

struct ActivityByIDSport: Codable {
    let id: Int
    let name: String
    let imageUrl: String?
}

struct Queries: Codable {
    let id: Int
    let question: String
    let answer: String?
    let sendBy: sendBy
    let createdAt: String
}

struct sendBy: Codable {
    let id: Int
    let firstName: String
    let lastName: String
    let avatar: String?
    let imageUrl: String?
}

struct status: Codable {
    let id: Int
    let key: String
    let displayName: String
}

struct coach: Codable {
    let id : Int
    let firstName : String
    let lastName : String
    let email : String
    let phoneNumber : String
    let rating : Double
    let totalReviews : Int
    let bio : String
    let imageUrl : String
}

struct coachSession: Codable {
    let id : Int
    let activity : Int
    let coach : Int
    let title : String
    let description : String
    let money : Double
    let currency: String
    let maxParticipant: Int
    let currentParticipant: Int
}

