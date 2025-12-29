class DashboardViewModel: ObservableObject {
    @Published var metrics: [DashboardMetric] = [
        DashboardMetric(title: "Revenue", value: "$45,231", change: 12.5, icon: "dollarsign.circle.fill", color: .green),
        DashboardMetric(title: "Users", value: "8,234", change: -3.2, icon: "person.2.fill", color: .blue),
        DashboardMetric(title: "Orders", value: "1,423", change: 8.7, icon: "cart.fill", color: .orange),
        DashboardMetric(title: "Conversion", value: "3.24%", change: 2.1, icon: "chart.line.uptrend.xyaxis", color: .purple)
    ]
    
    @Published var salesData: [ChartData] = [
        ChartData(label: "Mon", value: 120),
        ChartData(label: "Tue", value: 180),
        ChartData(label: "Wed", value: 150),
        ChartData(label: "Thu", value: 220),
        ChartData(label: "Fri", value: 190),
        ChartData(label: "Sat", value: 280),
        ChartData(label: "Sun", value: 240)
    ]
    
    @Published var categoryData: [ChartData] = [
        ChartData(label: "Electronics", value: 35),
        ChartData(label: "Clothing", value: 25),
        ChartData(label: "Food", value: 20),
        ChartData(label: "Books", value: 12),
        ChartData(label: "Other", value: 8)
    ]
}