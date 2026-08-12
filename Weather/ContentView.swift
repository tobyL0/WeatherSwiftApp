import SwiftUI

struct ContentView: View {
    @State private var degree = 20

    private let weatherList = [
        WeatherData(title: "周一", imageName: "cloud.sun.fill", temperature: 20),
        WeatherData(title: "周二", imageName: "cloud.sun.fill", temperature: 20),
        WeatherData(title: "周三", imageName: "cloud.sun.fill", temperature: 20),
        WeatherData(title: "周四", imageName: "cloud.rain.fill", temperature: 18),
        WeatherData(title: "周五", imageName: "sun.max.fill", temperature: 25),
        WeatherData(title: "周六", imageName: "cloud.fill", temperature: 22),
        WeatherData(title: "周日", imageName: "sun.max.fill", temperature: 27)
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                WeatherBackground()

                VStack(spacing: 32) {
                    currentWeather

                    futureWeather

                    clearButton

                    Spacer()
                }
                .padding(.horizontal, 20)
                .padding(.top, 40)
            }
        }
    }

    private var currentWeather: some View {
        VStack(spacing: 8) {
            Text("北京")
                .font(.system(size: 38, weight: .medium))

            Image(systemName: "cloud.sun.fill")
                .renderingMode(.original)
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)

            Text("\(degree)°")
                .font(.system(size: 64, weight: .thin))
                .contentTransition(.numericText())
        }
        .foregroundStyle(.white)
    }

    private var futureWeather: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("未来天气")
                .font(.caption)
                .fontWeight(.medium)
                .foregroundStyle(.secondary)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 24) {
                    ForEach(weatherList) { item in
                        NavigationLink {
                            WeatherDetailView(data: item)
                        } label: {
                            FutureWeatherView(data: item)
                                .frame(width: 55)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .padding(18)
        .glassEffect(
            .regular,
            in: RoundedRectangle(cornerRadius: 24)
        )
    }

    private var clearButton: some View {
        Button {
            withAnimation {
                degree += 1
            }
        } label: {
            Text("温度 +1")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
        }
        .buttonStyle(.glass)
    }
}

#Preview {
    ContentView()
}
