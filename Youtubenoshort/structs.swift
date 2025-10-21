//
//  structs.swift
//  Youtubenoshort
//
//  Created by mattthew on 8/5/25.
//

import Foundation

struct SubscriptionsResponse: Codable {
    let items: [SubscriptionItem]
}

struct SubscriptionItem: Codable {
    let snippet: SubscriptionSnippet
}

struct SubscriptionSnippet: Codable {
    let title: String
    let resourceId: ResourceId?
    let thumbnails: Thumbnails
}

struct APIErrorResponse: Codable {
    struct APIErrorDetail: Codable {
        let message: String
        let domain: String
        let reason: String
    }
    let error: APIError
}

struct APIError: Codable {
    let code: Int
    let message: String
    let errors: [APIErrorResponse.APIErrorDetail]
    let status: String
}
struct Video: Identifiable {
    let id: String
    let title: String
    let thumbnailURL: String
}

struct VideoResponse: Codable {
    let items: [VideoItem]
}

struct VideoItem: Codable {
    let id: VideoID
    let snippet: VideoSnippet
}

struct VideoID: Codable {
    let videoId: String
}

struct Channel: Identifiable{
    let id: String
    let title: String
    let thumbnailURL: String
    
}
struct ChannelSnippet: Codable {
    let thumbnails: Thumbnails
}



struct ResourceId: Codable {
    let channelId: String
 
}

struct VidResourceId: Codable{
    let videoId: String
}

////Videos
///
struct VideoSnippet: Codable {
    let title: String
    let channelId: String
    let thumbnails: Thumbnails
    let resourceId: VidResourceId?
}

struct Thumbnails: Codable {
    let medium: Thumbnail
}
struct Thumbnail: Codable{
    let url:String
}
///Playlist
///
struct PlaylistItemsResponse: Codable{
    let items:[PlaylistItem]
}
struct PlaylistItem: Identifiable , Codable{
    var id: String
    let snippet: VideoSnippet
    
}
extension PlaylistItem{
    init(from video: Video){
        self.id = video.id
        self.snippet = VideoSnippet(
            title: video.title,
            channelId: "",
            thumbnails: Thumbnails(medium: Thumbnail(url: video.thumbnailURL)),
            resourceId: VidResourceId(videoId: video.id)
        )
    }
}
