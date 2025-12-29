//
//  CategoryChartCard.swift
//  Dashboard
//
//  Created by TTC on 29/12/25.
//


struct CategoryChartCard: View {
    let data: [ChartData]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Sales by Category")
                .font(.headline)
            
            VStack(spacing: 12) {
                ForEach(data) { item in
                    HStack {
                        Text(item.label)
                            .font(.subheadline)
                        Spacer()
                        Text("\(Int(item.value))%")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                    }
                    
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color.gray.opacity(0.2))
                            
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color.purple)
                                .frame(width: geometry.size.width * (item.value / 100))
                        }
                    }
                    .frame(height: 8)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}