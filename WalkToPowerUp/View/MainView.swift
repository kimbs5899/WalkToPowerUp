//
//  MainView.swift
//  WalkToPowerUp
//
//  Created by Matthew on 1/6/26.
//

import SwiftUI
import Combine

struct MainView: View {
    @StateObject var vm: MainViewModel

    init(vm: MainViewModel) {
        _vm = StateObject(wrappedValue: vm)
    }

    var body: some View {
        VStack(spacing: 16) {
            Text(vm.title)
                .font(.largeTitle)
            if let name = vm.weaponImageName {
                  Text("imageName = \(name)").font(.caption).foregroundStyle(.secondary)
              }


            HStack {
                VStack {
                    Text("오늘 걸음")
                    Text("\(vm.todaySteps)")
                        .font(.title2)
                }
                Spacer()
                VStack {
                    Text("포인트")
                    Text("\(vm.points)")
                        .font(.title2)
                }
            }
            .padding()
            Button(action: vm.enhance) {
                Text("강화하기")
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .disabled(!vm.canEnhance)

            if let last = vm.lastResultText {
                Text(last).foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding()
        .task { await vm.onAppear() }
    }
}

#Preview {
    MainView(vm: MainViewModel())
}

