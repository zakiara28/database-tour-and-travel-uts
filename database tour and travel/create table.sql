CREATE TABLE wisatawan (
    id_wisatawan SERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    tanggal_lahir DATE,
    no_telepon VARCHAR(15),
    email VARCHAR(100),
    alamat TEXT,
    tanggal_daftar DATE DEFAULT CURRENT_DATE
);

CREATE TABLE karyawan (
    id_karyawan SERIAL PRIMARY KEY,
    nama_karyawan VARCHAR(100) NOT NULL,
    no_telepon VARCHAR(15),
    role VARCHAR(50)
);

CREATE TABLE transportasi (
    id_transportasi SERIAL PRIMARY KEY,
    nama VARCHAR(100),
    harga NUMERIC(12,2),
    kapasitas INT
);

CREATE TABLE hotel (
    id_hotel SERIAL PRIMARY KEY,
    nama_hotel VARCHAR(100),
    lokasi VARCHAR(100),
    jenis_kamar VARCHAR(50),
    kapasitas INT
);

CREATE TABLE restoran (
    id_restoran SERIAL PRIMARY KEY,
    nama_restoran VARCHAR(100),
    lokasi VARCHAR(100)
);
CREATE TABLE destinasi (
    id_destinasi SERIAL PRIMARY KEY,
    nama_destinasi VARCHAR(100),
    jam_operasional VARCHAR(50),
    deskripsi TEXT,
    lokasi VARCHAR(100)
);

CREATE TABLE paket (
    id_paket SERIAL PRIMARY KEY,
    nama VARCHAR(100),
    harga_paket NUMERIC(12,2),
    kota_keberangkatan VARCHAR(100),
    kota_tujuan VARCHAR(100),
    jangka_waktu INT
);

CREATE TABLE itinerary (
    id_itinerary SERIAL PRIMARY KEY,
    id_paket INT REFERENCES paket(id_paket) ON DELETE CASCADE,
    hari_ke INT,
    jam_mulai TIME,
    jam_selesai TIME,
    jenis_aktivitas VARCHAR(100),
    tempat VARCHAR(100)
);

CREATE TABLE istirahat (
    id_itinerary INT REFERENCES itinerary(id_itinerary) ON DELETE CASCADE,
    id_hotel INT REFERENCES hotel(id_hotel) ON DELETE CASCADE,
    PRIMARY KEY (id_itinerary, id_hotel)
);

CREATE TABLE makan (
    id_itinerary INT REFERENCES itinerary(id_itinerary) ON DELETE CASCADE,
    id_restoran INT REFERENCES restoran(id_restoran) ON DELETE CASCADE,
    PRIMARY KEY (id_itinerary, id_restoran)
);

CREATE TABLE wisata (
    id_itinerary INT REFERENCES itinerary(id_itinerary) ON DELETE CASCADE,
    id_destinasi INT REFERENCES destinasi(id_destinasi) ON DELETE CASCADE,
    PRIMARY KEY (id_itinerary, id_destinasi)
);

CREATE TABLE transaksi (
    id_transaksi SERIAL PRIMARY KEY,
    id_wisatawan INT REFERENCES wisatawan(id_wisatawan) ON DELETE CASCADE,
    id_paket INT REFERENCES paket(id_paket) ON DELETE SET NULL,
    id_transportasi INT REFERENCES transportasi(id_transportasi) ON DELETE SET NULL,
    id_karyawan INT REFERENCES karyawan(id_karyawan) ON DELETE SET NULL,
    jumlah_paket INT,
    total_harga NUMERIC(12,2),
    tanggal_transaksi DATE DEFAULT CURRENT_DATE,
    tanggal_booking DATE,
    tanggal_keberangkatan DATE,
    status_pembayaran VARCHAR(50)
);
