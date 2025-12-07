import Foundation

// MARK: - Data Model

/// Represents a single health sample with date and step count
struct HealthSample: Identifiable {
    let id = UUID()
    let date: String
    let steps: Int
}

// MARK: - Sample Data (7 days)

let weeklySamples: [HealthSample] = [
    .init(date: "2025-12-01", steps: 3200),
    .init(date: "2025-12-02", steps: 7800),
    .init(date: "2025-12-03", steps: 10250),
    .init(date: "2025-12-04", steps: 4500),
    .init(date: "2025-12-05", steps: 9000),
    .init(date: "2025-12-06", steps: 12000),
    .init(date: "2025-12-07", steps: 6000)
]

// MARK: - Fixed Average Calculation Function

/// Calculates the average steps for the last N days from the given samples.
///
/// **Bug Fixes Applied:**
/// 1. Changed `0...days` to `0..<days` — The original used a closed range which
///    iterated `days + 1` times (e.g., 0...7 = 8 iterations), causing an
///    index-out-of-bounds crash and incorrect count.
/// 2. Added bounds checking — Ensures we don't access indices beyond the array size.
/// 3. Added guard for empty samples — Prevents division by zero.
///
/// - Parameters:
///   - days: The number of recent days to include in the average
///   - samples: The array of HealthSample data
/// - Returns: The average step count as an integer
func averageSteps(forLast days: Int, from samples: [HealthSample]) -> Int {
    // Guard against empty samples or invalid days parameter
    guard !samples.isEmpty, days > 0 else {
        return 0
    }
    
    // Ensure we don't exceed the array bounds
    let count = min(days, samples.count)
    
    var total = 0
    // Fixed: Use 0..<count instead of 0...days
    // The original 0...days would iterate days+1 times and cause index out of bounds
    for i in 0..<count {
        total += samples[i].steps
    }
    
    // Divide by the actual count of samples processed
    return total / count
}

// MARK: - Recommendation Logic

/// Returns a recommendation message based on the average step count
/// - Parameter averageSteps: The calculated average steps
/// - Returns: A recommendation string
func getRecommendation(for averageSteps: Int) -> String {
    switch averageSteps {
    case ..<5000:
        return "Lower movement week. Consider gentle activity today."
    case 5000..<10000:
        return "Nice consistency. Keep steady movement going."
    default:
        return "High-activity week. Be sure to balance intensity with recovery."
    }
}
