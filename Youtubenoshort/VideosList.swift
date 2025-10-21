//
//  VideosList.swift
//  Youtubenoshort
//
//  Created by mattthew on 8/9/25.
//

import SwiftUI

struct VideosList: View {
    @EnvironmentObject var session: UserSession
    @Binding var selectedVideoId: String?
    @Binding var showSearchViews: Bool
    
    
    var body: some View {
        
        ScrollView {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Pick a Video:")
                    Button(action: {
                        showSearchViews = false
                    }) {
                        Image(systemName: "xmark.circle.fill")
                    }
                }
                    
                    ForEach(session.videos) { video in
                        
                        HStack{
                            Text(video.title)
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
                            }}
                        if let url = URL(string: video.thumbnailURL) {
                            AsyncImage(url: url) { image in
                                image
                                    .resizable()
                                    .scaledToFit()
                            } placeholder: {
                                ProgressView()
                            }
                            .onTapGesture {
                                selectedVideoId = video.id
                                
                            }
                        }
                    }
                }
        }
    }}
        #Preview {
            VideosList(
                selectedVideoId: .constant(nil), showSearchViews: .constant(false)
                
            )
            .environmentObject(UserSession())
            
        }
