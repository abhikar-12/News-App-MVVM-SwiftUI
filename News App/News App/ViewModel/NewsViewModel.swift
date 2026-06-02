//
//  NewsViewModel.swift
//  News App
//
//  Created by Abhishek Kusalkar on 31/05/26.
//

import Foundation
import Combine

@MainActor
class NewsViewModel: ObservableObject {

    @Published var articles: [Article] = []
    @Published var isLoading = false
    @Published var errorMessage = ""

    func fetchNews() async {

        isLoading = true
        errorMessage = ""

        let url = """
        https://newsapi.org/v2/everything?q=Apple&from=2026-05-31&sortBy=popularity&apiKey=472edde7b0e54960b425092894f23df2
        """

        do {

            let response = try await APIService.shared.fetchData(
                from: url,
                type: NewsResponse.self
            )

            articles = response.articles

        } catch {

            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
