//
//  ContentView.swift
//  News App
//
//  Created by Abhishek Kusalkar on 31/05/26.
//

import SwiftUI

struct ContentView: View {

    @StateObject private var vm = NewsViewModel()

    var body: some View {

        NavigationStack {

            Group {

                if vm.isLoading {

                    ProgressView("Loading News...")

                } else if !vm.errorMessage.isEmpty {

                    Text(vm.errorMessage)

                } else {
                
                    List(vm.articles) { article in
                        
                        NavigationLink {
                            
                            NewsDetailView(article: article)
                            
                        } label: {
                            
                            VStack(alignment: .leading, spacing: 12) {
                                
                                AsyncImage(url: URL(string: article.urlToImage ?? "")) { image in
                                    
                                    image
                                        .resizable()
                                        .scaledToFit()
                                        .clipShape(RoundedRectangle(cornerRadius: 5))
                                    
                                } placeholder: {
                                    
                                    ProgressView()
                                }
                                
                                Text(article.title)
                                    .font(.headline)
                                
                                Text(article.description ?? "")
                                    .font(.subheadline)
                                    .lineLimit(2)
                            }
                        }
                    }
                    .listStyle(.plain)
                    
                }
            }
            .navigationTitle("News")
        }
        .task {
            await vm.fetchNews()
        }
    }
}

#Preview {
    ContentView()
}
