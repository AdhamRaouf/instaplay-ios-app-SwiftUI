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
        
        print("7ammmoooo2")

        DispatchQueue.global().asyncAfter(deadline: .now() + 1) {
            
            let mockResponse = Introspection(
                id: nil,
                active: false,
                sportOnBoarded: false,
                locationOnBoarded: false,
                avatarOnBoarded: false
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

enum AppFlow: Hashable {
    case loading
    case login
    case VerificationCodeView
    case userInfo
    case selectSport
    case setLocation
    case photoSetting
    case main
}


 class AppRouterViewModel: ObservableObject {
    
        
     @Published var path = NavigationPath()

     func push(_ flow: AppFlow) {
           path.append(flow)
       }

       func pop() {
           guard !path.isEmpty else { return }
           path.removeLast()
       }

       func reset(to flow: AppFlow) {
           path = NavigationPath()
           path.append(flow)
       }
    
    
    private let introspectionService: IntrospectionService
    
    init(introspectionService: IntrospectionService) {
        self.introspectionService = introspectionService
        fetchIntrospection()
    }
 
     
     private func fetchIntrospection() {
         print("7ammmoooo1")

          introspectionService.fetchIntrospection { [weak self] introspection in
              DispatchQueue.main.async {

                  guard let self else { return }

                  guard let introspection else {
                      self.reset(to: .login)
                      return
                  }

                  if introspection.id == nil {
                      self.reset(to: .login)
                  } else if !introspection.active {
                      self.reset(to: .userInfo)
                  } else if !introspection.sportOnBoarded {
                      self.reset(to: .selectSport)
                  } else if !introspection.locationOnBoarded {
                      self.reset(to: .setLocation)
                  } else if !introspection.avatarOnBoarded {
                      self.reset(to: .photoSetting)
                  } else {
                      self.reset(to: .main)
                  }
              }
          }
      }
     
     
}


struct RootView: View {

    @StateObject private var router =
        AppRouterViewModel(introspectionService: MockIntrospectionService())

    var body: some View {
        NavigationStack(path: $router.path) {

            // Initial screen (root)
            ProgressView()
                .environmentObject(router)
                .navigationBarBackButtonHidden(true)

                .navigationDestination(for: AppFlow.self) { flow in
                    destinationView(for: flow)
                }
        }
    }

    @ViewBuilder
    private func destinationView(for flow: AppFlow) -> some View {
        switch flow {

        case .loading:
            ProgressView()

        case .login:
            UserLogInView()
                .environmentObject(router)

                .navigationBarBackButtonHidden(true)

        case .VerificationCodeView:
            VerificationCodeView(
                email: "wfsf",
                isChecked: true,
                usePhone: true, router: router
            )
            .environmentObject(router)


        case .userInfo:
            UserInfoView(
                emailORphone: "01221433106",
                usePhone: true, router: router
            )
            .environmentObject(router)


        case .selectSport:
            SelectSportView()
                .environmentObject(router)

        case .setLocation:
            SetLocationView(router: router)
                .environmentObject(router)

        case .photoSetting:
            PhotoSetting(router: router)
                .environmentObject(router)

        case .main:
            MainTabBarRepresentable()
                .ignoresSafeArea()
                .navigationBarBackButtonHidden(true)
        
        }
    }
}
