//
//  HorizontalListView.swift
//  Movie Finder
//
//  Created by Itamar Hadad on 03/03/2026.
//

import SwiftUI

struct HorizontalListView: View {
    let header: String
    var titles: [Title]
    var onSelect: (Title) -> Void
    
    var body: some View {
        VStack(alignment: .leading){
            Text(header)
                .font(.title)
            
            //scroll horizontal, hide the scrollpass
            ScrollView(.horizontal, showsIndicators: false){
                //A regular HStack creates all items at once, even the ones you can’t see.
                //LazyHStack creates items only when they appear on the screen while scrolling, so it is more efficient for large lists.
                
                LazyHStack {
                    
                    //built view to every item in array
                    //self - the id of every item is the value
                    ForEach(titles){title in
                        AsyncImage(url: URL(string: title.posterPath ?? "")){image in
                            image
                                .resizable()
                                .scaledToFit()
                                .clipShape(RoundedRectangle(cornerRadius: 10)) //gives the pics round corners
                            
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 120, height: 200)
                        .onTapGesture {
                            onSelect(title)
                        }
                    }
                }
            }
        }
        .frame(height: 250)
        .padding(10)
    }
    
}

#Preview {
    HorizontalListView(header: Constants.trendingmoviesString, titles: Title.previewTitles) {title in
    }
}
