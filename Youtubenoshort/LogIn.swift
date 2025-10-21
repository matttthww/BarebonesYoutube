//
//  File.swift
//  Youtubenoshort
//
//  Created by mattthew on 7/23/25.
//

import Foundation
import GoogleSignIn
import GoogleSignInSwift
import SwiftUI
import UIKit

func signIn(session: UserSession) {

        // Get the root view controller
        guard let rootViewController = UIApplication.shared.windows.first?.rootViewController else {
            print("No root view controller")
            return
        }

        let scopes = ["https://www.googleapis.com/auth/youtube.readonly"]
        // Start the sign-in flow
        GIDSignIn.sharedInstance.signIn(
            withPresenting: rootViewController,
            hint:nil,
            additionalScopes: scopes
                        
        ) { signInResult, error in
            if let error = error {
                print("Error signing in: \(error.localizedDescription)")
                return
            }

            // Success
            guard let user = signInResult?.user else { return }
            session.name = user.profile?.name ?? ""
            session.email = user.profile?.email ?? ""
            session.isSignedIn = true
            let token = user.accessToken.tokenString
                session.accessToken = token
                
        }
    }



func restoreGoogleSignIn(session: UserSession) {
    // Try to restore a previous sign-in
    GIDSignIn.sharedInstance.restorePreviousSignIn { user, error in
        if let error = error {
            print("❌ Restore sign-in failed:", error.localizedDescription)
            return
        }
        
        guard let user = user else {
            print("ℹ️ No previous Google Sign-In found.")
            return
        }
        
        // Ensure tokens are fresh
        user.refreshTokensIfNeeded { refreshedUser, error in
            if let error = error {
                print("❌ Token refresh failed:", error.localizedDescription)
                return
            }
            
            guard let refreshedUser = refreshedUser else { return }
            
            let name = refreshedUser.profile?.name ?? "Guest"
            let accessToken = refreshedUser.accessToken.tokenString
            let email = refreshedUser.profile?.email ?? ""
            
            // Update session
            DispatchQueue.main.async {
                session.name = name
                session.accessToken = accessToken
                session.isSignedIn = true
                session.email = email
            }
            
            // Persist to UserDefaults so we can restore without API call if needed
            UserDefaults.standard.set(name, forKey: "name")
            UserDefaults.standard.set(accessToken, forKey: "accessToken")
            UserDefaults.standard.set(email, forKey: "email")
            
            print("✅ Restored sign-in for \(name)")
        }
    }
}
