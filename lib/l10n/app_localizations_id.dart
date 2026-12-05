// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get appearance => 'Tampilan';

  @override
  String get changeLang => 'Bahasa';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get darkModeSub => 'Ubah tema aplikasi';

  @override
  String get account => 'Akun';

  @override
  String get changePass => 'Ubah Password';

  @override
  String get info => 'Informasi';

  @override
  String get about => 'Tentang Aplikasi';

  @override
  String get dangerZone => 'Zona Bahaya';

  @override
  String get deleteAccount => 'Hapus Akun';

  @override
  String get deleteAccountSub => 'Menghapus data permanen';

  @override
  String get cancel => 'Batal';

  @override
  String get save => 'Simpan';

  @override
  String get delete => 'Hapus';

  @override
  String get successDelete => 'Akun berhasil dihapus permanen.';

  @override
  String get successPass => 'Password berhasil diubah!';

  @override
  String get errorOldPass => 'Password lama Anda salah.';

  @override
  String get passOld => 'Password Lama';

  @override
  String get passNew => 'Password Baru';

  @override
  String get passConfirm => 'Konfirmasi Password Baru';

  @override
  String get required => 'Harus diisi';

  @override
  String get minChar => 'Minimal 6 karakter';

  @override
  String get passMismatch => 'Password tidak cocok';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get totalBalance => 'Total Saldo Anda';

  @override
  String get income => 'Uang Masuk';

  @override
  String get expense => 'Uang Keluar';

  @override
  String get transactionHistory => 'Riwayat Transaksi';

  @override
  String get noTransactions => 'Belum ada transaksi.\nKlik tombol + untuk menambah.';

  @override
  String get transactionDeleted => 'Transaksi berhasil dihapus';

  @override
  String get logoutConfirmTitle => 'Konfirmasi Logout';

  @override
  String get logoutConfirmMsg => 'Apakah Anda yakin ingin keluar?';

  @override
  String get yesLogout => 'Ya, Keluar';

  @override
  String get deleteConfirmTitle => 'Konfirmasi Hapus';

  @override
  String deleteConfirmMsg(String label) {
    return 'Anda yakin ingin menghapus transaksi \"$label\"?';
  }

  @override
  String get addTransaction => 'Tambah Transaksi Baru';

  @override
  String get editTransaction => 'Edit Transaksi';

  @override
  String get typeTrans => 'Tipe Transaksi';

  @override
  String get category => 'Kategori';

  @override
  String get categoryEmpty => 'Kategori tidak boleh kosong';

  @override
  String get amount => 'Jumlah (Rp)';

  @override
  String get amountEmpty => 'Jumlah tidak boleh kosong';

  @override
  String get invalidNumber => 'Masukkan angka yang valid';

  @override
  String get descOptional => 'Keterangan (Opsional)';

  @override
  String get date => 'Tanggal';

  @override
  String get saveTrans => 'Simpan Transaksi';

  @override
  String get saving => 'Menyimpan...';

  @override
  String get typeIncome => 'Pemasukan';

  @override
  String get typeExpense => 'Pengeluaran';

  @override
  String get editProfile => 'Edit Profil';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailNotFound => 'Email tidak ditemukan';

  @override
  String get fullNameLabel => 'Nama Lengkap';

  @override
  String get fullNameHint => 'Masukkan nama lengkap Anda';

  @override
  String get fullNameEmpty => 'Nama tidak boleh kosong';

  @override
  String get phoneLabel => 'Nomor Telepon';

  @override
  String get phoneHint => 'Contoh: 08123456789';

  @override
  String get phoneEmpty => 'Telepon tidak boleh kosong';

  @override
  String get saveChanges => 'Simpan Perubahan';

  @override
  String get profileUpdated => 'Profil berhasil diperbarui!';

  @override
  String get profileUpdateFail => 'Gagal memperbarui profil. Coba lagi.';

  @override
  String get errorUserId => 'Error: ID user tidak ditemukan.';

  @override
  String get loginTitle => 'Selamat Datang Kembali';

  @override
  String get loginSubtitle => 'Silakan masuk untuk melanjutkan';

  @override
  String get emailHint => 'Masukkan alamat email Anda';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Masukkan kata sandi Anda';

  @override
  String get loginButton => 'Masuk';

  @override
  String get noAccount => 'Belum punya akun?';

  @override
  String get registerHere => 'Daftar Sekarang';

  @override
  String get invalidEmailFormat => 'Format email tidak valid!';

  @override
  String get passwordMinLength => 'Password minimal 6 karakter!';

  @override
  String get invalidCredentials => 'Email atau password salah!';

  @override
  String get accountInactive => 'Akun Anda belum aktif.';

  @override
  String get loginError => 'Terjadi kesalahan saat login.';

  @override
  String get registerTitle => 'Buat Akun Baru';

  @override
  String get registerSubtitle => 'Lengkapi data untuk mendaftar';

  @override
  String get confirmPasswordLabel => 'Konfirmasi Password';

  @override
  String get confirmPasswordHint => 'Ulangi password Anda';

  @override
  String get registerButton => 'Daftar Sekarang';

  @override
  String get haveAccount => 'Sudah punya akun?';

  @override
  String get loginHere => 'Masuk di sini';

  @override
  String get fillAllFields => 'Semua kolom wajib diisi!';

  @override
  String get registerSuccess => 'Pendaftaran berhasil! Silakan login.';

  @override
  String get registerFailed => 'Gagal mendaftar. Coba lagi nanti.';

  @override
  String get menuHome => 'Beranda';

  @override
  String get menuProfile => 'Profil';

  @override
  String get menuSettings => 'Pengaturan';

  @override
  String get menuLogout => 'Keluar';
}
