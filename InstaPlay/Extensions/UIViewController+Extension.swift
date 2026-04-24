//
//  UIViewController+Extension.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/03/2026.
//

import UIKit
import SwiftUI
import Cosmos


extension UIApplication {
    
    func rootController() -> UIViewController? {
        
        guard
            let scene = connectedScenes.first as? UIWindowScene,
            let root = scene.windows.first?.rootViewController
        else { return nil }
        
        return root
    }
}




struct MyCosmosView: UIViewRepresentable {
    @Binding var rating: Double
    var starSize: Double
    var starMargin: Double
    var updateOnTouch: Bool
    
    func makeUIView(context: Context) -> CosmosView {
        CosmosView()
    }
    
    func updateUIView(_ uiView: CosmosView, context: Context) {
        uiView.rating = rating
        
        // Autoresize Cosmos view according to it intrinsic size
        uiView.setContentHuggingPriority(.defaultHigh, for: .vertical)
        uiView.setContentHuggingPriority(.defaultHigh, for: .horizontal)
        uiView.settings.fillMode = .full
        uiView.settings.starSize = starSize
        uiView.settings.updateOnTouch = updateOnTouch
        uiView.settings.starMargin = starMargin
        uiView.settings.filledImage = UIImage(named: "goldstarf")
        uiView.settings.emptyImage = UIImage(named: "goldstare")
    }
}
