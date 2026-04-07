//
//  Speaker.swift
//  TenSionUp
//
//  Created by chaem on 3/30/26.
//

import SwiftUI

enum TimeState {
    case notStarted
    case running
    case paused
    case ended
}

struct Speaker: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let image: String
    var time: Int = 180
    var timeState: TimeState = .notStarted
    
    var speakingSeconds: Int = 0
    var listeningSeconds: Int = 0
}
