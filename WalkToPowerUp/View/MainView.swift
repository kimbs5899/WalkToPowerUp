//
//  MainView.swift
//  WalkToPowerUp
//
//  Created by Matthew on 1/6/26.
//

import SwiftUI
import Combine
import SwiftData

struct MainView: View {
    
    var mainViewModel: MainViewModel?
    let weaponData = WeaponCatalog.all
    var currentWeapon: Weapon { weaponData[min(max(currentLevel, 0), weaponData.count - 1)] }
    
    @State private var currentLevel: Int = 0
    @State private var personData = Person(userName: "Matthew", walkingCount: 1000, weapon: nil)
    @State private var showInsufficientStepsAlert: Bool = false
    @State private var showDestroyAlert: Bool = false
    
    var body: some View {
        VStack(spacing: 16) {
            Text("\(personData.userName) 의")
                .font(.headline)
                .foregroundStyle(.white)
            
            Image(personData.weapon?.image ?? currentWeapon.image )
                .frame(height: 300)
                .scaledToFit()
                .shadow(color: .white.opacity(0.8), radius: 20, x: 0, y: 0)
            
            Text(personData.weapon?.name ?? currentWeapon.name)
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(.white)
            
            Text(personData.weapon?.weaponDescription ?? currentWeapon.weaponDescription)
                .font(.body) // .default 대신 적절한 시스템 폰트 선택
                .foregroundStyle(.white)
                .frame(width: 220, alignment: .center)
                .lineLimit(3)
                .fixedSize(horizontal: false, vertical: true)
                .multilineTextAlignment(.center)
            
            Text("+ \(currentLevel)")
                .font(.title)
                .foregroundStyle(.white)
            
            HStack(spacing: 24) {
                VStack {
                    Text("현재 걸음수")
                        .foregroundColor(.white)
                    Text("\(personData.walkingCount)")
                        .font(.title2)
                        .foregroundStyle(.white)
                }
                VStack {
                    Text("소모 걸음수")
                        .foregroundStyle(.white)
                    Text("2")
                        .font(.title2)
                        .foregroundStyle(.white)
                }
            }
            .padding(30)
            .background(
                Color.black.opacity(0.5)
            )
            .cornerRadius(12)
            .padding()
            Button(action: {
                if personData.walkingCount >= 2 {
                    personData.walkingCount -= 2

                    // 현재 레벨 기준 확률 가져오기
                    let chances = mainViewModel?.upgradeChances(for: currentLevel) ?? (success: 0.0, destroy: 0.0)
                    let roll = Double.random(in: 0...1)

                    if roll < chances.success {
                        // 성공: 다음 레벨로 상승 (최대 레벨 초과 방지)
                        if currentLevel < weaponData.count - 1 {
                            currentLevel += 1
                        }
                    } else if roll < chances.success + chances.destroy {
                        // 파괴: 알림 표시 후 초기화
                        showDestroyAlert = true
                    } else {
                        // 실패: 변화 없음
                    }
                } else {
                    showInsufficientStepsAlert = true
                }
            }) {
                Text("강화하기")
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .opacity(personData.walkingCount < 2 ? 0.6 : 1) // 시각적으로만 비활성 느낌
            .alert("걸음수가 부족합니다", isPresented: $showInsufficientStepsAlert) {
                Button("확인", role: .cancel) { }
            } message: {
                Text("강화 하시려면 더 걸어야 합니다.")
            }
            .alert("파괴되었습니다", isPresented: $showDestroyAlert) {
                Button("확인", role: .cancel) {
                    // 무기 초기화
                    currentLevel = 0
                }
            } message: {
                Text("무기가 초기화 됩니다.")
            }
        }
        // 패딩 값을 미리 지정하여 터치 영역을 두어야 이후에 적용안된다.
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity) // 화면 꽉 채우기
        .background(alignment: .center) {
            Image("background_ smithy")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .offset(x: -26, y:0)
                .overlay(
                    Color.black.opacity(0.5)
                        .ignoresSafeArea()
                )
        }
        .onAppear {
            // 최초 진입 시 동기화
            personData.weapon = currentWeapon
        }
        .onChange(of: currentLevel) { _, _ in
            // 레벨 변경 시 동기화
            personData.weapon = currentWeapon
        }
    }
}

#Preview {
    MainView(mainViewModel: MainViewModel())
}

