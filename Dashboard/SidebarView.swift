struct SidebarView: View {
    @Binding var selectedTab: Int
    
    var body: some View {
        List(selection: $selectedTab) {
            Section("Main") {
                Label("Dashboard", systemImage: "chart.bar.fill")
                    .tag(0)
                Label("Analytics", systemImage: "chart.line.uptrend.xyaxis")
                    .tag(1)
            }
            
            Section("Settings") {
                Label("Settings", systemImage: "gear")
                    .tag(2)
            }
        }
        .navigationTitle("Dashboard")
    }
}