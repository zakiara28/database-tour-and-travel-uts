
UPDATE transaksi
SET total_harga = sub.total
FROM (
    SELECT t.id_transaksi, 
           p.harga_paket * t.jumlah_paket + tr.harga AS total
    FROM transaksi t
    JOIN paket p ON t.id_paket = p.id_paket
    LEFT JOIN transportasi tr ON t.id_transportasi = tr.id_transportasi
) AS sub
WHERE transaksi.id_transaksi = sub.id_transaksi;
