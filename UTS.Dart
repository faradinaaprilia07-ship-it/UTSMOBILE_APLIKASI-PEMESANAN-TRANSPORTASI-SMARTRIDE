// KELAS ABSTRAK TRANSPORTASI
abstract class Transportasi {
  String id, nama;         
  double _tarifDasar;       
  int kapasitas;            
  // Constructor 
  Transportasi(this.id, this.nama, this._tarifDasar, this.kapasitas);
  // Getter untuk mengakses tarif dasar dari luar kelas
  double get tarifDasar => _tarifDasar;
  // Method abstrak (belum ada isi → wajib di-override di kelas turunan)
  double hitungTarif(int jmlPenumpang);
}
// KELAS TAKSI (turunan Transportasi)
class Taksi extends Transportasi {
  double jarak; 
  // Constructor 
  Taksi(super.id, super.nama, super._tarifDasar, super.kapasitas, this.jarak);
  @override
  double hitungTarif(int j) => tarifDasar * jarak;
}
// KELAS BUS (turunan Transportasi)
class Bus extends Transportasi {
  bool adaWifi; 
  Bus(super.id, super.nama, super._tarifDasar, super.kapasitas, this.adaWifi);
  @override
  double hitungTarif(int j) => (tarifDasar * j) + (adaWifi ? 5000 : 0);
}
// KELAS PESAWAT (turunan Transportasi)
class Pesawat extends Transportasi {
  String kelas; 
  Pesawat(super.id, super.nama, super._tarifDasar, super.kapasitas, this.kelas);
  @override
  double hitungTarif(int j) =>
      tarifDasar * j * (kelas == "Bisnis" ? 1.5 : 1.0);
}
// KELAS PEMESANAN
class Pemesanan {
  String idPemesanan, namaPelanggan;  // ID dan nama pelanggan
  Transportasi t;                     // Objek transportasi yang dipesan
  int jmlPenumpang;                   // Jumlah penumpang
  double total;                       // Total biaya perjalanan
  // Constructor
  Pemesanan(this.idPemesanan, this.namaPelanggan, this.t, this.jmlPenumpang, this.total);
  // Method untuk mencetak struk ke layar
  void cetakStruk() => print(
      "$idPemesanan | ${t.nama} | $namaPelanggan | Penumpang:$jmlPenumpang | Total: Rp${total.toStringAsFixed(0)}");
}
// FUNGSI GLOBAL: buatPemesanan()
// Membuat objek pemesanan baru dengan menghitung total tarif otomatis
Pemesanan buatPemesanan(Transportasi t, String nama, int j, String id) =>
    Pemesanan(id, nama, t, j, t.hitungTarif(j));
// FUNGSI GLOBAL: tampilSemua()
// Menampilkan semua data riwayat pemesanan
void tampilSemua(List<Pemesanan> list) {
  print("\n=== Riwayat Pemesanan ===");
  for (var p in list) p.cetakStruk(); // Memanggil cetakStruk() untuk tiap pemesanan
}
// FUNGSI MAIN()
void main() {
  // Membuat objek transportasi
  var taksi = Taksi("T01", "Taksi BlueBird", 7500, 4, 10);      // jarak = 10 km
  var bus = Bus("B01", "Bus TransJakarta", 3500, 40, true);     // ada wifi
  var pesawat = Pesawat("P01", "Garuda Indonesia", 1200000, 150, "Bisnis");
  // Membuat daftar/list untuk menyimpan semua pemesanan
  var daftar = [
    buatPemesanan(taksi, "Hailda", 1, "PM01"),  // Pemesanan 1
    buatPemesanan(bus, "Salsa", 10, "PM02"),   // Pemesanan 2
    buatPemesanan(pesawat, "Faradina", 2, "PM03") // Pemesanan 3
  ];
  // Menampilkan seluruh riwayat pemesanan
  tampilSemua(daftar);
}
