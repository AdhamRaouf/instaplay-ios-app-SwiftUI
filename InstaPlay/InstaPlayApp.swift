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



protocol IntrospectionService {
    func fetchIntrospection(completion: @escaping (Introspection?) -> Void)
}


final class MockIntrospectionService: IntrospectionService {
    
    func fetchIntrospection(completion: @escaping (Introspection?) -> Void) {
        // Simulate network delay
        
        
        DispatchQueue.global().asyncAfter(deadline: .now() + 1) {
            
            let mockResponse = Introspection(
                id: nil,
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
                .ignoresSafeArea()
        }
    }
}

// MARK: - Coordinator

final class AppCoordinator: ObservableObject {
    
    // The one source of truth — just a String tag, no enum
    @Published var currentScreen: String = "loading"
    @Published var emailOrPhone: String = ""
    @Published var usePhone: Bool = false
    @Published var isChecked: Bool = false
    @Published var selectedLocation: String?
    @Published var isInMainApp: Bool = false
    
    private let introspectionService: IntrospectionService
    
    init(service: IntrospectionService = MockIntrospectionService()) {
        self.introspectionService = service
        fetchIntrospection()
    }
    
    // MARK: - Navigation
    
    func show(_ screen: String) {
        withAnimation {
            currentScreen = screen
        }
    }
    
    func goToMain() {
        withAnimation {
            isInMainApp = true
        }
    }
    
    // MARK: - Introspection
    
    private func fetchIntrospection() {
        introspectionService.fetchIntrospection { [weak self] result in
            DispatchQueue.main.async {
                guard let self else { return }
                guard let result else { self.show("login"); return }
                
                if result.id == nil            { self.show("login") }
                else if !result.active         { self.show("userInfo") }
                else if !result.sportOnBoarded { self.show("selectSport") }
                else if !result.locationOnBoarded { self.show("setLocation") }
                else if !result.avatarOnBoarded   { self.show("photoSetting") }
                else                           { self.goToMain() }
            }
        }
    }
}

// MARK: - RootView

struct RootView: View {
    @StateObject private var coordinator = AppCoordinator()
    
    var body: some View {
        Group {
            if coordinator.isInMainApp {
                MainStack(coordinator: coordinator)
            } else {
                OnboardingStack(coordinator: coordinator)
            }
        }
        .environmentObject(coordinator)
    }
}

// MARK: - Onboarding Stack

struct OnboardingStack: View {
    @ObservedObject var coordinator: AppCoordinator
    
    var body: some View {
        NavigationStack {
            screenView(for: coordinator.currentScreen)
                .navigationBarBackButtonHidden(true)
        }
    }
    
    @ViewBuilder
    private func screenView(for screen: String) -> some View {
        switch screen {
        case "login":
            UserLogInView()
        case "verificationCode":
            VerificationCodeView()
        case "userInfo":
            UserInfoView()
        case "selectSport":
            SelectSportView()
        case "setLocation":
            SetLocationView(router: coordinator, isSaveButtonHidden: false)
        case "photoSetting":
            PhotoSetting(router: coordinator) {
                coordinator.goToMain()
            }
        default:
            ProgressView()
        }
    }
}

// MARK: - Main Stack

struct MainStack: View {
    @ObservedObject var coordinator: AppCoordinator
    
    var body: some View {
        MainTabBarView(router: coordinator)
            .ignoresSafeArea()
    }
}
