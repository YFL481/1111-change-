//
//  ContentView.swift
//  1111
//
//  Created by 114-1iosClassStudent02 on 2025/11/11.
//

import SwiftUI

struct ContentView: View {
    @State private var TodayLunch: Food?
    let foods = [
        Food(name: "潭莊小卷米粉", imageName: "潭莊", location: "106臺北市大安區復興南路二段336號", price: "80~260", description: "便宜、人少，適合晚下課而搶不到位子的可憐人，或是月底太窮只能吃土的同學"),
        Food(name: "陳記越南牛肉河粉", imageName: "陳記", location: "106臺北市大安區和平東路二段118巷54弄9號", price: "130", description: "CP值超高的午餐選擇，尖峰時段人潮擁擠，位子要搶要快"),
        Food(name: "Doki Poke夏威夷蒸鮮飯 台大社科店", imageName: "夏威夷飯", location: "106臺北市大安區羅斯福路四段1號社會科學院B1國立臺灣大學", price: "120~300", description: "校內餐廳，適合不想跑太遠吃午餐的同學。不過人潮多，一位難求。"),
        Food(name: "蘇草salvia", imageName: "蘇草", location: "106臺北市大安區辛亥路二段209號1樓", price: "200~400", description: "西式餐廳，首推義大利麵套餐，適合小團體聚會的好地方"),
        
        Food(name: "笑嘻嘻港式現炒飯麵", imageName: "笑嘻嘻", location: "106臺北市大安區和平東路二段118巷59號", price: "100~200", description: "CP值數一數二高的一間餐廳，僅需200有找的價格便可以無限享用甜品，首推愛玉檸檬冰"),
        
        Food(name: "上穎牛肉麵 台大創始店", imageName: "牛肉麵", location: "106027臺北市大安區和平東路二段118巷54弄35號一樓", price: "200", description: "平價牛肉麵，憑學生證可免費加麵乙次，不過店面稍顯狹小，座位有限"),
        
        Food(name: "郁見紅豆餅", imageName: "紅豆餅", location: "106臺北市大安區復興南路二段368-3號", price: "100~200", description: "適合作為飯後點心的選擇，可在等候辛亥路大馬路時購買，出餐速度快，而且有多種口味可選"),
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                
                ScrollView {

                    VStack(spacing: 20) {
                        // 標題
                        VStack(spacing: 6) {
                            Text("118巷吃什麼")
                                .font(.system(.largeTitle, design: .rounded, weight: .bold))
                                .padding(.top, 8)
                            Text("幫法學院與社科院的各位決定午餐吃什麼")
                                .font(.headline)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.horizontal)
                        
                        // 抽籤鈕
                        Button {
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                TodayLunch = foods.randomElement()
                            }
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "die.face.5.fill")
                                Text(TodayLunch == nil ? "抽一個" : "再抽一次")
                                    .fontWeight(.bold)
                            }
                            .font(.headline)
                            .padding(.vertical, 12)
                            .padding(.horizontal, 20)
                            .background(.blue.gradient, in: Capsule())
                            .foregroundStyle(.white)
                            .shadow(color: .blue.opacity(0.25), radius: 10, x: 0, y: 6)
                        }
                        .accessibilityLabel("抽選午餐")
                        
                        // 顯示結果或空狀態
                        Group {
                            if let selectedFood = TodayLunch {
                                FoodCardView(food: selectedFood)
                                    .transition(.asymmetric(insertion: .scale.combined(with: .opacity),
                                                            removal: .opacity))
                                    .padding(.horizontal)
                            } else {
                                EmptyStateView()
                                    .padding(.horizontal)
                            }
                        }
                        .animation(.easeInOut, value: TodayLunch)
                        
                        Spacer(minLength: 20)
                    }
                    .padding(.bottom, 20)
                }
            }
            .navigationTitle("午餐抽抽看，今天吃什麼")
            .navigationBarTitleDisplayMode(.inline)
        }

    }
}

private struct FoodCardView: View {
    let food: Food
    @Environment(\.openURL) private var openURL
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 食物圖片
            ZStack(alignment: .bottomLeading) {
                Image(food.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 220)
                    .clipped()
                
                // 漸層（美編）
                LinearGradient(
                    colors: [.clear, .black.opacity(0.6)],
                    startPoint: .center,
                    endPoint: .bottom
                )
                .frame(height: 90)
                .frame(maxWidth: .infinity, alignment: .bottom)
                
                Text(food.name)
                    .font(.system(.title2, design: .rounded, weight: .bold))
                    .foregroundStyle(.white)
                    .shadow(radius: 4)
                    .padding(.horizontal, 14)
                    .padding(.bottom, 12)
            }
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            
            // 內容區
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "mappin.and.ellipse")
                        .foregroundStyle(.red)
                    Text(food.location)
                        .font(.body)
                        .foregroundStyle(.primary)
                    Spacer()
                    
                    // 導航按鈕（使用關鍵字搜尋 Maps）
                    Button {
                        let query = food.location.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
                        if let url = URL(string: "http://maps.apple.com/?q=\(query)") {
                            openURL(url)
                        }
                    } label: {
                        Label("地圖", systemImage: "map.fill")
                            .labelStyle(.iconOnly)
                            .padding(8)
                            .background(.ultraThinMaterial, in: Circle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("在地圖中查看")
                }
                
                HStack(spacing: 10) {
                    Image(systemName: "creditcard.fill")
                        .foregroundStyle(.green)
                    Text("價格：\(food.price)")
                        .font(.body.weight(.semibold))
                        .foregroundStyle(.primary)
                }
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("簡介")
                        .font(.headline)
                    Text(food.description)
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.top, 4)
            }
            .padding(14)
        }
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(.background)
                .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 8)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(Color.primary.opacity(0.05), lineWidth: 1)
        )
    }
}

private struct EmptyStateView: View {
    var body: some View {
        VStack(spacing: 14) {
            Image(systemName: "fork.knife.circle.fill")
                .font(.system(size: 64))
                .foregroundStyle(.secondary)
                .symbolRenderingMode(.hierarchical)
            Text("想不到要吃什麼嗎")
                .font(.headline)
            Text("點擊上方的按鈕，幫你抽一間吧！")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(.ultraThinMaterial)
        )
    }
}

#Preview {
    ContentView()
}
