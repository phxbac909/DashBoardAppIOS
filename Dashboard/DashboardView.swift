struct DashboardView: View {
    @ObservedObject var viewModel: DashboardViewModel
    @Environment(\.horizontalSizeClass) var horizontalSize
    
    var columns: [GridItem] {
        if horizontalSize == .compact {
            return [GridItem(.flexible()), GridItem(.flexible())]
        } else {
            return [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]
        }
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Dashboard")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        Text("Welcome back!")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top)
                
                // Metrics Grid
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(viewModel.metrics) { metric in
                        MetricCard(metric: metric)
                    }
                }
                .padding(.horizontal)
                
                // Charts Section
                AdaptiveChartsSection(viewModel: viewModel)
                    .padding(.horizontal)
                
                Spacer()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
