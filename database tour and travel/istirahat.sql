INSERT INTO istirahat (id_itinerary, id_hotel)
SELECT 
    i.id_itinerary,
    h.id_hotel
FROM itinerary i
JOIN hotel h ON i.tempat = h.nama_hotel
WHERE i.jenis_aktivitas = 'istirahat';
