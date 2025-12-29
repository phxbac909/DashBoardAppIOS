struct ChangeIndicator: View {
    let change: Double
    
    var isPositive: Bool {
        change > 0
    }
    
    var body: some View {
        HStack(spacing: 2) {
            Image(systemName: isPositive ? "arrow.up" : "arrow.down")
                .font(.caption2)
            Text(String(format: "%.1f%%", abs(change)))
                .font(.caption2)
                .fontWeight(.semibold)
        }
        .foregroundColor(isPositive ? .green : .red)
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .background(isPositive ? Color.green.opacity(0.1) : Color.red.opacity(0.1))
        .cornerRadius(6)
    }
}
