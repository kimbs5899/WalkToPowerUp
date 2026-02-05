//
//  WeaponCatalog.swift
//  WalkToPowerUp
//
//  Created by Matthew on 2/5/26.
//

import Foundation

enum WeaponCatalog {
    static let all: [Weapon] = [
        Weapon(
            name: "낡은 검",
            level: 0,
            image: "iron-sword_00",
            weaponDescription: "오래되어 날이 무뎌진 검. 겨우 형태만 유지하고 있다."
        ),
        Weapon(
            name: "낡은 철검",
            level: 1,
            image: "iron-sword_01",
            weaponDescription: "철로 만들어졌지만 관리가 되지 않아 제 성능을 내지 못한다."
        ),
        Weapon(
            name: "정제된 철검",
            level: 2,
            image: "iron-sword_02",
            weaponDescription: "불순물을 제거해 기본적인 공격력을 갖춘 철검."
        ),
        Weapon(
            name: "강화된 철검",
            level: 3,
            image: "iron-sword_03",
            weaponDescription: "여러 차례 단련되어 내구와 날카로움이 눈에 띄게 향상되었다."
        ),
        Weapon(
            name: "문양이 새겨진 철검",
            level: 4,
            image: "iron-sword_04",
            weaponDescription: "검신에 새겨진 문양이 미약한 힘을 불어넣는다."
        ),
        Weapon(
            name: "장식 철검",
            level: 5,
            image: "iron-sword_05",
            weaponDescription: "장식과 균형이 더해져 숙련된 전사의 무기로 손색이 없다."
        ),
        Weapon(
            name: "마력 깃든 철검",
            level: 6,
            image: "iron-sword_06",
            weaponDescription: "검 안에 흐르는 마력이 공격에 반응하기 시작했다."
        ),
        Weapon(
            name: "번개 문양 철검",
            level: 7,
            image: "iron-sword_07",
            weaponDescription: "번개를 닮은 문양이 검신을 타고 흐르며 위력을 증폭시킨다."
        ),
        Weapon(
            name: "뇌광 철검",
            level: 8,
            image: "iron-sword_08",
            weaponDescription: "번개의 힘이 실체화되어 검 전체에서 푸른 빛이 뿜어져 나온다."
        ),
        Weapon(
            name: "천뢰의 철검",
            level: 9,
            image: "iron-sword_09",
            weaponDescription: "하늘의 번개를 품은 철검. 철이라는 한계를 거의 초월했다."
        ),
        Weapon(
            name: "빙결의 철검",
            level: 10,
            image: "iron-sword_10",
            weaponDescription: "차가운 힘이 검신을 덮으며 적의 움직임을 둔화시킨다."
        ),
        Weapon(
            name: "서리폭풍의 철검",
            level: 11,
            image: "iron-sword_11",
            weaponDescription: "빙결 에너지가 폭주하며 검 주변에 서리 폭풍이 일어난다."
        ),
        Weapon(
            name: "빙문이 새겨진 철검",
            level: 12,
            image: "iron-sword_12",
            weaponDescription: "알 수 없는 문양이 새겨지며 고대의 냉기가 깨어났다."
        ),
        Weapon(
            name: "빙왕의 철검",
            level: 13,
            image: "iron-sword_13",
            weaponDescription: "차가운 왕의 힘이 깃든 검. 주변의 온도를 지배한다."
        ),
        Weapon(
            name: "빙멸의 철검",
            level: 14,
            image: "iron-sword_14",
            weaponDescription: "빙결 에너지가 파괴의 영역에 도달한 위험한 철검."
        ),
        Weapon(
            name: "흑뢰의 철검",
            level: 15,
            image: "iron-sword_15",
            weaponDescription: "번개가 타락하며 붉은 기운을 띠기 시작했다."
        ),
        Weapon(
            name: "타락한 철검",
            level: 16,
            image: "iron-sword_16",
            weaponDescription: "검이 스스로를 강화하며 주인의 의지를 시험한다."
        ),
        Weapon(
            name: "혈문 철검",
            level: 17,
            image: "iron-sword_17",
            weaponDescription: "검신에 새겨진 붉은 문양이 불길한 힘을 방출한다."
        ),
        Weapon(
            name: "심연의 철검",
            level: 18,
            image: "iron-sword_18",
            weaponDescription: "끝없는 어둠의 힘이 검 안에서 숨 쉬고 있다."
        ),
        Weapon(
            name: "철검의 종언",
            level: 19,
            image: "iron-sword_19",
            weaponDescription: "철이라는 개념의 마지막 단계. 더 이상 철검이라 부르기 어렵다."
        ),
        Weapon(
            name: "성흔의 검",
            level: 20,
            image: "iron-sword_20",
            weaponDescription: "검신에 남겨진 성스러운 흔적이 힘의 각성을 알린다."
        ),
        Weapon(
            name: "차원의 균열검",
            level: 21,
            image: "iron-sword_21",
            weaponDescription: "검을 휘두를 때마다 공간이 미세하게 찢어진다."
        ),
        Weapon(
            name: "공허를 가르는 검",
            level: 22,
            image: "iron-sword_22",
            weaponDescription: "존재하지 않아야 할 힘이 검의 형태를 유지하고 있다."
        ),
        Weapon(
            name: "심연 각성검",
            level: 23,
            image: "iron-sword_23",
            weaponDescription: "심연이 완전히 깨어나 검과 하나가 되었다."
        ),
        Weapon(
            name: "허무의 검",
            level: 24,
            image: "iron-sword_24",
            weaponDescription: "베인 대상은 상처가 아닌 존재 자체를 잃는다."
        ),
        Weapon(
            name: "운명을 거스르는 검",
            level: 25,
            image: "iron-sword_25",
            weaponDescription: "정해진 결과를 부정하며 전투의 흐름을 뒤틀어버린다."
        ),
        Weapon(
            name: "차원붕괴의 검",
            level: 26,
            image: "iron-sword_26",
            weaponDescription: "검이 존재하는 것만으로 주변 차원이 불안정해진다."
        ),
        Weapon(
            name: "종말의 전조",
            level: 27,
            image: "iron-sword_27",
            weaponDescription: "이 검이 나타난 곳에는 반드시 파멸이 뒤따른다."
        ),
        Weapon(
            name: "세계의 끝",
            level: 28,
            image: "iron-sword_28",
            weaponDescription: "하나의 세계를 끝내기 위해 만들어진 최종 병기."
        ),
        Weapon(
            name: "존재 말소의 검",
            level: 29,
            image: "iron-sword_29",
            weaponDescription: "이 검에 베인 것은 기억조차 남지 않는다."
        ),
        Weapon(
            name: "무(無)",
            level: 30,
            image: "iron-sword_30",
            weaponDescription: "모든 존재와 세계, 그리고 이 무기조차 결국 사라진다."
        )
    ]
}
