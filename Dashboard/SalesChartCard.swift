struct SalesChartCard: View {
    let data: [ChartData]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Weekly Sales")
                .font(.headline)
            
            GeometryReader { geometry in
                HStack(alignment: .bottom, spacing: 8) {
                    ForEach(data) { item in
                        VStack {
                            Spacer()
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color.blue)
                                .frame(height: CGFloat(item.value) / 280 * (geometry.size.height - 30))
                            Text(item.label)
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .frame(height: 200)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}