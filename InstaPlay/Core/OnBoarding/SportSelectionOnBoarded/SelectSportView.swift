//
//  SelectSportView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 01/12/2025.
//

import SwiftUI

struct SelectSportView: View {
    
    @EnvironmentObject var router: AppRouterViewModel

    
    var body: some View {
        GeometryReader { geo in
            VStack(spacing: 0) {
                
                SelectSportHeaderView(geo: geo)
                
                SportSelectionView(geo: geo, router: router)
                    .frame(height: geo.size.height / 1.35)
            }
        }
        .ignoresSafeArea()
    }
}



#Preview {
    SelectSportView()
}

