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
        
        let homeVC = makeNavController(rootView: HomeView(), title: "HOME", imageName: "Home", showMainNavBar: true)
        let bookingVC = makeNavController(rootView: BookingView(), title: "BOOKING", imageName: "Calendar", showMainNavBar: true)
        let activitiesVC = makeNavController(rootView: ActivitiesView(), title: "ACTIVITIES", imageName: "Football", showMainNavBar: true)
        let moreVC = makeNavController(rootView: MoreView(), title: "MORE", imageName: "menu")
        
        viewControllers = [homeVC, bookingVC, activitiesVC, moreVC]
        
        configureAppearance()
    }
    
        
    
    private func makeNavController<V: View>(rootView: V, title: String, imageName: String, showMainNavBar: Bool = false ) -> UINavigationController {
        
        let nav = UINavigationController()
        
        let wrappedView: AnyView
        
        if showMainNavBar {
            wrappedView = AnyView(
                WithMainNavBar {
                    rootView
                } onBellTap: {
                    let hosting = UIHostingController(rootView: NotificationView())
                    hosting.hidesBottomBarWhenPushed = true
                    nav.pushViewController(hosting, animated: true)
                }
            )
        } else {
            wrappedView = AnyView(rootView)
        }
        
        let hosting = UIHostingController(rootView: wrappedView)
        nav.viewControllers = [hosting]
        nav.setNavigationBarHidden(true, animated: true)
        
        let image = UIImage(named: imageName)
        nav.tabBarItem = UITabBarItem(title: title, image: image, selectedImage: image)
        
        return nav
    }
    
    
    
    //    private func makeNavController<V: View>(rootView: V, title: String, imageName: String) -> UINavigationController {
    //        let hosting = UIHostingController(rootView: rootView)
    //
    //        let nav = UINavigationController(rootViewController: hosting)
    //        let image = UIImage(named: imageName)
    //
    //        nav.tabBarItem = UITabBarItem(title: title, image: image, selectedImage: image)
    //        return nav
    //    }
    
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
        .ignoresSafeArea()
}



struct MainNavBarView: View {
    
    
    let onBellTap: () -> Void
    
    
    var body: some View {
        VStack(spacing: 0) {
            
            HStack {
                
                // LEFT SECTION
                Button {
                    
                } label: {
                    HStack(spacing: 6) {
                        Image("mappin")
                            .foregroundColor(Color(red: 0/255, green: 120/255, blue: 74/255))
                        
                        Text("Al Thumama Football Ground")
                            .lineLimit(1)
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(Color(red: 18/255, green: 52/255, blue: 38/255))
                        
                        Image(systemName: "chevron.down")
                            .foregroundColor(.gray)
                    }
                }
                
                Spacer()
                
                // RIGHT SECTION
                HStack(spacing: 12) {
                    
                    HStack(spacing: 6) {
                        Image("placeholder")
                            .resizable()
                            .frame(width: 20, height: 20)
                        Text("30")
                            .font(.system(size: 14, weight: .semibold))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color(red: 0/255, green: 120/255, blue: 74/255))
                    .clipShape(Capsule())
                    
                    Button {
                        onBellTap()
                        
                    } label: {
                        Image("bell")
                            .foregroundColor(Color(red: 255/255, green: 255/255, blue: 255/255))
                    }
                    
                    
                    
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 12)
            .background(.white)
            
        }
    }
}



struct WithMainNavBar<Content: View>: View {
    
    let content: Content
    let onBellTap: () -> Void
    
    init(
        @ViewBuilder content: () -> Content,
        onBellTap: @escaping () -> Void
    ) {
        self.content = content()
        self.onBellTap = onBellTap
    }
    
    var body: some View {
        VStack(spacing: 0) {
            MainNavBarView(onBellTap: onBellTap)
            content
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .background(Color.white)
    }
}




struct NotificationView: View {
    @Environment(\.dismiss) private var dismiss

    
    var body: some View {
        GeometryReader { geo in
            VStack {
            ZStack {
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                    }
                    .padding()
                    .background(Color.white)
                    .foregroundColor(.black)
                    .clipShape(Circle())
                    .shadow(radius: 2)
                    
                    Spacer()
                    
                }
                .padding(.leading)
            }
            
            ZStack {
                VStack {
                    
                    
                    
                    Text("Notifications")
                        .font(.largeTitle)
                        .bold()
                    
                    
                    
                }
                .navigationBarTitleDisplayMode(.inline)
            }
        }
        }
            
            

    }
    
}



#Preview {
    NotificationView()
}
