INSERT INTO makan (id_itinerary, id_restoran)
SELECT 
    i.id_itinerary,
    r.id_restoran
FROM itinerary i
JOIN restoran r ON i.tempat = r.nama_restoran
WHERE i.jenis_aktivitas = 'makan';
