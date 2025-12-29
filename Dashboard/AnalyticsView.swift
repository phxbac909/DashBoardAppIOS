struct AnalyticsView: View {
    @ObservedObject var viewModel: DashboardViewModel
    @Environment(\.horizontalSizeClass) var horizontalSize
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                HStack {
                    Text("Analytics")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top)
                
                SalesChartCard(data: viewModel.salesData)
                    .padding(.horizontal)
                
                CategoryChartCard(data: viewModel.categoryData)
                    .padding(.horizontal)
                
                Spacer()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}