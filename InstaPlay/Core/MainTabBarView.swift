//
//  MainTabBarView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 28/11/2025.
//

import SwiftUI



struct MainTabBarRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UITabBarController {
        let tabBarController = MainTabBarController()
        return tabBarController
    }

    func updateUIViewController(_ uiViewController: UITabBarController, context: Context) {
        // nothing needed for static tabs; implement if you need updates
    }
}

class MainTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()

        let homeVC = makeNavController(rootView: HomeView(), title: "HOME", imageName: "Home")
        let bookingVC = makeNavController(rootView: BookingView(), title: "BOOKING", imageName: "Calendar")
        let activitiesVC = makeNavController(rootView: ActivitiesView(), title: "ACTIVITIES", imageName: "Football")
        let moreVC = makeNavController(rootView: MoreView(), title: "MORE", imageName: "menu")

        viewControllers = [homeVC, bookingVC, activitiesVC, moreVC]

        configureAppearance()
    }

    private func makeNavController<V: View>(rootView: V, title: String, imageName: String) -> UINavigationController {
        let hosting = UIHostingController(rootView: rootView)

        let nav = UINavigationController(rootViewController: hosting)
        let image = UIImage(named: imageName)

        nav.tabBarItem = UITabBarItem(title: title, image: image, selectedImage: image)
        return nav
    }

    private func configureAppearance() {
        // Use UITabBarAppearance to control both selected and unselected appearance reliably
        let appearance = UITabBarAppearance()
        appearance.configureWithDefaultBackground()

        // Unselected (gray) tab items - both icon and text
        appearance.stackedLayoutAppearance.normal.iconColor = .systemGray
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.systemGray]

        // Selected (green) tab items - both icon and text
        let selectedColor = UIColor(red: 0/255, green: 120/255, blue: 74/255, alpha: 1) // #00784A like you used earlier
        appearance.stackedLayoutAppearance.selected.iconColor = selectedColor
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: selectedColor]

        tabBar.standardAppearance = appearance
        if #available(iOS 15.0, *) {
            tabBar.scrollEdgeAppearance = appearance
        }

        // Also set tint/unselectedItemTint as a fallback for older iOS behavior
        tabBar.tintColor = selectedColor
        tabBar.unselectedItemTintColor = .systemGray
    }
}





#Preview {
    MainTabBarRepresentable()
}
