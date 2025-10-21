//
//  SearchStruct.swift
//  Youtubenoshort
//
//  Created by mattthew on 8/7/25.
//

import Foundation


struct Search: Codable{
    let id: SearchID
    let snippet: SearchSnippet
}

struct SearchSnippet: Codable{
    let title: String
    let thumbnails: Thumbnails
}

struct SearchID: Codable{
    let kind: String
    let videoId: String
    let channelId: String
}
