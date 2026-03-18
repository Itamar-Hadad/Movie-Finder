//
//  TitleDetailView.swift
//  Movie Finder
//
//  Created by Itamar Hadad on 15/03/2026.
//

import SwiftUI

struct TitleDetailView: View {
    let title: Title
    var titleName: String {
        //name for movies and title fot TV show
        return (title.name ?? title.title) ?? ""
    }
    
    let viewModel = ViewModel()
    
    
    var body: some View {
        // GeometryReader gives access to the size and position of the view.
        // It provides a GeometryProxy (geo) that contains layout information
        // such as width and height. This allows building responsive layouts
        // that adapt to different screen sizes.
        GeometryReader{ geometry in
            switch viewModel.videoIdStatus {
            case .notStarted:
                EmptyView()
            case .fetching:
                ProgressView()
                    .frame(width: geometry.size.width, height: geometry.size.height)
            case .success:
                ScrollView{
                    LazyVStack(alignment: .leading){
                        AsyncImage(url: URL(string: self.title.posterPath ?? "")) { image in
                            image
                                .resizable()
                                .scaledToFit()
                                .cornerRadius(20)
                                .padding(5)
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: geometry.size.width, height: geometry.size.height * 0.85)
                        
                        
                        Text(titleName)
                            .bold()
                            .font(.title2)
                            .padding(5)
                            
                        
                        Text(title.overview ?? "")
                            .padding(5)
                        
                        Text("Trailer:")
                            .bold()
                            .font(.title2)
                            .padding(5)
                        
                        YoutubePlayer(videoId: viewModel.videoId)
                            .aspectRatio(1.3, contentMode: .fit)
                    }
                }
            case .failed(let underlyingError):
                Text(underlyingError.localizedDescription)
            }
        }
        .task {
            await viewModel.getVideoId(for: titleName)
        }
    }
}

#Preview {
    TitleDetailView(title: Title.previewTitles[0])
}
