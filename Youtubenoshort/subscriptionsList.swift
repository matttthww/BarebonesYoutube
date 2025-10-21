//
//  subscriptionsList.swift
//  Youtubenoshort
//
//  Created by mattthew on 8/9/25.
//

import Foundation
import SwiftUI


struct SubscriptionsListView: View {
    @EnvironmentObject var session: UserSession
    @Binding var showSearchViews: Bool
    @Binding var videos: [Video]
    
    var body: some View {
        
        
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16){
                ForEach(session.subscriptions) { channel in
                    VStack{
                        
                        
                        AsyncImage(url: URL(string: channel.thumbnailURL)){
                            image in image
                                .resizable()
                                .frame(width:100, height:100)
                                .cornerRadius(50)
                        }
                      
                        placeholder: {
                            ProgressView()
                                .frame(width:100,height:100)
                        }
                        
                        
                        Text(channel.title)
                    }
                        .onTapGesture {
                            fetchVideosFromChannel(
                                accessToken: session.accessToken,
                                channelId: channel.id
                            ) { fetchedVideos in
                                DispatchQueue.main.async {
                                    self.videos = fetchedVideos
                                }
                            }
                            showSearchViews = true
                        }
                }
            }
            .padding()
        }
    }          }
