//
//  AudioPlayer.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/22/25.
//

import AVFoundation

public class DownloadedAudioPlayer {
    let song: Song
    let scrubberViewModel: ScrubberViewModel
    
    let player: AVPlayer
    var timeObserverToken: Any?
    
    public init?(song: Song, scrubberViewModel: ScrubberViewModel) {
        self.song = song
        self.scrubberViewModel = scrubberViewModel
        
        guard song.audioURL.count > 0,
        let url = Bundle.main.url(forResource: song.audioURL, withExtension: "mp3") else {
            return nil
        }
        
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback)
        } catch {
            return nil
        }
        player = AVPlayer(url: url)
        timeObserverToken = player.addPeriodicTimeObserver(forInterval: CMTime(seconds: 0.5, preferredTimescale: CMTimeScale(NSEC_PER_SEC)), queue: DispatchQueue.main) { [weak self] progressTime in
            // Update scrubber's playback time every 500ms
            let seconds = CMTimeGetSeconds(progressTime)

            print("[AudioPlayer] Playback time: \(seconds)")
            
            self?.scrubberViewModel.playerUpdatedPlaybackTimestamp(to: seconds)
        }
    }
    
    deinit {
        if let timeObserverToken {
            player.removeTimeObserver(timeObserverToken)
        }
    }
    
    public func play() {
        self.player.play()
        print("[AudioPlayer] Player is playing")
    }
    
    public func pause() {
        self.player.pause()
        print("[AudioPlayer] Player is paused")
    }
    
    public func seek(to seconds: Double) async {
        print("[AudioPlayer] Player is seeking to \(seconds)")
        await self.player.seek(to: CMTime(seconds: seconds, preferredTimescale: CMTimeScale(NSEC_PER_SEC)))
    }
}
