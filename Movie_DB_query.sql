USE movie_film_db;

-- Tampilkan seluruh data movie
select * from movies;

-- Tampilkan judul movie dan tahun rilis saja.
select judul, tahun_rilis from movies;

-- Tampilkan movie yang dirilis antara tahun 2015 sampai 2025
select *
from movies
where tahun_rilis between 2015 and 2025;

-- Tampilkan movie dengan rating di atas 8 ATAU durasi lebih dari 150 menit.
select *
from movies
where rating > 8 or durasi > 150;

-- Tampilkan 5 movie dengan rating tertinggi.
select *
from movies
order by rating desc
limit 5;

-- Hitung total user yang terdaftar.
select count(id_user) as total_user
from users;

-- Hitung total movie yang tersedia.
select count(id_movie) as jumlah_filem
from movies;

-- Hitung jumlah movie pada setiap genre. g itu genre mg itu movie genre
select g.nama_genre, COUNT(mg.id_movie) AS jumlah_movie
FROM genres g
left join movie_genres mg ON g.id_genre = mg.id_genre
GROUP BY g.id_genre, g.nama_genre
ORDER BY jumlah_movie DESC;

-- Hitung rata-rata rating movie pada setiap genre.
select g.nama_genre, AVG(m.rating) AS rata_rata_rating
FROM genres g
JOIN movie_genres mg ON g.id_genre = mg.id_genre
JOIN movies m ON mg.id_movie = m.id_movie
GROUP BY g.id_genre, g.nama_genre
ORDER BY rata_rata_rating DESC;

-- Tampilkan genre yang memiliki lebih dari 3 movie.
select g.nama_genre, COUNT(mg.id_movie) AS jumlah_movie
FROM genres g
left join movie_genres mg ON g.id_genre = mg.id_genre
GROUP BY g.id_genre, g.nama_genre
HAVING COUNT(mg.id_movie) > 3
ORDER BY jumlah_movie DESC;

-- Tampilkan daftar movie beserta nama genre.
select m.judul, g.nama_genre
FROM movies m
JOIN movie_genres mg ON m.id_movie = mg.id_movie
JOIN genres g ON mg.id_genre = g.id_genre
ORDER BY m.judul ASC;

-- Tampilkan semua genre meskipun belum memiliki movie.
select g.nama_genre, m.judul
from genres g
LEFT JOIN movie_genres mg ON g.id_genre = mg.id_genre
LEFT JOIN movies m ON mg.id_movie = m.id_movie
order BY g.nama_genre asc;

-- Tampilkan semua user meskipun belum pernah memberikan review.
select u.nama, u.email, r.komentar, r.rating
from users u
LEFT JOIN reviews r ON u.id_user = r.id_user
ORDER BY u.nama ASC;

-- Tampilkan daftar review beserta nama user yang memberikan review.
select u.nama, r.rating, r.komentar
FROM users u
JOIN reviews r ON u.id_user = r.id_user
ORDER BY r.tanggal_review ASC;

-- Tampilkan daftar movie beserta rata-rata rating yang diperoleh.
select m.judul, AVG(r.rating) AS rata_rata_rating
FROM movies m
LEFT JOIN reviews r ON m.id_movie = r.id_movie
GROUP BY m.id_movie, m.judul