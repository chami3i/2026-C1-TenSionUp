//
//  TimerView.swift
//  TenSionUp
//
//  Created by chaem on 3/27/26.
//

import SwiftUI

//var age: Int?
//
//func hello() -> Int {
//    guard let a = age else {
//        return 2
//    }
//
//    a.hashValue
//    age?.hashValue
//
//    // ->
//    print("gurad 통과")
//
//    return a
//}

struct TimerView: View {
    @State var isRunning: Bool = false
    @State var initStart: Bool = true
    
    var totalSeconds = 180
    
    @State var pastSeconds = 0
    @State var showMinute: Int = 3
    @State var showSecond: Int = 0
    @State var timer: Timer? = nil
    
    var body: some View {
        VStack {
            // 시간 보여줌 State 변수
//            Text("\(showMinute) : \(showSecond)")
            Text(String(format: "%02d : %02d", showMinute, showSecond))
                .font(Font.largeTitle)
            
            if initStart && !isRunning {
                Button {
                   initStart = false
                   startTimer()
                } label: {
                    Label("Start", systemImage: "play.fill")
                        .font(Font.title2)
                }
                .buttonStyle(.borderedProminent)
            } else if !initStart && isRunning {
                HStack {
                    Button {
                        pauseTimer()
                    } label: {
                        Label("Pause", systemImage: "pause.fill")
                            .font(Font.title2)
                            .foregroundStyle(.black)
                            .frame(width: 105)
                    }
                    .buttonStyle(.bordered)
                }
            
//                Button {
//                    
//                } label: {
//                    Label(" 회의 끝내기", systemImage: "arrowshape.right.circle")
//                        .font(Font.title2)
//                        .foregroundStyle(.black)
//                }
//                .buttonStyle(.bordered)
                
            } else if !initStart && !isRunning {
                HStack {
                    Button {
                        startTimer()
                    } label: {
                        Label("Restart", systemImage: "play.fill")
                            .font(Font.title2)
                            .foregroundStyle(.black)
                            .frame(width: 105)
                    }
                    .buttonStyle(.bordered)
                }
            
//                Button {
//                    
//                } label: {
//                    Label(" 회의 끝내기", systemImage: "arrowshape.right.circle")
//                        .font(Font.title2)
//                        .foregroundStyle(.black)
//                }
//                .buttonStyle(.bordered)
            }
            
        }
    }
    
    func startTimer() {
        isRunning = true
        
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
                    
            if pastSeconds < totalSeconds {
                pastSeconds += 1
                
                let remaining = totalSeconds - pastSeconds
                showMinute = remaining / 60
                showSecond = remaining % 60
                
            } else {
                guard let t = timer else {return}
                t.invalidate()
                timer = nil
            }
        }
    }
    
    func pauseTimer() {
        timer?.invalidate()
        timer = nil
        isRunning = false
    }
}

#Preview {
    TimerView()
}
