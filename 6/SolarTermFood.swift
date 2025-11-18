//
//  SolarTermFood.swift
//  6
//
//  Created by 李玥霖 on 2025/10/29.
//


import SwiftUI

struct SolarTermFood: Identifiable {
    let id = UUID()
    let termName: String
    let coverImage: String
    let vegetables: [String]
    let description: String
}

struct SolarTermFoodView: View {
    let term: SolarTermFood
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Image(term.coverImage)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .cornerRadius(12)
                    .padding(.bottom, 8)
                
                Text(term.termName)
                    .font(.largeTitle)
                    .bold()
                    .padding(.bottom, 4)
                
                Text(term.description)
                    .font(.body)
                    .padding(.bottom, 8)
                
                Text("當季蔬菜：")
                    .font(.headline)
                    .padding(.bottom, 2)
                
                ForEach(term.vegetables, id: \.self) { vegetable in
                    Label(vegetable, systemImage: "leaf")
                        .padding(.vertical, 2)
                }
            }
            .padding()
        }
        .navigationTitle(term.termName)
    }
}

struct SolarTermListView: View {
    let solarTerms = [
        SolarTermFood(
            termName: "立春",
            coverImage: "lichun",
            vegetables: ["菠菜", "芹菜", "青江菜"],
            description: "春回大地，萬物萌發。此時適合食用清爽蔬菜，幫助身體排除冬季的積寒。"
        ),
        SolarTermFood(
            termName: "雨水",
            coverImage: "yushui",
            vegetables: ["高麗菜", "茼蒿", "青蔥"],
            description: "降雨漸多，氣溫回暖。可多攝取富含維生素的青蔬，強化免疫力。"
        ),
        SolarTermFood(
            termName: "驚蟄",
            coverImage: "jingzhe",
            vegetables: ["蒜苗", "萵苣", "韭菜"],
            description: "春雷初響，蟄蟲甦醒。宜吃辛香食材如韭菜、蒜苗，有助祛濕養陽。"
        ),
        SolarTermFood(
            termName: "春分",
            coverImage: "chunfen",
            vegetables: ["蘆筍", "胡蘿蔔", "花椰菜"],
            description: "晝夜平分，氣候宜人。多攝取富含纖維與β胡蘿蔔素的蔬菜，維持健康活力。"
        ),
        SolarTermFood(
            termName: "清明",
            coverImage: "qingming",
            vegetables: ["艾草", "豆苗", "空心菜"],
            description: "萬物生長旺盛。宜吃綠葉菜以清肝養血、幫助排毒。"
        ),
        SolarTermFood(
            termName: "穀雨",
            coverImage: "guyu",
            vegetables: ["黃瓜", "番茄", "絲瓜"],
            description: "春末夏初，氣溫上升。多吃含水量高的蔬菜可防熱、潤燥養顏。"
        ),
        SolarTermFood(
            termName: "立夏",
            coverImage: "lixia",
            vegetables: ["苦瓜", "茄子", "南瓜"],
            description: "氣溫漸高，適合吃苦味與性涼的蔬菜，有助降火與調理脾胃。"
        ),
        SolarTermFood(
            termName: "小滿",
            coverImage: "xiaoman",
            vegetables: ["冬瓜", "萵苣", "竹筍"],
            description: "濕氣加重。可吃利水消腫的蔬菜如冬瓜與竹筍，清爽解膩。"
        ),
        SolarTermFood(
            termName: "芒種",
            coverImage: "mangzhong",
            vegetables: ["黃豆芽", "苦瓜", "青椒"],
            description: "梅雨將至。宜吃清熱去濕的蔬菜，幫助體內排濕氣。"
        ),
        SolarTermFood(
            termName: "夏至",
            coverImage: "xiazhi",
            vegetables: ["絲瓜", "瓠瓜", "茭白筍"],
            description: "白晝最長，炎熱潮濕。可多吃清涼蔬菜補水降溫。"
        ),
        SolarTermFood(
            termName: "小暑",
            coverImage: "xiaoshu",
            vegetables: ["冬瓜", "黃瓜", "苦瓜"],
            description: "暑氣漸盛。多吃性寒蔬菜以消暑解熱、補充水分。"
        ),
        SolarTermFood(
            termName: "大暑",
            coverImage: "dashu",
            vegetables: ["番茄", "苦瓜", "玉米筍"],
            description: "一年最熱時節，宜吃生津解渴的蔬菜以防中暑。"
        ),
        SolarTermFood(
            termName: "立秋",
            coverImage: "liqiu",
            vegetables: ["山藥", "蓮藕", "南瓜"],
            description: "秋意初起。宜吃潤燥補氣食材，調理因暑熱損傷的身體。"
        ),
        SolarTermFood(
            termName: "處暑",
            coverImage: "chushu",
            vegetables: ["芋頭", "秋葵", "地瓜葉"],
            description: "暑氣漸退。可多食滑潤蔬菜幫助潤肺養陰。"
        ),
        SolarTermFood(
            termName: "白露",
            coverImage: "bailu",
            vegetables: ["白菜", "茄子", "紅蘿蔔"],
            description: "氣溫下降，早晚有涼意。宜補水與攝取抗氧化蔬菜。"
        ),
        SolarTermFood(
            termName: "秋分",
            coverImage: "qiufen",
            vegetables: ["菠菜", "花椰菜", "青椒"],
            description: "晝夜平分，氣候乾燥。多吃富含維生素C的青菜可養肺潤燥。"
        ),
        SolarTermFood(
            termName: "寒露",
            coverImage: "hanlu",
            vegetables: ["芥菜", "山藥", "韭菜"],
            description: "氣溫明顯降低。可吃溫潤蔬菜以保養脾胃。"
        ),
        SolarTermFood(
            termName: "霜降",
            coverImage: "shuangjiang",
            vegetables: ["胡蘿蔔", "白菜", "芋頭"],
            description: "霜降天寒露重，應食補氣潤燥蔬菜保暖防寒。"
        ),
        SolarTermFood(
            termName: "立冬",
            coverImage: "lidong",
            vegetables: ["大白菜", "白蘿蔔", "芋頭"],
            description: "進入冬季，宜食補氣養身、暖胃的根莖類蔬菜。"
        ),
        SolarTermFood(
            termName: "小雪",
            coverImage: "xiaoxue",
            vegetables: ["菠菜", "香菇", "青蔥"],
            description: "氣候轉冷，可多吃溫性蔬菜以促進血液循環。"
        ),
        SolarTermFood(
            termName: "大雪",
            coverImage: "daxue",
            vegetables: ["高麗菜", "胡蘿蔔", "韭菜"],
            description: "寒氣漸盛。補氣蔬菜與根類食材有助禦寒強身。"
        ),
        SolarTermFood(
            termName: "冬至",
            coverImage: "dongzhi",
            vegetables: ["韭菜", "青蔥", "花椰菜"],
            description: "陽氣漸生，宜吃溫性蔬菜輔助回陽。"
        ),
        SolarTermFood(
            termName: "小寒",
            coverImage: "xiaohan",
            vegetables: ["大白菜", "芥菜", "蘿蔔葉"],
            description: "一年最冷時節之一。可多食暖身蔬菜，促進代謝。"
        ),
        SolarTermFood(
            termName: "大寒",
            coverImage: "dahan",
            vegetables: ["蔥", "薑", "蒜苗"],
            description: "嚴寒時節，適合吃辛溫食材以強身禦寒。"
        )
    ]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(solarTerms) { term in
                    NavigationLink(destination: SolarTermFoodView(term: term)) {
                        HStack {
                            Image(term.coverImage)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 70, height: 70)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                            VStack(alignment: .leading) {
                                Text(term.termName)
                                    .font(.headline)
                                Text(term.vegetables.joined(separator: "、"))
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(.vertical, 4)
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
                    Image(.background2)
                        .resizable()
                        .scaledToFill()
                        .blur(radius: 2)
                        .ignoresSafeArea()
            }
            .navigationTitle("二十四節氣食材")
       
        
        }
    }
}
