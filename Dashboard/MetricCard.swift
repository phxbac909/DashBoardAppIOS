//
//  MetricCard.swift
//  Dashboard
//
//  Created by TTC on 29/12/25.
//


struct MetricCard: View {
    let metric: DashboardMetric
    @Environment(\.horizontalSizeClass) var horizontalSize
    
    var cardPadding: CGFloat {
        horizontalSize == .compact ? 12 : 16
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: metric.icon)
                    .font(.title2)
                    .foregroundColor(metric.color)
                Spacer()
                ChangeIndicator(change: metric.change)
            }
            
            Text(metric.value)
                .font(.title)
                .fontWeight(.bold)
            
            Text(metric.title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(cardPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}
