# Overview

This is an embedded music player component prototype made for iOS/iPadOS using SwiftUI and AVFoundation. It plays a hardcoded playlist of 3 downloaded audio tracks that are licensed with the Creative Commons (CC) license (tracks sourced from https://github.com/SoundSafari/CC0-1.0-Music).

## Features

### Playback Controls: Initiating playback, pausing playback, skipping between audio tracks in the playlist

#### Playing and Pausing:

The component can play and pause the current audio track.

![ScreenRecording_11-23-202511-15-53_1-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/884cf0c6-05d2-45c6-9e8b-a039c6c19958)

Higher quality video: https://github.com/user-attachments/assets/6c433f7c-ac61-4d54-acbd-4e5d412ae2fa



#### Skipping between audio tracks:

The component can navigate between tracks in the playlist.

![ScreenRecording_11-23-202511-17-31_1-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/8f7ef5d2-ad1e-4a0b-a44b-2c2a911beb0a)

Higher quality video: https://github.com/user-attachments/assets/31b33e3c-32f1-4a42-9cb4-965b3562666b



### Scrubbing: Scrubbing to different locations in the timeline of the currently playing track

The component provides scrubbing capabilities for the user to scrub to any point in the currently playing audio track's timeline.

![ScreenRecording_11-23-202511-24-10_1-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/e3783545-1b02-4e40-90b6-b1276998fb59)

Higher quality video: https://github.com/user-attachments/assets/86695a74-4edb-4745-9feb-3b17b1b8be0c



### Looping: Setting the player to repeat the current track in a loop

The component lets the user enable a looping/repeat setting for the currently playing audio track that will make it loop back to the start once it finishes playing.

![ScreenRecording_11-23-202511-31-22_1-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/42f80bc7-511b-458c-8c01-7def3f016a34)

Higher quality video: https://github.com/user-attachments/assets/4a8c49a7-f627-4041-8aa1-0fcf340b228c



### Favoriting: Favoriting a track and having that state persist when skipping to another track and coming back to the favorited track

The component lets the user perform a positive feedback action on the currently playing audio track that marks the track as "favorited"/"liked". This state will persist if the user navigates away from the track.

![ScreenRecording_11-23-202511-33-17_1-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/e03fcec9-9e77-42a4-afdd-977b5caa47e8)

Higher quality video: https://github.com/user-attachments/assets/c5e72fd9-a64e-463a-ba5f-405e3ef61f88



## Considerations

### Tactile UI

I really wanted this component to be dynamic and responsive to touch, where each part of the component will have a subtle animatation when the user interacts with it. Touchscreens are completely flat and there's no tactile feedback, so this gives the component some life!

One component that I didn't have time to make more dynamic is the scrubber thumb: I was hoping to make it larger when the user is scrubbing so that it's not hidden under the user's finger.

![ScreenRecording_11-23-202511-34-51_1-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/d9dabaf3-65fb-45ed-b621-425f09216557)

Higher quality video: https://github.com/user-attachments/assets/545aa535-e937-42e1-91c0-c540ac0f3d65



### Text Wrapping

Accounting for text that's longer than the component width is a challenging problem that I struggled to find a solution for. I settled on adding a marquee effect for the track title and making the artist names scrollable, but this solution still doesn't seem ideal to me because the two text labels end up having different interactions for long text.

Intuitively, I feel that adding a marquee effect for the track title makes sense because it allows the user to see the entire title without needing to do any interaction, but I found that adding the marquee effect for both the track title and artist names seems disorienting. I ended up making the artist names scrollable instead to settle for a middle ground. If I had more time, I would try to experiment more and find a more satisfying solution for this problem!

![ScreenRecording_11-23-202511-36-01_1-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/ff874104-8724-4aac-9f24-507c8155b5d9)

Higher quality video: https://github.com/user-attachments/assets/351f7c53-76cb-4e61-b85b-93f0f37749bd





