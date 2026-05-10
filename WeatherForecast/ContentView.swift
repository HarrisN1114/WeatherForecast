//
//  ContentView.swift
//  WeatherForecast
//
//  Created by Nathan Harris on 5/9/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        // This is the second challenge asked for in the WeatherForecast app
        ScrollView(.horizontal) {
            HStack {
                
                DayForecast(day: "Mon", isRainy: false, high: 70, low: 60)
                
                DayForecast(day: "Tue", isRainy: true, high: 60, low: 40)
                
                DayForecast(day: "Wed", isRainy: false, high: 95, low: 70)
                
                DayForecast(day: "Thu", isRainy: false, high: 100, low: 40)
            }
        }
    }
}

struct DayForecast: View {
    let day: String
    let isRainy: Bool
    let high: Int
    let low: Int
    
    var iconName: String {
        if isRainy {
            return "cloud.rain.fill"
        } else {
            return "sun.max.fill"
        }
    }
    
    var iconColor: Color {
        if isRainy {
            return Color.blue
        } else {
            return Color.yellow
        }
    }
    
    //This is the added challenge for this tutorial
    var dayColor: Color {
        if high > 80 {
            return Color.red
        } else {
            return Color.black
        }
    }
    
    //This changed the secondary color so I could practice computing values
    var nightColor: Color {
        if low < 50 {
            return Color.blue
        } else {
            return Color.black
        }
    }
    
    var body: some View {
        
        VStack {
            Text(day)
                .font(Font.headline)
            Image(systemName: iconName)
                .foregroundStyle(iconColor)
                .font(Font.largeTitle)
                .padding(5)
            Text("High: \(high)º")
                .fontWeight(Font.Weight.semibold)
                .foregroundStyle(dayColor)
            Text("Low: \(low)º")
                .fontWeight(Font.Weight.medium)
                .foregroundStyle(nightColor)
        }
        .padding()
        
    }
}

#Preview {
    ContentView()
}
