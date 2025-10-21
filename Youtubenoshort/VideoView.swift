//
//  fetchLikedVideos.swift
//  Youtubenoshort
//
//  Created by mattthew on 8/11/25.
//

import Foundation


class VideoViewModel: ObservableObject{
    
    @Published var likedVideos: [PlaylistItem] = []
    
    func fetchLikedVideos(token: String){
        guard let url = URL(string: "https://www.googleapis.com/youtube/v3/playlistItems?part=snippet,contentDetails&playlistId=LL&maxResults=25") else{ return}
        var request = URLRequest(url: url)
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                print("network error:", error)
                return
            }
            guard let data = data else {return}
            
            do{
                let decoded = try JSONDecoder().decode(PlaylistItemsResponse.self, from: data)
                DispatchQueue.main.async {
                    self.likedVideos = decoded.items
                }
            }catch{
                print("decode error:", error)
                if let stringData = String(data: data, encoding: .utf8){
                    print("raw data:", stringData)
                }
            }
        }.resume()
        
        
    }
    
    
    
    
    
}
