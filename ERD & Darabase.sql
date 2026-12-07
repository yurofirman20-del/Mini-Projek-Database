CREATE TABLE `users` (
  `id_user` int PRIMARY KEY AUTO_INCREMENT,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) UNIQUE NOT NULL,
  `password` varchar(255) NOT NULL
);

CREATE TABLE `movies` (
  `id_movie` int PRIMARY KEY AUTO_INCREMENT,
  `judul` varchar(150) NOT NULL,
  `tahun_rilis` int NOT NULL,
  `durasi` int NOT NULL,
  `rating` decimal(3,1) DEFAULT 0
);

CREATE TABLE `genres` (
  `id_genre` int PRIMARY KEY AUTO_INCREMENT,
  `nama_genre` varchar(100) NOT NULL
);

CREATE TABLE `movie_genres` (
  `id_movie` int NOT NULL,
  `id_genre` int NOT NULL,
  PRIMARY KEY (`id_movie`, `id_genre`)
);

CREATE TABLE `reviews` (
  `id_review` int PRIMARY KEY AUTO_INCREMENT,
  `id_user` int NOT NULL,
  `id_movie` int NOT NULL,
  `rating` decimal(2,1) NOT NULL,
  `komentar` text,
  `tanggal_review` date
);

ALTER TABLE `movie_genres` ADD FOREIGN KEY (`id_movie`) REFERENCES `movies` (`id_movie`);

ALTER TABLE `movie_genres` ADD FOREIGN KEY (`id_genre`) REFERENCES `genres` (`id_genre`);

ALTER TABLE `reviews` ADD FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`);

ALTER TABLE `reviews` ADD FOREIGN KEY (`id_movie`) REFERENCES `movies` (`id_movie`);
