//
//  UIViewController+Extension.swift
//  InstaPlay
//
//  Created by Adham Raouf on 08/03/2026.
//

import UIKit

extension UIApplication {
    
    func rootController() -> UIViewController? {
        
        guard
            let scene = connectedScenes.first as? UIWindowScene,
            let root = scene.windows.first?.rootViewController
        else { return nil }
        
        return root
    }
}
