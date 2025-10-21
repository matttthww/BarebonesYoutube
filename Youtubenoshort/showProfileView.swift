//
//  showProfileView.swift
//  Youtubenoshort
//
//  Created by mattthew on 7/19/25.
//

import SwiftUI
import GoogleSignIn
import GoogleSignInSwift

struct showProfileView: View {
    @EnvironmentObject var session: UserSession
    @StateObject var viewModel = VideoViewModel()
    
    @State var showSearchViews: Bool = false
    @State private var selectedVideoId: String? = nil
    @State var showingLikedVideos: Bool = false
    @State var showingwLVideos: Bool = false
    @Binding var hasFetchedSubscriptions: Bool
    
    var body: some View {
        VStack{
            if session.isSignedIn{
                VStack{
                    Text("Signed In")
                    Text("Name: \(session.name)")
                    Text("Email: \(session.email)")
                    
                    Button(action:{
                        viewModel.fetchLikedVideos(token: session.accessToken)
                        showSearchViews = true
                        showingLikedVideos = true
                    }){
                        HStack{
                            Text("Liked Videos: \(viewModel.likedVideos.count)")
                            Image(systemName: "heart.circle.fill")
                            
                        }}
                    
                    
                    Button(action:{
                        showSearchViews = true
                        showingwLVideos = true
                        
                    }){
                        HStack{
                            Text("Watch Later Videos:")
                            Image(systemName: "clock.fill")
                        }
                    }
                    
                    
                    
                    
                    
                    
                    Button(action:{session.signOut(session: session)
                        showSearchViews = false
                        hasFetchedSubscriptions = false
                        
                        
                    }){
                        Text("Sign Out")
                        Image(systemName:"xmark.circle.fill")
                    }
                    
                    
                    if showSearchViews{
                        
                        if showingLikedVideos{
                            VideosListPlaylist(selectedVideoId: $selectedVideoId, showSearchViews: $showSearchViews,showingLikedVideos: $showingLikedVideos, showingwLVideos: $showingwLVideos, videos:viewModel.likedVideos)}
                        if showingwLVideos{
                            VideosListPlaylist(selectedVideoId: $selectedVideoId, showSearchViews: $showSearchViews,showingLikedVideos: $showingLikedVideos, showingwLVideos: $showingwLVideos, videos:session.wL_vids)
                        }
                        
                        
                    }}
            }
                else{
                    VStack{
                        Text("Sign into your YT Account")
                            .font(.title3)
                        GoogleSignInButton{
                            signIn(session: session)
                            print("hello")
                        }
                        .padding(20)
                        
                    }
                    
                }
                
            }
        }
    }
    #Preview {
        showProfileView(hasFetchedSubscriptions: .constant(false))
            .environmentObject(UserSession())
    }
