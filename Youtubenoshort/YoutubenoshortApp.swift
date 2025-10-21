//
//  YoutubenoshortApp.swift
//  Youtubenoshort
//
//  Created by mattthew on 7/10/25.
//

import SwiftUI
import UIKit
import GoogleSignIn

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        open url: URL,
        options: [UIApplication.OpenURLOptionsKey : Any] = [:]
    ) -> Bool {
        return GIDSignIn.sharedInstance.handle(url)
    }
}



@main
struct YoutubenoshortApp: App {
    @StateObject var session = UserSession()
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(session)
                .onAppear {
                    restoreGoogleSignIn(session: session)
                }
        }
    }
}
