//
//  HomeView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 28/11/2025.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        GeometryReader { geo in
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // 1
                    StartPlayingView(geo: geo)
                    // 2
                    CoachingSessionsView(geo: geo, image: "Coaching", title: "Coaching Sessions", subTitle: "Join  our recommend Coaching sessions", isSplited: false, isCircle: false)
                        .contentShape(RoundedRectangle(cornerRadius: 16))
                        .onTapGesture {
                            print("Coaching")
                        }
                    
                    HStack(spacing: 20) {
                        playAndBookCardView(geo: geo, imageName: "PlayImage", name: "Play", description: "Find players and join their activities", ishiden: true, numberOfVenues: 0)
                            .contentShape(RoundedRectangle(cornerRadius: 16))
                            .onTapGesture {
                                print("Play")
                            }
                        
                        playAndBookCardView(geo: geo, imageName: "BookImage", name: "Book", description: "Book your slots in venues nearby", ishiden: false, numberOfVenues: 138)
                            .contentShape(RoundedRectangle(cornerRadius: 16))
                            .onTapGesture {
                                print("Book")
                            }
                        
                    }
                    .padding(.horizontal, 16)
                    
                    
                    // 4
                    HStack(spacing: 20) {
                        
                        CoachingSessionsView(geo: geo, image: "teamicon", title: "Teams", subTitle: "Manage Teams", isSplited: true, isCircle: false)
                            .contentShape(RoundedRectangle(cornerRadius: 16))
                            .onTapGesture {
                                print("Teams")
                            }
                        
                        
                        CoachingSessionsView(geo: geo, image: "FriendsAndTeams", title: "Playpals", subTitle: "Manage player", isSplited: true, isCircle: false)
                            .contentShape(RoundedRectangle(cornerRadius: 16))
                            .onTapGesture {
                                print("Playpals")
                            }
                        
                    }
                    .padding(.horizontal, 16)
                    
                    // 5
                    CoachingSessionsView(geo: geo, image: "gift", title: "Refer a sport insuthiate", subTitle: "Earn 60 pro points by inviting your friend", isSplited: false, isCircle: true)
                        .contentShape(RoundedRectangle(cornerRadius: 16))
                        .onTapGesture {
                            print("gift")
                        }
                    
                    
                    Text("InstaPlay")
                        .foregroundStyle(.white)
                        .font(.system(size: 20, weight: .bold))
                        .padding()
                        .background(Color(constants.customGreenColor))
                        .padding(.vertical, 5)
                    
                    Text("Your Sports Community App")
                        .padding(.vertical, 5)
                        .foregroundStyle(Color(.systemGray))
                        .bold()
                    
                    
                    HStack(spacing: 8) {
                        
                        Link("Privacy Policy", destination: URL(string: "https://yourdomain.com/privacy")!)
                            .underline()
                            .foregroundColor(Color(constants.customGreenColor))
                        
                        Text("•")
                            .foregroundColor(.black)
                            .font(.system(size: 20, weight: .bold))
                        
                        Link("Terms of Service", destination: URL(string: "https://yourdomain.com/terms")!)
                            .underline()
                            .foregroundColor(Color(constants.customGreenColor))
                        
                        Text("•")
                            .foregroundColor(.black)
                            .font(.system(size: 20, weight: .bold))
                        
                        Link("FAQs", destination: URL(string: "https://yourdomain.com/faqs")!)
                            .underline()
                            .foregroundColor(Color(constants.customGreenColor))
                    }
                    .font(.system(size: 18, weight: .medium))
                    
                    .padding(.vertical, 5)
                    
                    Text("V0.0.1")
                        .tracking(2)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(Color(.systemGray))
                        .padding(.vertical, 5)
                    
                    
                    Image("HomeImage 1")
                        .resizable()
                        .frame(width: 330, height: 200)
                    
                    
                }
                .frame(maxWidth: .infinity)
            }
        }
    }
}




#Preview {
    HomeView()
}













