//
//  CoachingSessionsView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 26/02/2026.
//

import SwiftUI

struct CoachingSessionsView: View {
    var geo: GeometryProxy
    var image: String
    var title: String
    var subTitle: String
    var isSplited: Bool
    var isCircle: Bool
    var body: some View {
        GeometryReader { cardGeo in
        ZStack {
            HStack {
                ZStack {
                    if isCircle {
                        Color(Color(.systemGray5))
                            .frame(width: geo.size.width / 8, height: cardGeo.size.height)
                            .clipShape(Circle())
                            .padding(.leading)
                    } else {
                        Color(Color(.systemGray5))
                            .frame(width: geo.size.width / 5.9, height: cardGeo.size.height)
                        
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


#Preview {
    GeometryReader { geo in
        CoachingSessionsView(geo: geo, image: "Coaching", title: "Coaching Sessions", subTitle: "Join  our recommend Coaching sessions", isSplited: false, isCircle: false)
    }
}
