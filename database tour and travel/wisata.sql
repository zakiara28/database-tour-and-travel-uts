INSERT INTO wisata (id_itinerary, id_destinasi)
SELECT 
    i.id_itinerary,
    d.id_destinasi
FROM itinerary i
JOIN destinasi d ON i.tempat = d.nama_destinasi
WHERE i.jenis_aktivitas = 'wisata';
