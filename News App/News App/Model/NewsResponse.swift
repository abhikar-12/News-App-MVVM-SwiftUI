//
//  NewsResponse.swift
//  News App
//
//  Created by Abhishek Kusalkar on 31/05/26.
//

import Foundation

struct NewsResponse: Codable {
    let articles: [Article]
}

struct Article: Codable, Identifiable {
    let title: String
    let description: String?
    let url: String
    let publishedAt : String
    let urlToImage: String?
    var id: String { url }
}
