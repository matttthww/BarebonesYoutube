
import SwiftUI

struct VideosListPlaylist: View {
    @EnvironmentObject var session: UserSession
    @Binding var selectedVideoId: String?
    @Binding var showSearchViews: Bool
    @Binding var showingLikedVideos: Bool
    @Binding var showingwLVideos: Bool
    var videos: [PlaylistItem]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Pick a Video:")
                        .font(.headline)
                    Spacer()
                    Button(action: {
                        showSearchViews = false
                        showingLikedVideos = false
                        showingwLVideos = false
                        
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                    }
                }
                .padding(.horizontal)
                
                ForEach(videos, id: \.snippet.resourceId?.videoId) { video in
                    VStack(alignment: .leading) {
                        
                        HStack{
                            Text(video.snippet.title)
                                .font(.subheadline)
                                .padding(.bottom, 4)
                            
                            if session.wL_vids.contains(where: { $0.id == video.id}){
                                Button(action:{
                                    session.remove_WatchLater(video: video)
                                    
                                    
                                }){
                                    Image(systemName: "xmark")
                                }
                                
                            }}
                        
                        if let url = URL(string: video.snippet.thumbnails.medium.url) {
                            AsyncImage(url: url) { image in
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .cornerRadius(8)
                            } placeholder: {
                                ProgressView()
                            }
                            .onTapGesture {
                                selectedVideoId = video.snippet.resourceId?.videoId
                            }
                        }
                        if let videoID = selectedVideoId {
                            VStack{
                                Button(action: { selectedVideoId = nil}){
                                    Image(systemName: "xmark.circle.fill")
                                }
                                
                                
                                YouTubePlayerView(videoID: videoID)
                                    .frame(height: 200)
                                    .padding()
                                
                            }
                        }
                    }
                }
            }
        }
    }}
