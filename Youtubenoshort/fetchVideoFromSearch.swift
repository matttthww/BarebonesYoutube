//
//  fetchVideoFromSearch.swift
//  Youtubenoshort
//
//  Created by mattthew on 8/7/25.
//

import Foundation

func fetchVideoFromSearch(accessToken: String, query: String, completion: @escaping ([Video]) -> Void) {
    // Encode query to handle spaces, etc.
    let safeQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
    
    print(accessToken)
    let urlString = "https://www.googleapis.com/youtube/v3/search?part=snippet&maxResults=25&q=\(safeQuery)&key=AIzaSyAehlEpdV3fwu1hWDiavQyyWgT0zj_fS1s"
    
    guard let url = URL(string: urlString) else {
        print("Invalid URL")
        return
    }
    
    URLSession.shared.dataTask(with: url) { data, response, error in
        if let error = error {
            print("Request error: \(error)")
            return
        }
        
        guard let data = data else {
            print("No data returned")
            return
        }
        
        if let jsonString = String(data: data, encoding: .utf8) {
            print("Raw JSON response: \(jsonString)")
        }
        
        do {
            let decoded = try JSONDecoder().decode(VideoResponse.self, from: data)
            let videos = decoded.items.map {
                Video(
                    id: $0.id.videoId,
                    title: $0.snippet.title,
                    thumbnailURL: $0.snippet.thumbnails.medium.url
                )
            }
            completion(videos)
        } catch {
            print("Decoding error:", error)
        }
    }.resume()
}
