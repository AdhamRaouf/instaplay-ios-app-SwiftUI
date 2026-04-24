//
//  VenueSortBySection.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/04/2026.
//

import SwiftUI


struct VenueSortBySection: View {
    
    var venue: Venue
    var geo: GeometryProxy
    
    @State private var selectedFilter: String? = nil
    
    let filtersArray = ["Most Relevant", "Newest", "Highest", "Lowest"]
    var body: some View {
        
        
        VStack(alignment: .leading) {
            HStack {
                Text("Sort by :")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(.gray)
                Spacer()
            }
            .padding(.bottom, 10)
            
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(filtersArray, id: \.self) { key in
                        
                        let isSelectable = true
                        let isSelected = selectedFilter == key
                        
                        Text(key)
                            .font(.system(size: 14, weight: .regular))
                            .foregroundStyle(isSelected ? Color(constants.customGreenColor) : Color(.gray))
                            .padding(.vertical, 11)
                            .padding(.horizontal, 24)
                        
                        
                        
                            .background(
                                RoundedRectangle(cornerRadius: 7, style: .continuous)
                                    .fill(isSelected ? Color(constants.customGreenColor).opacity(0.1) : Color(uiColor: .white))
                            )
                            .contentShape(RoundedRectangle(cornerRadius: 7, style: .continuous))
                        
                            .overlay(
                                RoundedRectangle(cornerRadius: 7, style: .continuous)
                                    .stroke(
                                        isSelected ? Color(constants.customGreenColor) : Color(uiColor: .systemGray2),
                                        lineWidth: isSelected ? 1.5 : 1
                                    )
                            )
                            .onTapGesture {
                                guard isSelectable else { return }
                                
                                // Toggle behavior (optional)
                                if selectedFilter == key {
                                    selectedFilter = nil
                                } else {
                                    selectedFilter = key
                                }
                            }
                    }
                }
                .padding(.leading, 5)
                
            }
        }
        .padding(.top, 10)
    }
    
}



