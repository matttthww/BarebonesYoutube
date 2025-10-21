//
//  VideoPlayer.swift
//  Youtubenoshort
//
//  Created by mattthew on 8/14/25.
//
import SwiftUI
import Foundation


struct VideoPlayer: View {
    @Binding var selectedVideoId: String?
    @EnvironmentObject var session: UserSession
    @Binding var isVisible: Bool
    @Binding var hasFetchedSubscriptions: Bool
    @Binding var showProfileViews: Bool
    var videoID: String
    
    var body: some View {
        NavigationStack {
            VStack {
                Button(action: { selectedVideoId = nil }) {
                    Image(systemName: "xmark.circle.fill")
                }
                
                YouTubePlayerView(videoID: videoID)
                    .frame(height: 200)
                    .padding()
            }
            .navigationTitle("Now Playing") // Ensures the navigation bar exists
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                
                ToolbarItem(placement: .navigationBarLeading) {
                    HStack {
                        Button(action: { isVisible = true }) {
                            Image(systemName: "magnifyingglass")
                        }
                        Button(action: { showProfileViews = true }) {
                            Image(systemName: "person.circle")
                        }
                        .sheet(isPresented: $showProfileViews) {
                            showProfileView(hasFetchedSubscriptions: $hasFetchedSubscriptions)
                                .environmentObject(session)
                        }
                    }
                }
                
                ToolbarItem(placement: .principal) {
                    Image("2005logo")
                        .resizable()
                        .frame(width: 70, height: 24)
                }
            }
        }
    }
}


#Preview {
    VideoPlayer(selectedVideoId: .constant("test"), isVisible: .constant(false), hasFetchedSubscriptions: .constant(false), showProfileViews: .constant(false), videoID:("text"))
        .environmentObject(UserSession())
}
