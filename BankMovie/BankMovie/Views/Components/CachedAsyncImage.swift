//
//  CachedAsyncImage.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import SwiftUI

struct CachedAsyncImage: View {
    let url: URL?
    let placeholder: Image
    
    @StateObject private var imageLoader = ImageLoader()
    
    init(url: URL?, placeholder: Image = Image(systemName: "film")) {
        self.url = url
        self.placeholder = placeholder
    }
    
    var body: some View {
        Group {
            if let image = imageLoader.image {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } else if imageLoader.isLoading {
                ZStack {
                    Color.gray.opacity(0.2)
                    ProgressView()
                }
            } else {
                ZStack {
                    Color.gray.opacity(0.2)
                    placeholder
                        .resizable()
                        .scaledToFit()
                        .foregroundColor(.gray)
                        .padding()
                }
            }
        }
        .onAppear {
            if let url = url {
                imageLoader.loadImage(from: url)
            }
        }
    }
}
