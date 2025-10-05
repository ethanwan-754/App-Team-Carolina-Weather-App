//
//  ContentView.swift
//  Weather App
//
//  Created by Ethan Wan on 10/5/25.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.blue, Color.white]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .edgesIgnoringSafeArea(.all)
            VStack(alignment: .center) {
                Text("Chapel Hill")
                    .font(.largeTitle)
                    .foregroundColor(.white)
                    .offset(x: 0, y: -30)
                    .padding()
                Text(" 49°")
                    .font(.system(size: 100))
                    .foregroundColor(.white)
                    .offset(x: 4, y: -40)
                    .padding()
                Text("Clear")
                    .font(.title)
                    .foregroundColor(.white)
                    .offset(x: 0, y: -55)
                Text("H: 68 L: 41")
                    .foregroundColor(.white)
                    .font(.title2)
                    .bold()
                    .offset(x:0, y: -50)
                    
                
              
                HourView()
                
                 
            
                Spacer()
                
                ForecastView()
                
            }
            .padding()
        }
    }
}
struct HourView: View {
    let hours = ["Now", "4PM", "5PM", "6PM", "7PM", "8PM", "9PM", "10PM", "11PM"]
    let temp = ["64°","64°", "61°", "56°", "53°", "51°", "50°", "49°", "48°"]
    let picture = ["sun.max.fill", "sun.max.fill", "sun.max.fill", "moon.fill", "moon.fill", "moon.fill", "moon.fill", "moon.fill", "moon.fill"]
   
    
    var body: some View
    {
        VStack {
            HStack {
                Image(systemName: "clock")
                    .foregroundColor(.white)
                Text("HOURLY FORECAST")
                    .foregroundColor(.white)
                    .font(.system(size: 16))
                    .bold()
                    .padding()
                    .offset(x: -15, y: 0)
            }
            .offset(x: -70, y: -16)
            HStack {
                ForEach(hours, id: \.self) {
                    hour in Text(hour)
                        .foregroundColor(.white)
                        .font(.system(size: 13))
                        .bold()
                        .offset(x: 0, y: -10)
                    Spacer()
                }
            }
            
            HStack {
                ForEach(picture, id: \.self) {
                    picture in Image(systemName: "\(picture)")
                        .foregroundColor(picture.contains("sun.max.fill") ? .yellow : .white)
                        .frame(width: 30, height: 20)
                        .offset(x: 0, y: -10)
                    Spacer()
                    
                }
            }
            .offset(x:0, y: 8)
            HStack {
                ForEach(temp, id: \.self) {
                    temp in Text(temp)
                        .foregroundColor(.white)
                        .bold()
                    Spacer()
                    
                }
            }
            .offset(x:0, y: 5)
            
        }
        .padding(15)
        .background(.blue, in: RoundedRectangle(cornerRadius: 20))
        .offset(x:0, y: -20)
        
        
        
        
    }
}


struct ForecastView: View
{
    let day = ["Today", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun", "Mon", "Tue", "Wed"]
    let pictures = ["moon.fill", "sun.max.fill", "cloud.sun.fill", "sun.max.fill", "cloud.sun.fill", "cloud.sun.fill",  "sun.rain.fill", "sun.max.fill", "sun.max.fill", "cloud.sun.fill"]
    let temperature = ["66°/39°", "72°/49°", "66°/40°", "69°/55°", "71°/45°", "70°/40°", "52°/30°", "52/33°", "59°/39°", "62°/35°"]
    
    var body: some View
    {
      
        VStack {
            HStack {
                Image(systemName: "calendar")
                    .foregroundColor(.white)
                Text("10-DAY FORECAST")
                    .foregroundColor(.white)
                    .bold()
                Spacer()
                Text("H/L")
                    .foregroundColor(.white)
                    .offset(x: -20, y:0)
                    .bold()
            }
            
            
            HStack {
                VStack {
                    
                    ForEach(day, id: \.self) {
                        day in Text(day)
                            .foregroundColor(.white)
                            .bold()
                    }
                }
                Spacer()
                VStack {
                    ForEach(pictures, id: \.self) {
                        picture in Image(systemName: "\(picture)")
                            .foregroundColor(picture.contains("sun.max.fill") ? .yellow : .white)
                    }
                }
                Spacer()
                VStack {
                    ForEach(temperature, id: \.self) {
                        temperature in Text(temperature)
                            .foregroundColor(.white)
                            .bold()
                    }
                    
                }
            }
        }
        .padding(10)
        
        .background(.blue, in: RoundedRectangle(cornerRadius: 20))
    }
    
    
}
#Preview {
    ContentView()
}
