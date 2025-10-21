//
//  fetchUserSubscriptions.swift
//  Youtubenoshort
//
//  Created by mattthew on 8/5/25.
//

import Foundation

func fetchUserSubscriptions(accessToken: String, completion: @escaping ([Channel]) -> Void){

    print("your token : \(accessToken)")
    guard let url = URL(string:"https://www.googleapis.com/youtube/v3/subscriptions?part=snippet&mine=true&maxResults=100") else{
        print("invalid URL")
        return
    }
    var request = URLRequest(url:url)
    request.httpMethod = "GET"
    request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
    
    URLSession.shared.dataTask(with: request) { data, response, error in
        
        
        
        guard error == nil else {
            print("Request error: \(error!)")
            return
        }
        
        guard let data = data else {
            print("No data returned.")
            return
        }
        
        do{
            // Try decoding error first
            if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: data) {
                print("API error: \(apiError.error.message)")
                completion([])  // or handle error properly
                return
            }
            
            // Decode normal subscriptions response
            let decoded = try JSONDecoder().decode(SubscriptionsResponse.self, from: data)
            let channels = decoded.items.compactMap { item in
                if let resourceId = item.snippet.resourceId {
                    return Channel(
                        id: resourceId.channelId,
                        title: item.snippet.title,
                        thumbnailURL: item.snippet.thumbnails.medium.url
                    )
                } else {
                    return nil 
                }
            }
            completion(channels)
            
            
        } catch {
            print("Decoding error: \(error)")
            completion([])
        }
    }.resume()
}
    
    
    

