import SwiftUI

struct DiamondPackage: Identifiable {
    let id = UUID()
    let amount: Int
    let price: String
}

struct ContentView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("Dasbor", systemImage: "chart.pie.fill")
                }
            
            TopUpView()
                .tabItem {
                    Label("Top-Up", systemImage: "gamecontroller.fill")
                }
            
            SettingsView()
                .tabItem {
                    Label("Pengaturan", systemImage: "gearshape.fill")
                }
        }
        .accentColor(.orange)
        .preferredColorScheme(.dark)
    }
}

struct DashboardView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    StatCard(title: "Total Transaksi", value: "142", color: .orange)
                    StatCard(title: "Diamond Terjual", value: "45.000", color: .blue)
                    StatCard(title: "Pendapatan", value: "Rp 4.250.000", color: .green)
                    
                    VStack(alignment: .leading) {
                        Text("Transaksi Terbaru")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        List {
                            TransactionRow(id: "123456789", item: "720 Diamond", status: "Sukses", color: .green)
                            TransactionRow(id: "987654321", item: "140 Diamond", status: "Sukses", color: .green)
                            TransactionRow(id: "555666777", item: "Member Mingguan", status: "Proses", color: .yellow)
                        }
                        .listStyle(PlainListStyle())
                        .frame(height: 250)
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("FF Panel")
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                Text(value)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(color)
            }
            Spacer()
        }
        .padding()
        .background(Color(UIColor.systemGray6))
        .cornerRadius(10)
        .padding(.horizontal)
    }
}

struct TransactionRow: View {
    let id: String
    let item: String
    let status: String
    let color: Color
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(id).font(.headline)
                Text(item).font(.subheadline).foregroundColor(.gray)
            }
            Spacer()
            Text(status)
                .font(.caption)
                .padding(5)
                .background(color.opacity(0.2))
                .foregroundColor(color)
                .cornerRadius(5)
        }
    }
}

struct TopUpView: View {
    @State private var playerId: String = ""
    @State private var selectedPackage: UUID?
    @State private var paymentMethod: String = "QRIS"
    @State private var showAlert = false
    
    let packages = [
        DiamondPackage(amount: 5, price: "Rp 1.000"),
        DiamondPackage(amount: 12, price: "Rp 2.000"),
        DiamondPackage(amount: 50, price: "Rp 8.000"),
        DiamondPackage(amount: 70, price: "Rp 10.000"),
        DiamondPackage(amount: 140, price: "Rp 20.000"),
        DiamondPackage(amount: 720, price: "Rp 100.000")
    ]
    
    let methods = ["QRIS", "DANA", "GoPay", "OVO"]
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    VStack(alignment: .leading) {
                        Text("1. Masukkan ID Player")
                            .font(.headline)
                        TextField("Contoh: 123456789", text: $playerId)
                            .keyboardType(.numberPad)
                            .padding()
                            .background(Color(UIColor.systemGray6))
                            .cornerRadius(8)
                    }
                    
                    VStack(alignment: .leading) {
                        Text("2. Pilih Nominal")
                            .font(.headline)
                        
                        LazyVGrid(columns: columns, spacing: 15) {
                            ForEach(packages) { pkg in
                                VStack {
                                    Text("\(pkg.amount) 💎")
                                        .font(.title3)
                                        .fontWeight(.bold)
                                    Text(pkg.price)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(selectedPackage == pkg.id ? Color.orange.opacity(0.2) : Color(UIColor.systemGray6))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(selectedPackage == pkg.id ? Color.orange : Color.clear, lineWidth: 2)
                                )
                                .cornerRadius(10)
                                .onTapGesture {
                                    selectedPackage = pkg.id
                                }
                            }
                        }
                    }
                    
                    VStack(alignment: .leading) {
                        Text("3. Metode Pembayaran")
                            .font(.headline)
                        Picker("Metode", selection: $paymentMethod) {
                            ForEach(methods, id: \.self) {
                                Text($0)
                            }
                        }
                        .pickerStyle(SegmentedPickerStyle())
                    }
                    
                    Button(action: {
                        showAlert = true
                    }) {
                        Text("Proses Top-Up")
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange)
                            .cornerRadius(10)
                    }
                    .alert(isPresented: $showAlert) {
                        Alert(
                            title: Text("Status Transaksi"),
                            message: Text("Pesanan untuk ID \(playerId) sedang diproses menggunakan \(paymentMethod)."),
                            dismissButton: .default(Text("Tutup"))
                        )
                    }
                }
                .padding()
            }
            .navigationTitle("Layanan Top-Up")
        }
    }
}

struct SettingsView: View {
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Akun Admin")) {
                    Text("Profil")
                    Text("Ubah Kata Sandi")
                }
                Section(header: Text("Sistem")) {
                    Text("Riwayat Saldo")
                    Text("Pengaturan Harga")
                }
            }
            .navigationTitle("Pengaturan")
        }
    }
}
