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

                // 1
                StartPlayingView(geo: geo)
                // 2
                CoachingSessionsView(geo: geo, image: "Coaching", title: "Coaching Sessions", subTitle: "Join  our recommend Coaching sessions", isSplited: false, isCircle: false)
                HStack(spacing: 20) {
                    playAndBookCardView(geo: geo, imageName: "PlayImage", name: "Play", description: "Find players and join their activities", ishiden: true, numberOfVenues: 0)

                    playAndBookCardView(geo: geo, imageName: "BookImage", name: "Book", description: "Book your slots in venues nearby", ishiden: false, numberOfVenues: 138)
                }

                
                // 4
                HStack(spacing: 20) {
                    
                    CoachingSessionsView(geo: geo, image: "teamicon", title: "Teams", subTitle: "Manage Teams", isSplited: true, isCircle: false)
                   
                    CoachingSessionsView(geo: geo, image: "FriendsAndTeams", title: "Playpals", subTitle: "Manage player", isSplited: true, isCircle: false)
                }
                
                
                // 5
                CoachingSessionsView(geo: geo, image: "gift", title: "Refer a sport insuthiate", subTitle: "Earn 60 pro points by inviting your friend", isSplited: false, isCircle: true)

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
//                    .tracking(2)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(Color(.systemGray))
                    .padding(.vertical, 5)

                
                Image("HomeImage 1")
                    .resizable()
                    .frame(width: 330, height: 200)
                
                
            }
            
            .frame(width: geo.size.width, height: geo.size.height - 10)
        }
    }
}




#Preview {
    HomeView()
}






struct StartPlayingView: View {
    
    var geo: GeometryProxy
    
    var body: some View {
        ZStack {
            VStack(spacing: 16) {
                HStack {
                    Text("START PLAYING!")
                        .font(.system(size: 15, weight: .medium))
                        .padding(.vertical, 10)
                        .padding(.horizontal, 12)
                        .background(Color(.systemGray5))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .foregroundStyle(Color(.gray))
                    Spacer()
                }
                .padding(.horizontal)
                
                
                HStack {
                    Text("Create Game")
                        .font(.system(size: 18, weight: .medium))
                    Spacer()
                    
                    
                    
                    Button {
                        
                    } label: {
                        Text("CREATE")
                            .font(.system(size: 14, weight: .medium))
                            .tracking(2)
                            .foregroundColor(Color(red: 0.0, green: 0.2, blue: 0.15))
                            .frame(width: 90)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color(.white))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.gray.opacity(0.6), lineWidth: 1)
                            )
                            // 👇 First soft wide shadow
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
                .padding(.leading, 30)
                .padding(.trailing, 20)
                
                
                HStack() {
                    Text("No upcoming games in your calendar")
                        .padding(.horizontal, 30)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(.lightGray))
                    Spacer()
                }
                
                Color(Color(.systemGray3))
                    .frame(height: 1)
                    .padding(.horizontal, 30)
                
                
                Button {
                    
                } label: {
                    Text("View My Calendar")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.black) // dark green
                        .underline()
                }
                
                
                
                
            }
        }
        .frame(width: geo.size.width / 1.12, height: 210)
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.3), lineWidth: 0)
        )
        // 👇 First soft wide shadow
        .shadow(color: Color.black.opacity(0.18), radius: 15, x: 0, y: 5)
        .padding(.horizontal, 16)
        .padding(.top, 16)
        
    }
}




struct CoachingSessionsView: View {
    var geo: GeometryProxy
    var image: String
    var title: String
    var subTitle: String
    var isSplited: Bool
    var isCircle: Bool
    var body: some View {
        ZStack {
            HStack() {
                ZStack {
                    if isCircle {
                        Color(Color(.systemGray5))
                            .frame(width: geo.size.width / 8, height: geo.size.height)
                            .clipShape(Circle())
                            .padding(.leading)
                    } else {
                        Color(Color(.systemGray5))
                            .frame(width: geo.size.width / 5.9, height: geo.size.height)

                    }
                    
                    if isCircle {
                        
                        if image == "gift" {
                            Image(image)
                                .resizable()
                                .frame(width: 30, height: 30)
                                .padding(.leading)

                        } else {
                            Image(image)
                                .renderingMode(.template)
                                .resizable()
                                .frame(width: 40, height: 40)

                        }
                        

                        

                    } else {
                    
                            Image(image)
                                .renderingMode(.template)
                                .resizable()
                                .frame(width: 40, height: 40)

                        
                    }

                }
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 10) {
                    Text(title)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(Color(.black))

                    
                    if image == "gift" {
                        Text("Earn \(Text("60 pro points").foregroundColor(Color(constants.customGreenColor))) by inviting your friend")
                            .font(.system(size: 15, weight: .medium))
                            .foregroundColor(.gray)
                    } else {
                        Text(subTitle)
                            .font(.system(size: 15, weight: .medium))
                            .foregroundColor(.gray)
                    }


                }
                Spacer()
            }
        }
        .frame(width: isSplited ? (geo.size.width / 1.12) / 2 : geo.size.width / 1.12 ,
               height: 75)
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.3), lineWidth: 0)
        )
        .shadow(color: Color.black.opacity(0.18), radius: 15, x: 0, y: 5)
//        .padding( .horizontal, isSplited ? 16 : 0 )
        .padding(.top, 16)
        }
}





struct playAndBookCardView: View {
    
    var geo: GeometryProxy
    
    var imageName: String
    var name: String
    var description: String
    var ishiden: Bool
    var numberOfVenues: Int

    var body: some View {
        ZStack {
            
            VStack(spacing: -10) {
                ZStack {
                    Image(imageName)
                        .resizable()
                        .clipShape(RoundedRectangle(cornerRadius: 0))
                        .frame(height: 100)
                    
                    if !ishiden && numberOfVenues != 0 {
                        Text("+\(numberOfVenues) VENUES")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.black.opacity(0.6))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 9)
                                    .fill(Color.white.opacity(0.55))
                            )
                            .padding(.leading, -100)
                            .padding(.bottom, -16)
                    }
                }
                    
                    
                ZStack {
                    Color.white
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    VStack(alignment: .leading, spacing: 8) {
                        Text(name)
                            .font(.system(size: 17, weight: .regular))
                        Text(description)
                            .font(.system(size: 14, weight: .regular))


                    }
                    .padding(.trailing, 25)
                    
                }
                
            }
        }
        .frame(width: (geo.size.width / 1.13) / 2, height: 170)
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.3), lineWidth: 0)
        )
        .shadow(color: Color.black.opacity(0.18), radius: 15, x: 0, y: 5)
        .padding(.top, 16)

    }
}
