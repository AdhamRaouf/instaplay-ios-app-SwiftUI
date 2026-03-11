//
//  StartPlayingView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 26/02/2026.
//

import SwiftUI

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


#Preview {
    GeometryReader { geo in
        StartPlayingView(geo: geo)
    }
}
