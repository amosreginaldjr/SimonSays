//
//  SoundManager.swift
//  special_project
//
//  Created by Amos Reginald Jr. on 9/2/25.
//

import SwiftUI
import AVKit

/*
 
 Sounds:
 AudioServicesPlaySystemSound(1104) //keyboard click
 
 */

class SoundManager {
    static let instance = SoundManager()
    private var player: AVAudioPlayer?

    private init() {} // Prevent external init

    func playSound(named audioName: String) {
        guard let url = Bundle.main.url(forResource: audioName, withExtension: "mp3") else {
            print("Sound file not found: \(audioName).mp3")
            return
        }

        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.prepareToPlay()
            player?.play()
        } catch {
            print("Error playing sound: \(error.localizedDescription)")
        }
    }
}
