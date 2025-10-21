//
//  fetchVideosFromChannel.swift
//  Youtubenoshort
//
//  Created by mattthew on 8/5/25.
//

import Foundation

func fetchVideosFromChannel(accessToken:String,channelId:String, completion:@escaping ([Video]) -> Void){
    let urlString = "https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=\(channelId)&maxResults=10&order=date&type=video"
    guard let url = URL(string: urlString) else {
        fatalError("Invalid URL")
    }
    var request = URLRequest(url: url)
    request.httpMethod = "GET"
    request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
    
    URLSession.shared.dataTask(with: request) { data, response, error in
           if let error = error {
               print("Request error:", error)
               return
           }

           guard let data = data else {
               print("No data")
               return
           }
        if let jsonString = String(data: data, encoding: .utf8) {
            print("Raw JSON response: \(jsonString)")
        }
        

           do {
               let decoded = try JSONDecoder().decode(VideoResponse.self, from: data)
               let videos = decoded.items.map {
                   Video(id: $0.id.videoId, title: $0.snippet.title, thumbnailURL: $0.snippet.thumbnails.medium.url)
               }
               completion(videos)
           } catch {
               print("Decoding error:", error)
           }

       }.resume()
            
        }
    
    

