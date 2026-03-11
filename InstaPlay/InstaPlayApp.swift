//
//  InstaPlayApp.swift
//  InstaPlay
//
//  Created by Adham Raouf on 28/11/2025.
//

import SwiftUI
import IQKeyboardManagerSwift
import IQKeyboardToolbarManager
import Combine

@main
struct InstaPlayApp: App {
    
    init() {
        IQKeyboardManager.shared.isEnabled = true
        IQKeyboardManager.shared.resignOnTouchOutside = true
        IQKeyboardToolbarManager.shared.isEnabled = false
    }
    
    var body: some Scene {
        WindowGroup {
            RootView()
            // .ignoresSafeArea()
        }
    }
}


protocol IntrospectionService {
    func fetchIntrospection(completion: @escaping (Introspection?) -> Void)
}


final class MockIntrospectionService: IntrospectionService {
    
    func fetchIntrospection(completion: @escaping (Introspection?) -> Void) {
        // Simulate network delay
        
        
        DispatchQueue.global().asyncAfter(deadline: .now() + 1) {
            
            let mockResponse = Introspection(
                id: 87698,
                active: true,
                sportOnBoarded: true,
                locationOnBoarded: true,
                avatarOnBoarded: true
            )
            
            completion(mockResponse)
        }
    }
}

struct Introspection: Decodable {
    let id: Int?
    let active: Bool
    let sportOnBoarded: Bool
    let locationOnBoarded: Bool
    let avatarOnBoarded: Bool
}

enum IntrospectionFlow: Hashable {
    case loading
    case login
    case VerificationCodeView
    case userInfo
    case selectSport
    case setLocation
    case photoSetting
}



enum MainAppFlow: Hashable {
    case main
    
}



final class AppRouterViewModel: ObservableObject {
    
    
    enum AppRoot {
        case introspection
        case main
    }
    
    @Published var root: AppRoot = .introspection
    
    @Published var introspectionPath = NavigationPath()
    @Published var mainPath = NavigationPath()
    
    
    @Published var emailOrPhone: String = ""
    @Published var usePhone: Bool = false
    @Published var isChecked: Bool = false
    
    @Published var selectedLocation: String = "Select Location"
    
    @Published var didFinishIntrospection = false
    
    private let introspectionService: IntrospectionService
    
    
    
    func pushIntro(_ flow: IntrospectionFlow) {
        introspectionPath.append(flow)
    }
    
    func resetIntro(to flow: IntrospectionFlow) {
        introspectionPath = NavigationPath()
        introspectionPath.append(flow)
    }
    
    func finishIntrospection() {
        root = .main
        mainPath = NavigationPath()
        mainPath.append(MainAppFlow.main) // push animation
    }
    
    
    func pushmain(_ flow: MainAppFlow) {
        mainPath.append(flow)
    }
    
    
    init(introspectionService: IntrospectionService) {
        self.introspectionService = introspectionService
        fetchIntrospection()
    }
    
    
    private func fetchIntrospection() {
        introspectionService.fetchIntrospection { [weak self] introspection in
            DispatchQueue.main.async {
                guard let self else { return }
                
                guard let introspection else {
                    self.resetIntro(to: .login)
                    return
                }
                
                if introspection.id == nil {
                    self.resetIntro(to: .login)
                } else if !introspection.active {
                    self.resetIntro(to: .userInfo)
                } else if !introspection.sportOnBoarded {
                    self.resetIntro(to: .selectSport)
                } else if !introspection.locationOnBoarded {
                    self.resetIntro(to: .setLocation)
                } else if !introspection.avatarOnBoarded {
                    self.resetIntro(to: .photoSetting)
                } else {
                    self.finishIntrospection()
                }
            }
        }
    }
    
    
    
    
}


struct RootView: View {
    
    @StateObject private var router =
    AppRouterViewModel(introspectionService: MockIntrospectionService())
    
    var body: some View {
        Group {
            switch router.root {
                
            case .introspection:
                IntrospectionStack()
                
            case .main:
                MainStack()
            }
        }
        .environmentObject(router)
        
    }
}

struct IntrospectionStack: View {
    
    @EnvironmentObject var router: AppRouterViewModel
    
    var body: some View {
        NavigationStack(path: $router.introspectionPath) {
            
            ProgressView()
                .navigationDestination(for: IntrospectionFlow.self) { flow in
                    destination(for: flow)
                }
        }
    }
    
    @ViewBuilder
    private func destination(for flow: IntrospectionFlow) -> some View {
        switch flow {
            
        case .login:
            UserLogInView()
                .navigationBarBackButtonHidden(true)
        case .VerificationCodeView:
            VerificationCodeView()
            
        case .userInfo:
            UserInfoView()
                .navigationBarBackButtonHidden(true)
        case .selectSport:
            SelectSportView()
                .navigationBarBackButtonHidden(true)
            
        case .setLocation:
            SetLocationView(router: router, isSaveButtonHidden: false)
                .navigationBarBackButtonHidden(true)
        case .photoSetting:
            PhotoSetting(
                router: router, onFinish: {
                    router.finishIntrospection()
                }
            )
            .navigationBarBackButtonHidden(true)
        default:
            ProgressView()
        }
    }
}


struct MainStack: View {
    
    @EnvironmentObject var router: AppRouterViewModel
    
    var body: some View {
        NavigationStack(path: $router.mainPath) {
            
            MainTabBarRepresentable(router: router)
                .navigationDestination(for: MainAppFlow.self) { flow in
                    switch flow {
                    case .main:
                        MainTabBarRepresentable(router: router)
                            .ignoresSafeArea()
                            .navigationBarBackButtonHidden(true)
                    }
                }
        }
    }
}
