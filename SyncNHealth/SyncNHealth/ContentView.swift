import SwiftUI

struct ContentView: View {
    // Calculate average steps using the fixed function
    private var averageStepCount: Int {
        averageSteps(forLast: 7, from: weeklySamples)
    }
    
    // Get recommendation based on average
    private var recommendation: String {
        getRecommendation(for: averageStepCount)
    }
    
    // Format number with comma separators
    private func formattedNumber(_ number: Int) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return formatter.string(from: NSNumber(value: number)) ?? "\(number)"
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // MARK: - Summary Card
                    VStack(spacing: 16) {
                        // Average Steps Display
                        VStack(spacing: 8) {
                            Text("Average Daily Steps")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            
                            HStack(alignment: .firstTextBaseline, spacing: 4) {
                                Text(formattedNumber(averageStepCount))
                                    .font(.system(size: 48, weight: .bold, design: .rounded))
                                    .foregroundStyle(.primary)
                                
                                Text("steps")
                                    .font(.title3)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        
                        // Recommendation Message
                        HStack {
                            Image(systemName: recommendationIcon)
                                .font(.title2)
                                .foregroundStyle(recommendationColor)
                            
                            Text(recommendation)
                                .font(.body)
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.leading)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(recommendationColor.opacity(0.1))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 4)
                    
                    // MARK: - Daily Breakdown (Optional Feature)
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Daily Breakdown")
                            .font(.headline)
                            .padding(.horizontal, 4)
                        
                        VStack(spacing: 8) {
                            ForEach(weeklySamples) { sample in
                                DailyStepRow(sample: sample, average: averageStepCount)
                            }
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 4)
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Weekly Movement Summary")
            .navigationBarTitleDisplayMode(.large)
        }
    }
    
    // MARK: - Helper Properties for Styling
    
    private var recommendationIcon: String {
        switch averageStepCount {
        case ..<5000:
            return "figure.walk"
        case 5000..<10000:
            return "figure.run"
        default:
            return "flame.fill"
        }
    }
    
    private var recommendationColor: Color {
        switch averageStepCount {
        case ..<5000:
            return .orange
        case 5000..<10000:
            return .blue
        default:
            return .green
        }
    }
}

// MARK: - Daily Step Row Component

struct DailyStepRow: View {
    let sample: HealthSample
    let average: Int
    
    private var formattedDate: String {
        // Convert date string to more readable format
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd"
        
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "MMM d"
        
        if let date = inputFormatter.date(from: sample.date) {
            return outputFormatter.string(from: date)
        }
        return sample.date
    }
    
    private var formattedSteps: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return formatter.string(from: NSNumber(value: sample.steps)) ?? "\(sample.steps)"
    }
    
    private var stepColor: Color {
        if sample.steps >= 10000 {
            return .green
        } else if sample.steps >= average {
            return .blue
        } else {
            return .orange
        }
    }
    
    var body: some View {
        HStack {
            Text(formattedDate)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .frame(width: 50, alignment: .leading)
            
            // Progress bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(.systemGray5))
                        .frame(height: 8)
                    
                    RoundedRectangle(cornerRadius: 4)
                        .fill(stepColor)
                        .frame(width: min(CGFloat(sample.steps) / 15000.0 * geometry.size.width, geometry.size.width), height: 8)
                }
            }
            .frame(height: 8)
            
            Text("\(formattedSteps)")
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(stepColor)
                .frame(width: 60, alignment: .trailing)
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
