//
//  UserSession.swift
//  Youtubenoshort
//
//  Created by mattthew on 7/23/25.
//

import Foundation
import Combine
import SwiftUI

@MainActor
class UserSession: ObservableObject{
    @Published var name: String = ""
    @Published var email: String = ""
    @Published var isSignedIn: Bool = false
    @Published var accessToken: String = ""
    @Published var refreshToken: String = ""
    @Published var videos: [Video] = []
    @Published var subscriptions: [Channel] = []
    @Published var wL_vids: [PlaylistItem] = []
    
    
    init(){
        loadWatchLater()
        
        if let token = UserDefaults.standard.string(forKey: "accessToken"){
            self.accessToken = token
        }
        if let savedName = UserDefaults.standard.string(forKey: "name"){
            self.name = savedName
        }
        if let savedEmail = UserDefaults.standard.string(forKey: "email"){
            self.email = savedEmail
        }
       
 
    }
    func signOut(session: UserSession){
        videos.removeAll()
        subscriptions.removeAll()
        session.accessToken = ""
        session.name = ""
        session.email=""
        session.isSignedIn = false
        session.wL_vids.removeAll()
        UserDefaults.standard.removeObject(forKey: "accessToken")
        UserDefaults.standard.removeObject(forKey: "name")
        UserDefaults.standard.removeObject(forKey: "email")
        
    }
    
    func saveUserSession(session: UserSession){
        UserDefaults.standard.set(self.accessToken, forKey: "accessToken")
        UserDefaults.standard.set(self.name, forKey: "name")
        UserDefaults.standard.set(self.email, forKey: "email")
        UserDefaults.standard.set(self.isSignedIn, forKey: "isSignedIn")
        
    }
    func saveWatchLater(){
        do {
            let data = try JSONEncoder().encode(wL_vids)
            UserDefaults.standard.set(data, forKey: "wL_vids")
        }catch{
            print("failed to save wL_vids", error)
        }
    }
    func loadWatchLater(){
        if let savedData = UserDefaults.standard.data(forKey: "wL_vids"){
            do{
                wL_vids = try JSONDecoder().decode([PlaylistItem].self, from: savedData)
            }catch{
                print("failed to load wL_vids", error)
            }
        }
    }
    func addToWatchLater(video: PlaylistItem){
        wL_vids.append(video)
        saveWatchLater()
    }
    func remove_WatchLater(video: PlaylistItem){
        wL_vids.removeAll { $0.id == video.id}
        saveWatchLater()
    }
    

    
}
