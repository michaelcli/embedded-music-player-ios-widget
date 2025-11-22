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
            let bufferedSeconds = min(seconds * 2, seconds + 10) // Mock the buffering, since audio is downloaded

            print("[AudioPlayer] Playback time: \(seconds), Buffered time: \(bufferedSeconds)")
            
            self?.scrubberViewModel.playbackTimestamp = seconds
            self?.scrubberViewModel.bufferedTimestamp = bufferedSeconds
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
    
    public func seek(to seconds: Double) {
        Task {
            print("[AudioPlayer] Player is seeking to \(seconds)")
            self.player.seek(to: CMTime(seconds: seconds, preferredTimescale: CMTimeScale(NSEC_PER_SEC)))
        }
    }
}
