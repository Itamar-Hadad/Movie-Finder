//
//  YoutubePlayer.swift
//  Movie Finder
//
//  Created by Itamar Hadad on 16/03/2026.
//

import SwiftUI
// WebKit is an engine that can load and display web pages inside your app
import WebKit
import YouTubeiOSPlayerHelper

struct YoutubePlayer: UIViewRepresentable {
    let videoId: String
    func makeUIView(context: Context) -> YTPlayerView {
        let playerView = YTPlayerView()
        let playerVars: [String: Any] = [
            "playsinline": 1,
            "autoplay": 0,
            "controls": 1
        ]
        playerView.load(withVideoId: videoId, playerVars: playerVars)
        return playerView
    }
    func updateUIView(_ uiView: YTPlayerView, context: Context) {
        let playerVars: [String: Any] = [
            "playsinline": 1,
            "autoplay": 0,
            "controls": 1
        ]
        uiView.load(withVideoId: videoId, playerVars: playerVars)
    }
}
