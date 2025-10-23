-- Buat urutan acak hotel
WITH random_hotel AS (
    SELECT nama_hotel, ROW_NUMBER() OVER (ORDER BY random()) AS rn
    FROM hotel
),
itinerary_istirahat AS (
    SELECT i.id_itinerary, ROW_NUMBER() OVER (ORDER BY i.id_itinerary) AS rn
    FROM itinerary i
    WHERE i.jenis_aktivitas = 'istirahat'
)
UPDATE itinerary i
SET tempat = rh.nama_hotel
FROM random_hotel rh
JOIN itinerary_istirahat ii ON rh.rn = ((ii.rn - 1) % (SELECT COUNT(*) FROM hotel)) + 1
WHERE i.id_itinerary = ii.id_itinerary;

-- =======================
-- 1. Makan (restoran)
-- =======================
WITH random_resto AS (
    SELECT nama_restoran, ROW_NUMBER() OVER (ORDER BY random()) AS rn
    FROM restoran
),
itinerary_makan AS (
    SELECT i.id_itinerary, ROW_NUMBER() OVER (ORDER BY i.id_itinerary) AS rn
    FROM itinerary i
    WHERE i.jenis_aktivitas = 'makan'
)
UPDATE itinerary i
SET tempat = rr.nama_restoran
FROM random_resto rr
JOIN itinerary_makan im ON rr.rn = ((im.rn - 1) % (SELECT COUNT(*) FROM restoran)) + 1
WHERE i.id_itinerary = im.id_itinerary;


-- =======================
-- 2. Wisata (destinasi)
-- =======================
WITH random_dest AS (
    SELECT nama_destinasi, ROW_NUMBER() OVER (ORDER BY random()) AS rn
    FROM destinasi
),
itinerary_wisata AS (
    SELECT i.id_itinerary, ROW_NUMBER() OVER (ORDER BY i.id_itinerary) AS rn
    FROM itinerary i
    WHERE i.jenis_aktivitas = 'wisata'
)
UPDATE itinerary i
SET tempat = rd.nama_destinasi
FROM random_dest rd
JOIN itinerary_wisata iw ON rd.rn = ((iw.rn - 1) % (SELECT COUNT(*) FROM destinasi)) + 1
WHERE i.id_itinerary = iw.id_itinerary;

