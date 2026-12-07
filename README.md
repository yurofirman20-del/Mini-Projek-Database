# Movie Film Database - MySQL

## 📌 Deskripsi Project

Project ini merupakan latihan SQL menggunakan MySQL 8.0 dengan studi kasus database film. Database ini digunakan untuk menyimpan dan mengelola informasi film, genre, pengguna, serta review atau rating film.

Project ini dibuat untuk mempelajari dasar-dasar SQL hingga penggunaan JOIN dan fungsi agregasi dalam pengolahan data.

## 🛠️ Teknologi

- MySQL 8.0
- MySQL Workbench
- SQL

## 📂 Database

Nama database: `movie_film_db`

Database ini memiliki 5 tabel utama:

| Tabel | Deskripsi |
|---|---|
| `movies` | Menyimpan data film |
| `genres` | Menyimpan kategori genre film |
| `movie_genres` | Menghubungkan film dengan genre |
| `users` | Menyimpan data pengguna |
| `reviews` | Menyimpan rating dan komentar film |

## 🔗 Relasi Antar Tabel

- `movies` berelasi dengan `movie_genres` melalui `id_movie`.
- `genres` berelasi dengan `movie_genres` melalui `id_genre`.
- `users` berelasi dengan `reviews` melalui `id_user`.
- `movies` berelasi dengan `reviews` melalui `id_movie`.

## 📚 SQL Query

### 1. Menampilkan Seluruh Data Movie

```sql
select * from movies;
```

### 2. Menampilkan Judul Movie dan Tahun Rilis

```sql
select judul, tahun_rilis from movies;
```

### 3. Movie yang Dirilis Tahun 2015–2025

```sql
select *
from movies
where tahun_rilis between 2015 and 2025;
```

### 4. Movie dengan Rating di Atas 8 atau Durasi Lebih dari 150 Menit

```sql
select *
from movies
where rating > 8 or durasi > 150;
```

### 5. Menampilkan 5 Movie dengan Rating Tertinggi

```sql
select *
from movies
order by rating desc
limit 5;
```

### 6. Menghitung Total User

```sql
select count(id_user) as total_user
from users;
```

### 7. Menghitung Total Movie

```sql
select count(id_movie) as jumlah_filem
from movies;
```

### 8. Menghitung Jumlah Movie pada Setiap Genre

```sql
select g.nama_genre, COUNT(mg.id_movie) AS jumlah_movie
FROM genres g
left join movie_genres mg ON g.id_genre = mg.id_genre
GROUP BY g.id_genre, g.nama_genre
ORDER BY jumlah_movie DESC;
```

### 9. Menghitung Rata-rata Rating Movie pada Setiap Genre

```sql
select g.nama_genre, AVG(m.rating) AS rata_rata_rating
FROM genres g
JOIN movie_genres mg ON g.id_genre = mg.id_genre
JOIN movies m ON mg.id_movie = m.id_movie
GROUP BY g.id_genre, g.nama_genre
ORDER BY rata_rata_rating DESC;
```

### 10. Menampilkan Genre yang Memiliki Lebih dari 3 Movie

```sql
select g.nama_genre, COUNT(mg.id_movie) AS jumlah_movie
FROM genres g
left join movie_genres mg ON g.id_genre = mg.id_genre
GROUP BY g.id_genre, g.nama_genre
HAVING COUNT(mg.id_movie) > 3
ORDER BY jumlah_movie DESC;
```

### 11. Menampilkan Daftar Movie Beserta Nama Genre

```sql
select m.judul, g.nama_genre
FROM movies m
JOIN movie_genres mg ON m.id_movie = mg.id_movie
JOIN genres g ON mg.id_genre = g.id_genre
ORDER BY m.judul ASC;
```

### 12. Menampilkan Semua Genre Meskipun Belum Memiliki Movie

```sql
select g.nama_genre, m.judul
from genres g
LEFT JOIN movie_genres mg ON g.id_genre = mg.id_genre
LEFT JOIN movies m ON mg.id_movie = m.id_movie
order BY g.nama_genre asc;
```

### 13. Menampilkan Semua User Meskipun Belum Pernah Memberikan Review

```sql
select u.nama, u.email, r.komentar, r.rating
from users u
LEFT JOIN reviews r ON u.id_user = r.id_user
ORDER BY u.nama ASC;
```

### 14. Menampilkan Review Beserta Nama User

```sql
select u.nama, r.rating, r.komentar
FROM users u
JOIN reviews r ON u.id_user = r.id_user
ORDER BY r.tanggal_review ASC;
```

### 15. Menampilkan Movie Beserta Rata-rata Rating

```sql
select m.judul, AVG(r.rating) AS rata_rata_rating
FROM movies m
LEFT JOIN reviews r ON m.id_movie = r.id_movie
GROUP BY m.id_movie, m.judul;
```

## 📖 Materi yang Dipelajari

Beberapa materi SQL yang digunakan dalam project ini:

- SELECT
- WHERE
- BETWEEN
- AND / OR
- ORDER BY
- LIMIT
- COUNT()
- AVG()
- GROUP BY
- HAVING
- INNER JOIN
- LEFT JOIN
- Aggregate Functions
- Table Relationships

## 🚀 Cara Menjalankan Project

1. Install MySQL dan MySQL Workbench.
2. Download atau clone repository ini.
3. Buka file `MOVIE_FILM_DB.sql` melalui MySQL Workbench.
4. Jalankan file SQL untuk membuat database beserta tabel dan data.
5. Jalankan query latihan SQL yang tersedia.

## 🎯 Tujuan Project

Project ini dibuat sebagai bagian dari proses pembelajaran SQL untuk memahami cara mengambil, menghubungkan, menghitung, dan menganalisis data menggunakan MySQL.

---

**Author:** Euro Firmansyah

**Database:** Movie Film Database

**Tools:** MySQL 8.0 & MySQL Workbench
