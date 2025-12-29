//
//  AdaptiveChartsSection.swift
//  Dashboard
//
//  Created by TTC on 29/12/25.
//


struct AdaptiveChartsSection: View {
    @ObservedObject var viewModel: DashboardViewModel
    @Environment(\.horizontalSizeClass) var horizontalSize
    @Environment(\.verticalSizeClass) var verticalSize
    
    var useStackLayout: Bool {
        horizontalSize == .compact
    }
    
    var body: some View {
        if useStackLayout {
            VStack(spacing: 16) {
                SalesChartCard(data: viewModel.salesData)
                CategoryChartCard(data: viewModel.categoryData)
            }
        } else {
            HStack(spacing: 16) {
                SalesChartCard(data: viewModel.salesData)
                CategoryChartCard(data: viewModel.categoryData)
            }
        }
    }
}