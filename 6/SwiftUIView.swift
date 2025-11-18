//
//  SwiftUIView.swift
//  6
//
//  Created by 李玥霖 on 2025/10/17.
//

import Foundation
import SwiftUI

struct SeasonFood: Identifiable {
    let id = UUID()
    let name: String
    let coverImage: String
    let recipe: String
}

struct SeasonFoodView: View {
    let food: SeasonFood
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Image(food.coverImage)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 300, maxHeight: 300)
                    .cornerRadius(12)
                    .padding(.top)
                    .frame(maxWidth: .infinity)

                Text(food.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.horizontal)

                Text(food.recipe)
                    .padding(.horizontal)
                    .font(.body)
                    .lineSpacing(4)
            }
        }
        .navigationTitle(food.name)
    }
}

struct SwiftUIView: View {
    let foods = [
        SeasonFood(
            name: "紅酒燉牛肉",
            coverImage: "紅酒燉牛肉",
            recipe:
                """
                【材料】
                牛腩 500g、紅酒 300ml、洋蔥 1 顆、紅蘿蔔 1 根、培根 2 片、番茄醬 2 大匙。
                
                【步驟】
                1. 牛肉切塊後先煎至表面上色。
                2. 放入紅酒、蔬菜、調味料，小火燉煮 2 小時。
                3. 收汁後灑上香草即可上桌。
                """
        ),
        SeasonFood(
            name: "瑪格麗特披薩",
            coverImage: "瑪格麗特披薩",
            recipe:
                """
                【材料】
                披薩餅皮、番茄醬、馬芝瑞拉起司、羅勒葉、橄欖油。
                
                【步驟】
                1. 餅皮塗上番茄醬。
                2. 放上起司與羅勒葉。
                3. 烤箱 220°C 烘烤 10 分鐘。
                """
        ),
        SeasonFood(
            name: "味噌湯",
            coverImage: "味噌湯",
            recipe:
                """
                【材料】
                味噌 2 大匙、豆腐 100g、海帶芽 適量、蔥花。
                
                【步驟】
                1. 水煮開後放入海帶芽與豆腐。
                2. 關火後加入味噌攪勻。
                3. 撒上蔥花即可。
                """
        ),
        SeasonFood(
            name: "韓式泡菜炒飯",
            coverImage: "泡菜炒飯",
            recipe:
                """
                【材料】
                白飯 1 碗、泡菜 100g、洋蔥 1/4 顆、雞蛋 1 顆、韓式辣醬 1 小匙。
                
                【步驟】
                1. 洋蔥炒香，加入泡菜與辣醬拌炒。
                2. 加入白飯炒勻。
                3. 上桌前煎蛋放上即可。
                """
        ),
        SeasonFood(
            name: "日式親子丼",
            coverImage: "親子丼",
            recipe:
                """
                【材料】
                雞腿肉 150g、雞蛋 2 顆、洋蔥 1/4 顆、醬油 2 大匙、味醂 1 大匙。
                
                【步驟】
                1. 洋蔥與雞肉炒熟。
                2. 倒入調味料與打散的蛋。
                3. 半熟時鋪在白飯上即可。
                """
        ),
        SeasonFood(
            name: "法式可麗餅",
            coverImage: "可麗餅",
            recipe:
                """
                【材料】
                麵粉 100g、牛奶 200ml、雞蛋 2 顆、奶油 20g、糖 1 大匙。
                
                【步驟】
                1. 混合所有材料成麵糊。
                2. 平底鍋抹油，小火煎成薄片。
                3. 可搭配水果、蜂蜜或巧克力醬。
                """
        ),
        SeasonFood(
            name: "泰式打拋豬",
            coverImage: "打拋豬",
            recipe:
                """
                【材料】
                豬絞肉 200g、蒜末、辣椒、九層塔、魚露、蠔油。
                
                【步驟】
                1. 爆香蒜末與辣椒。
                2. 加入豬肉炒熟。
                3. 調味後加入九層塔快炒即可。
                """
        ),
        SeasonFood(
            name: "番茄海鮮義大利麵",
            coverImage: "義大利麵",
            recipe:
                """
                【材料】
                義大利麵 100g、蝦仁、淡菜、番茄醬、橄欖油、蒜末。
                
                【步驟】
                1. 蒜末炒香後加入番茄醬與海鮮。
                2. 放入煮熟的麵條拌炒。
                3. 撒上巴西里葉裝飾。
                """
        ),
        SeasonFood(
            name: "港式奶茶",
            coverImage: "港式奶茶",
            recipe:
                """
                【材料】
                錫蘭紅茶 2 包、淡奶 50ml、糖 適量。
                
                【步驟】
                1. 泡濃紅茶。
                2. 加入淡奶與糖。
                3. 攪拌均勻後倒入冰杯中享用。
                """
        ),
        SeasonFood(
            name: "台式滷肉飯",
            coverImage: "滷肉飯",
            recipe:
                """
                【材料】
                絞肉 300g、紅蔥頭、醬油、糖、五香粉、滷蛋。
                
                【步驟】
                1. 爆香紅蔥頭與絞肉。
                2. 加入醬油、糖與香料燉煮 40 分鐘。
                3. 淋在白飯上，搭配滷蛋即可。
                """
        )
    ]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(foods) { food in
                    NavigationLink(food.name) {
                        SeasonFoodView(food: food)
                    }
                }
                .listRowBackground(
                UnevenRoundedRectangle(bottomTrailingRadius: 20)
                        .foregroundStyle(.white)
                        .blur(radius: 3)
                                       
                                )
                                .listRowSeparator(.hidden)
            }
                .scrollContentBackground(.hidden)
                .background {
                    Image(.background)
                        .resizable()
                        .scaledToFill()
                        .blur(radius: 1)
                        .ignoresSafeArea()
            }
            .navigationTitle("SeasonFood")
            
        }
        
        }
    }


#Preview {
    SwiftUIView()
}
