//
//  SelectSportHeaderView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 01/12/2025.
//

import SwiftUI

struct SelectSportHeaderView: View {
    var geo: GeometryProxy
    var body: some View {
        ZStack {
            Color(constants.customGreenColor)
                .clipShape(.rect(cornerRadius: 20))
            ZStack() {
                GeometryReader { greenGeo in
                    Image("headericon")
                        .resizable()
                        .frame(width: 200 , height: greenGeo.size.height + 50)
                        .padding(.top, 20)
                }
                HStack(alignment: .center) {
                    Text("Select your favorite Sport.")
                        .foregroundStyle(.white)
                        .font(Font.custom("", size: 23))
                        .fontWeight(.medium)
                        .bold()
                }
            }
        }
    }
}

#Preview {
    GeometryReader { geo in
        SelectSportHeaderView(geo: geo)
    }
}
