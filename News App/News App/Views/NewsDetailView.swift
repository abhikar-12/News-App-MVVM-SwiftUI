//
//  NewsDetailView.swift
//  News App
//
//  Created by Abhishek Kusalkar on 01/06/26.
//

import SwiftUI

struct NewsDetailView: View {
    
    let article: Article
    
    var body: some View {
        
        ScrollView {
            
            VStack(alignment: .leading, spacing: 16) {
                
                AsyncImage(url: URL(string: article.urlToImage ?? "")) { image in
                    
                    image
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: 5))
                    
                } placeholder: {
                    
                    ProgressView()
                }
                
                Text(article.title)
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(article.publishedAt)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                Text(article.description ?? "No Description")
                    .font(.body)
                
            }
            .padding()
        }
        .navigationTitle("Full Article")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NewsDetailView(article: Article(
        
        title: "Mamdani's housing plan looks a lot like other YIMBY darlings, like Austin and Minneapolis",
        description: "Mayor Zohran Mamdani pitched new builds, rezoning, and more affordable housing for NYC. Other cities in the US and Europe have already tried it.",
        url: "https://www.businessinsider.com/mamdani-affordable-housing-plan-nyc-austin-minneapolis-yimby-rent-costs-2026-5",
        publishedAt: "2026-05-31T09:02:01Z", urlToImage: "https://i.insider.com/6a19b0dd2ab5f9757add65d4?width=1200&format=jpeg"
    ))
}
