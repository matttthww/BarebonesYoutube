//
//  SearchView.swift
//  Youtubenoshort
//
//  Created by mattthew on 8/6/25.
//

import SwiftUI

struct SearchView: View {
    @EnvironmentObject var session: UserSession
    @Binding var isVisible: Bool
    @Binding var query: String
    @State private var videos: [Video] = []
    @State private var selectedVideoId: String?
    
    var body: some View {
        if isVisible {
            VStack{
                HStack{
                    TextField("Search...", text: $query)
                        .padding()
                    
            
                    Button(action:{
                        fetchVideoFromSearch(accessToken: session.accessToken, query: query){ fetchedVideos in
                            DispatchQueue.main.async{
                                self.videos = fetchedVideos
                            }
                            
                        }
                    }){
                        Image(systemName: "magnifyingglass")
                    }
                    
                    
                    Button(action: {
                        isVisible=false
                        query=""
                    }){
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.white)
                    }
                }
                .padding()
                .background(Color.black.opacity(0.5))
                Spacer()
                
                if let videoID = selectedVideoId{
                    YouTubePlayerView(videoID: videoID)
                        .frame(height: 200)
                    .padding()}
                
                List(videos,id: \.id){video in
                    HStack{
                        AsyncImage(url: URL(string:video.thumbnailURL)){
                            image in image.resizable().scaledToFit()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 120, height: 90)
                        .onTapGesture {
                            selectedVideoId = video.id
                        }
                        
                        Text(video.title)
                            .font(.headline)
                            .lineLimit(2)
                        
                        if session.wL_vids.contains(where: { $0.id == video.id }) {
                            Button(action:{
                                let newItem = PlaylistItem(from: video)
                                session.remove_WatchLater(video: newItem)
                            }  ){
                                Image(systemName: "minus")
                            }
                            
                            
                        }else{
                            Button(action: {
                                let newItem = PlaylistItem(from: video)
                                session.addToWatchLater(video: newItem)
                            }){
                                Image(systemName: "plus")
                            }
                        }
                        
                        
                        
                    }
                }
                
                
                
                
                .transition(.move(edge:.top))
                .zIndex(1)
                
                
            }
        }}
}

#Preview {
    SearchView(
        isVisible: .constant(true), query: .constant("Sample Search")
    )
}
