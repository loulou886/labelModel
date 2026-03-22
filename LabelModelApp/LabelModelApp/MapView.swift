import SwiftUI

struct MapView: View {
    @State private var selectedCity: City?
    
    var body: some View {
        ZStack {
            Color(red: 0.96, green: 0.94, blue: 0.90)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                Text("水墨中国")
                    .font(.custom("STXingkai", size: 36))
                    .foregroundColor(Color(red: 0.2, green: 0.15, blue: 0.1))
                    .padding(.top, 20)
                
                Text("点击城市，探索华夏文明")
                    .font(.custom("STKaiti", size: 18))
                    .foregroundColor(Color(red: 0.3, green: 0.25, blue: 0.2))
                    .padding(.bottom, 10)
                
                GeometryReader { geometry in
                    ZStack {
                        ChinaMapShape()
                            .stroke(Color(red: 0.3, green: 0.25, blue: 0.2), lineWidth: 2)
                            .background(
                                ChinaMapShape()
                                    .fill(Color(red: 0.9, green: 0.88, blue: 0.82))
                            )
                        
                        ForEach(City.allCities) { city in
                            CityButton(city: city, mapSize: geometry.size) {
                                selectedCity = city
                            }
                        }
                    }
                }
                .padding(20)
            }
        }
        .sheet(item: $selectedCity) { city in
            QuizView(city: city)
        }
    }
}

struct ChinaMapShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        let width = rect.width
        let height = rect.height
        
        path.move(to: CGPoint(x: width * 0.1, y: height * 0.2))
        path.addCurve(to: CGPoint(x: width * 0.3, y: height * 0.1), control1: CGPoint(x: width * 0.15, y: height * 0.12), control2: CGPoint(x: width * 0.25, y: height * 0.08))
        path.addCurve(to: CGPoint(x: width * 0.5, y: height * 0.15), control1: CGPoint(x: width * 0.38, y: height * 0.12), control2: CGPoint(x: width * 0.45, y: height * 0.14))
        path.addCurve(to: CGPoint(x: width * 0.7, y: height * 0.1), control1: CGPoint(x: width * 0.58, y: height * 0.08), control2: CGPoint(x: width * 0.65, y: height * 0.07))
        path.addCurve(to: CGPoint(x: width * 0.9, y: height * 0.25), control1: CGPoint(x: width * 0.82, y: height * 0.15), control2: CGPoint(x: width * 0.88, y: height * 0.2))
        path.addCurve(to: CGPoint(x: width * 0.85, y: height * 0.5), control1: CGPoint(x: width * 0.92, y: height * 0.35), control2: CGPoint(x: width * 0.88, y: height * 0.45))
        path.addCurve(to: CGPoint(x: width * 0.9, y: height * 0.75), control1: CGPoint(x: width * 0.82, y: height * 0.58), control2: CGPoint(x: width * 0.88, y: height * 0.7))
        path.addCurve(to: CGPoint(x: width * 0.7, y: height * 0.9), control1: CGPoint(x: width * 0.85, y: height * 0.85), control2: CGPoint(x: width * 0.78, y: height * 0.92))
        path.addCurve(to: CGPoint(x: width * 0.4, y: height * 0.85), control1: CGPoint(x: width * 0.55, y: height * 0.88), control2: CGPoint(x: width * 0.48, y: height * 0.82))
        path.addCurve(to: CGPoint(x: width * 0.15, y: height * 0.7), control1: CGPoint(x: width * 0.28, y: height * 0.78), control2: CGPoint(x: width * 0.2, y: height * 0.72))
        path.addCurve(to: CGPoint(x: width * 0.05, y: height * 0.45), control1: CGPoint(x: width * 0.08, y: height * 0.6), control2: CGPoint(x: width * 0.03, y: height * 0.52))
        path.addCurve(to: CGPoint(x: width * 0.1, y: height * 0.2), control1: CGPoint(x: width * 0.08, y: height * 0.32), control2: CGPoint(x: width * 0.05, y: height * 0.25))
        
        return path
    }
}

struct CityButton: View {
    let city: City
    let mapSize: CGSize
    let action: () -> Void
    @State private var isGlowing = false
    
    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(Color(red: 0.8, green: 0.3, blue: 0.2))
                    .frame(width: 20, height: 20)
                    .overlay(
                        Circle()
                            .stroke(Color(red: 0.9, green: 0.5, blue: 0.4), lineWidth: 2)
                    )
                    .shadow(color: Color(red: 0.9, green: 0.5, blue: 0.4).opacity(isGlowing ? 0.8 : 0.3), radius: isGlowing ? 15 : 8)
                    .scaleEffect(isGlowing ? 1.2 : 1.0)
                    .animation(Animation.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: isGlowing)
                
                Text(city.name)
                    .font(.custom("STKaiti", size: 14))
                    .foregroundColor(Color(red: 0.2, green: 0.15, blue: 0.1))
                    .offset(y: 25)
            }
        }
        .position(
            x: city.coordinate.x * mapSize.width,
            y: city.coordinate.y * mapSize.height
        )
        .onAppear {
            isGlowing = true
        }
    }
}

#Preview {
    MapView()
}
