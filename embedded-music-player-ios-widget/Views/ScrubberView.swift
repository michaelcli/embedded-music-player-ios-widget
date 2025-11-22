//
//  ScrubberView.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/21/25.
//

import SwiftUI

public protocol ScrubberViewModelDelegate {
    func seek(to seconds: Double) async
}

@Observable
public class ScrubberViewModel {
    let delegate: ScrubberViewModelDelegate?
    
    let totalDuration: Double // Seconds
    var playbackTimestamp: Double // Seconds
    var bufferedTimestamp: Double // Seconds

    var isScrubbing: Bool = false
    
    init(totalDuration: Double, playbackTimestamp: Double = 0, bufferedTimestamp: Double = 0, delegate: ScrubberViewModelDelegate? = nil) {
        self.totalDuration = totalDuration
        self.playbackTimestamp = playbackTimestamp
        self.bufferedTimestamp = bufferedTimestamp
        
        self.delegate = delegate
    }
    
    // MARK: - AVFoundation Updates
    
    func playerUpdatedPlaybackTimestamp(to timestamp: Double) {
        guard isScrubbing == false else {
            // Ignore playback timestamp updates until scrubbing and seek finishes, otherwise the scrubber bar will glitch as the player continues to send playback timestamp updates at the old position
            print("[ScrubberViewModel] Ignoring updated playback timestamp \(timestamp) because scrubbing in progress")
            return
        }
        playbackTimestamp = timestamp

        // Mock the buffering, since audio is downloaded
        let bufferedSeconds = min(timestamp * 2, timestamp + 10)
        bufferedTimestamp = bufferedSeconds
    }
    
    // MARK: - Seeking
    
    func seekDidStart() {
        print("[ScrubberViewModel] Scrubbing started")
        // Ignore playback timestamp updates until scrubbing and seek finishes, otherwise the scrubber bar will glitch as the player continues to send playback timestamp updates at the old position
        isScrubbing = true
    }
    
    func seekDidFinish(at playbackTimestamp: Double) {
        Task { @MainActor in
            self.playbackTimestamp = playbackTimestamp
            await delegate?.seek(to: playbackTimestamp)
            isScrubbing = false
            print("[ScrubberViewModel] Scrubbing finished")
        }
    }
    
    // MARK: - UI Rendering
    
    var bufferedRatio: Double {
        min(Double(bufferedTimestamp) / Double(totalDuration), 1.0)
    }
    
    var timestampDisplayName: String {
        Self.displayName(for: Int(playbackTimestamp))
    }
    
    var totalDurationDisplayName: String {
        Self.displayName(for: Int(totalDuration))
    }

    static func displayName(for seconds: Int) -> String {
        let formatter = DateComponentsFormatter()
        if seconds >= 3600 {
            // hh:mm:ss
            formatter.allowedUnits = [.hour, .minute, .second]
        } else if seconds >= 60 {
            // mm:ss
            formatter.allowedUnits = [.minute, .second]
        } else {
            formatter.allowedUnits = [.second]
            formatter.zeroFormattingBehavior = .pad
            return "0:\(formatter.string(from: TimeInterval(seconds)) ?? "")"
        }
        
        return formatter.string(from: TimeInterval(seconds)) ?? ""
    }
}

struct ScrubberTimeLabel: View {
    let timeString: String

    init(_ timeString: String) {
        self.timeString = timeString
    }

    var body: some View {
        Text(timeString)
            .font(.custom("Roboto-SemiBold", size: 12))
            .foregroundStyle(Color.bar)
            .frame(width: 24, height: 12)
    }
}

struct ScrubberView: View {
    let scrubberLength: CGFloat
    @Binding var viewModel: ScrubberViewModel

    var body: some View {
        VStack {
            ZStack(alignment: .leading) {
                // Scrubber bar
                Rectangle()
                    .fill(Color.bar2)
                    .frame(width: scrubberLength, height: 2.4)
                // Buffered duration
                Rectangle()
                    .fill(Color.bar)
                    .frame(width: scrubberLength * viewModel.bufferedRatio, height: 2.4)

                // Scrubber
                Slider(
                    value: $viewModel.playbackTimestamp,
                    in: 0...viewModel.totalDuration,
                    onEditingChanged: { editing in
                        if editing {
                            viewModel.seekDidStart()
                        } else {
                            viewModel.seekDidFinish(at: viewModel.playbackTimestamp)
                        }
                    }
                )
                .tint(Color.white)
                .frame(width: scrubberLength, height: 3)
                .onAppear {                    UISlider.appearance().setThumbImage(UIImage(systemName: "circle.fill", withConfiguration: UIImage.SymbolConfiguration(pointSize: 12)), for: .normal)
                }
            }
            .frame(width: scrubberLength, height: 12)
            
            Spacer()
            
            HStack {
                // Timestamp labels
                ScrubberTimeLabel(viewModel.timestampDisplayName)
                Spacer()
                ScrubberTimeLabel(viewModel.totalDurationDisplayName)
            }
            .frame(width: scrubberLength, height: 12)
        }
        .frame(width: scrubberLength, height: 27)
    }
}

#Preview {
    VStack {
        ScrubberView(scrubberLength: 416, viewModel: .constant(ScrubberViewModel(totalDuration: 300, playbackTimestamp: 90, bufferedTimestamp: 150)))
    }
}
