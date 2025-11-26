<?php
include('koneksi.php');
$db = new database();

// 1. Ambil kd_barang dari URL
//    Pastikan Anda memanggil cetak2.php dengan URL: cetak2.php?kd_barang=BRG02
$kd_barang = isset($_GET['kd_barang']) ? $_GET['kd_barang'] : die("Kode barang tidak ditemukan.");

// 2. Gunakan fungsi yang mencari persis sesuai Kode Barang
$data_barang = $db->cari_data($kd_barang); 

// 3. Ambil data pertama (yang seharusnya hanya satu)
$x = !empty($data_barang) ? $data_barang[0] : null;

// Cek jika data ditemukan
if ($x === null) {
    die("Data barang tidak ditemukan untuk dicetak.");
}
?>
<!DOCTYPE html>
<html>
<head>
    <title>Cetak Data Barang Satuan</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        h1 { text-align: center; margin-bottom: 30px; }
        table {
            width: 80%;
            margin: 0 auto;
            border-collapse: collapse;
        }
        th, td {
            border: 1px solid black;
            padding: 10px;
            text-align: left;
        }
        .judul-cetak {
            text-align: center;
            margin-top: 50px;
            margin-bottom: 50px;
        }
    </style>
</head>
<body onload="window.print()">
    <div class="judul-cetak">
        <h1>LAPORAN DATA BARANG SATUAN</h1>
        <h2><?php echo strtoupper($x['nama_barang']); ?></h2>
    </div>
    
    <table>
        <tr>
            <th width="30%">Kode Barang</th>
            <td><?php echo $x['kd_barang']; ?></td>
        </tr>
        <tr>
            <th>Nama Barang</th>
            <td><?php echo $x['nama_barang']; ?></td>
        </tr>
        <tr>
            <th>Stok</th>
            <td><?php echo $x['stok']; ?> unit</td>
        </tr>
        <tr>
            <th>Harga Beli</th>
            <td>Rp <?php echo number_format($x['harga_beli'], 0, ',', '.'); ?></td>
        </tr>
        <tr>
            <th>Harga Jual</th>
            <td>Rp <?php echo number_format($x['harga_jual'], 0, ',', '.'); ?></td>
        </tr>
        <?php if (!empty($x['gambar_produk'])): ?>
        <tr>
            <th>Gambar Produk</th>
            <td><img src="gambar/<?php echo $x['gambar_produk']; ?>" style="width: 150px; height: auto;"></td>
        </tr>
        <?php endif; ?>
    </table>
</body>
</html>