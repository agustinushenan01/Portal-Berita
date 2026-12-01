-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 01 Des 2026 pada 15.58
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.5.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_blog_berita`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('portal_berita_cache_user@blog.test|127.0.0.1', 'i:1;', 1796132318),
('portal_berita_cache_user@blog.test|127.0.0.1:timer', 'i:1796132318;', 1796132318);

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Nasional', 'nasional', 'Kumpulan berita seputar nasional.', '2026-12-01 13:18:36', '2026-12-01 13:18:36'),
(2, 'Teknologi', 'teknologi', 'Kumpulan berita seputar teknologi.', '2026-12-01 13:18:36', '2026-12-01 13:18:36'),
(3, 'Ekonomi', 'ekonomi', 'Kumpulan berita seputar ekonomi.', '2026-12-01 13:18:36', '2026-12-01 13:18:36'),
(4, 'Olahraga', 'olahraga', 'Kumpulan berita seputar olahraga.', '2026-12-01 13:18:36', '2026-12-01 13:18:36'),
(5, 'Hiburan', 'hiburan', 'Kumpulan berita seputar hiburan.', '2026-12-01 13:18:36', '2026-12-01 13:18:36');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_12_01_114721_add_two_factor_columns_to_users_table', 1),
(5, '2026_12_01_114722_create_passkeys_table', 1),
(6, '2026_12_01_115225_create_permission_tables', 1),
(7, '2026_12_01_210730_create_categories_table', 2),
(8, '2026_12_01_210757_create_posts_table', 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `passkeys`
--

CREATE TABLE `passkeys` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `credential_id` varchar(255) NOT NULL,
  `credential` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`credential`)),
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `excerpt` text DEFAULT NULL,
  `body` longtext NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_published` tinyint(1) NOT NULL DEFAULT 1,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `posts`
--

INSERT INTO `posts` (`id`, `category_id`, `user_id`, `title`, `slug`, `excerpt`, `body`, `image`, `is_featured`, `is_published`, `published_at`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 'Kampus Lokal Kembangkan Aplikasi Pemantau Kualitas Udara', 'kampus-lokal-kembangkan-aplikasi-pemantau-kualitas-udara', 'Tim mahasiswa teknik informatika merancang sistem pemantauan polusi udara berbasis sensor pintar yang dapat diakses masyarakat secara real-time melalui ponsel.', 'Sekelompok mahasiswa dan dosen dari fakultas teknologi informasi berhasil menciptakan aplikasi pemantau kualitas udara berbasis Internet of Things (IoT). Alat ini mampu mendeteksi tingkat partikel polutan, suhu, serta kelembapan di beberapa titik strategis perkotaan.Data yang dikumpulkan oleh sensor akan langsung dikirimkan ke server pusat dan ditampilkan dalam bentuk grafik interaktif pada aplikasi seluler. Masyarakat dapat melihat indeks standar pencemaran udara sebelum beraktivitas di luar ruangan.Ke depannya, tim pengembang berencana bekerja sama dengan pemerintah daerah untuk memperluas pemasangan titik sensor demi mendukung program kota cerdas dan ramah lingkungan.', 'posts/YkBNuevDIHqKYTuKeCUCH44YFePumoAbJaFALzxw.jpg', 1, 1, '2026-12-01 14:12:23', '2026-12-01 14:12:24', '2026-12-01 14:12:24'),
(2, 1, 1, 'Festival Budaya Nusantara Ramaikan Akhir Pekan di Ibu Kota', 'festival-budaya-nusantara-ramaikan-akhir-pekan-di-ibu-kota', 'Ratusan seniman dari berbagai provinsi menampilkan tarian tradisional, musik daerah, hingga pameran kuliner khas dalam perhelatan budaya tahunan.', 'Perhelatan Festival Budaya Nusantara kembali digelar selama akhir pekan ini di pusat kota dan berhasil menarik ribuan pengunjung dari berbagai kalangan. Acara ini menampilkan parade busana adat serta pertunjukan seni dari 34 provinsi di Indonesia.Selain panggung hiburan utama, panitia juga menyediakan puluhan stan kuliner tradisional dan kerajinan tangan asli daerah. Pengunjung tampak antusias mencicipi hidangan khas sambil menikmati alunan musik tradisional.Kegiatan ini diharapkan mampu memperkenalkan kekayaan warisan budaya bangsa kepada generasi muda sekaligus mendorong geliat pariwisata dan ekonomi kreatif lokal.', 'posts/gnuMez2u34kSkuqg0F9YSx6H0zaBuhoC2AyeJ9ev.jpg', 1, 1, '2026-12-01 14:14:14', '2026-12-01 14:14:14', '2026-12-01 14:14:14'),
(3, 5, 1, 'Konser Musik Amal Galang Dana untuk Pendidikan Anak', 'konser-musik-amal-galang-dana-untuk-pendidikan-anak', 'Sejumlah musisi papan atas berkolaborasi dalam konser amal bertajuk Nada Harapan untuk membantu fasilitas belajar anak-anak di daerah terpencil.', 'Sebuah konser musik amal bertajuk Nada Harapan sukses digelar pada Sabtu malam dengan dihadiri ribuan penonton. Acara ini mempertemukan berbagai musisi lintas genre dalam satu panggung untuk menggalang donasi pendidikan.Seluruh hasil penjualan tiket dan sumbangan yang terkumpul selama acara akan disalurkan untuk membangun perpustakaan serta menyediakan perlengkapan sekolah bagi anak-anak di wilayah pelosok.Para penampil menyampaikan rasa bangga dapat berkontribusi langsung melalui karya musik, sementara penonton memberikan apresiasi tinggi atas konsep acara yang menghibur sekaligus penuh kepedulian sosial.', 'posts/wOQ5Bsf7PZwCt4TiOlXXUMIoL5Yq6EP5KtXiv2Dc.webp', 1, 1, '2026-12-01 14:15:00', '2026-12-01 14:15:00', '2026-12-01 14:15:00'),
(4, 4, 1, 'Tim Muda Daerah Juarai Turnamen Sepak Bola Antarprovinsi', 'tim-muda-daerah-juarai-turnamen-sepak-bola-antarprovinsi', 'Tampil solid sejak menit awal, kesebelasan muda daerah berhasil mengamankan gelar juara setelah menang tipis 2-1 pada laga final yang berlangsung sengit.', 'Kesebelasan sepak bola usia muda berhasil menorehkan prestasi membanggakan dengan menjuarai turnamen antarprovinsi tahun ini. Pada pertandingan final, mereka sukses menundukkan lawan tangguh dengan skor akhir 2-1.Gol kemenangan tercipta pada babak kedua melalui skema serangan balik cepat yang gagal diantisipasi barisan pertahanan lawan. Permainan disiplin dan kerja sama tim menjadi kunci utama keberhasilan skuad asuhan pelatih lokal tersebut.Kemenangan ini disambut meriah oleh para pendukung dan menjadi modal berharga bagi para pemain muda untuk melangkah ke jenjang kompetisi nasional yang lebih tinggi.', 'posts/zl0hSouptYHU4LRg2ZHXUh9FaMO3T0f5ZlSXRuhA.jpg', 1, 1, '2026-12-01 14:15:48', '2026-12-01 14:15:49', '2026-12-01 14:15:49'),
(5, 3, 1, 'UMKM Digital Tumbuh Pesat, Transaksi Daring Naik Dua Kali Lipat', 'umkm-digital-tumbuh-pesat-transaksi-daring-naik-dua-kali-lipat', 'Pemanfaatan lokapasar dan pembayaran digital mendorong peningkatan omzet pelaku usaha mikro, kecil, dan menengah sepanjang kuartal terakhir.', 'Transformasi digital di sektor usaha mikro, kecil, dan menengah (UMKM) menunjukkan hasil yang sangat positif. Laporan terbaru mencatat bahwa volume transaksi daring mengalami peningkatan hingga dua kali lipat dibandingkan periode yang sama tahun lalu.Banyak pelaku usaha kini aktif memanfaatkan media sosial, lokapasar, serta sistem pembayaran nontunai berbasis kode QR untuk menjangkau konsumen yang lebih luas di luar daerah mereka.Program pendampingan literasi digital dan kemudahan akses permodalan disebut menjadi faktor pendorong utama yang membuat UMKM semakin percaya diri bersaing di pasar digital.', 'posts/jZnHs4vPjvuC4SYExcrF4WzTsOXfqucnq4HWNx2Y.jpg', 0, 1, '2026-12-01 14:16:48', '2026-12-01 14:16:48', '2026-12-01 14:16:48'),
(6, 1, 1, 'Wisata Pegunungan Jadi Pilihan Favorit Libur Panjang Akhir Tahun', 'wisata-pegunungan-jadi-pilihan-favorit-libur-panjang-akhir-tahun', 'Kawasan wisata dataran tinggi mencatat lonjakan pemesanan penginapan seiring meningkatnya minat wisatawan mencari suasana alam yang sejuk.', 'Menjelang libur panjang akhir tahun, destinasi wisata alam di kawasan pegunungan mulai dipadati wisatawan domestik. Tingkat hunian vila dan penginapan di sejumlah titik wisata dataran tinggi dilaporkan sudah terisi lebih dari delapan puluh persen.Udara yang sejuk, pemandangan alam yang asri, serta hadirnya berbagai area berkemah modern menjadi daya tarik utama bagi wisatawan keluarga maupun anak muda.Pengelola kawasan wisata mengimbau para pengunjung untuk tetap menjaga kebersihan lingkungan serta mempersiapkan kondisi kendaraan dengan baik sebelum melintasi jalur pegunungan.', 'posts/lFpRVsEYZrpgjEYtkzh66OSCBJUYleynlaAQDagx.jpg', 0, 1, '2026-12-01 14:17:29', '2026-12-01 14:17:29', '2026-12-01 14:17:29'),
(7, 2, 1, 'Startup Pertanian Perkenalkan Sensor Tanah Berbasis IoT', 'startup-pertanian-perkenalkan-sensor-tanah-berbasis-iot', 'Inovasi teknologi pertanian membantu petani mengukur kadar air dan nutrisi tanah secara akurat guna meningkatkan hasil panen.', 'Sebuah perusahaan rintisan di bidang agritech memperkenalkan perangkat sensor tanah pintar yang dirancang khusus untuk membantu petani mengelola lahan pertanian secara lebih efisien.Perangkat yang ditancapkan ke tanah tersebut dapat mengukur tingkat keasaman, kelembapan, dan unsur hara secara otomatis. Rekomendasi jadwal penyiraman dan pemupukan kemudian dikirimkan langsung ke ponsel petani.Uji coba di beberapa lahan hortikultura membuktikan bahwa penggunaan teknologi ini mampu menghemat penggunaan air dan pupuk sekaligus meningkatkan kualitas hasil panen secara signifikan.', 'posts/DmVbD11Fmphle5FK1NtBorLLPP6RP2XvbumakBsE.jpg', 0, 1, '2026-12-01 14:18:04', '2026-12-01 14:18:04', '2026-12-01 14:18:04'),
(8, 4, 1, 'Atlet Pelajar Raih Medali Emas Kejuaraan Renang Nasional', 'atlet-pelajar-raih-medali-emas-kejuaraan-renang-nasional', 'Perenang muda berbakat sukses memecahkan rekor pribadi pada nomor gaya bebas 100 meter dalam ajang kejuaraan tingkat nasional.', 'Prestasi gemilang kembali ditorehkan oleh atlet pelajar di cabang olahraga renang. Bertanding pada nomor gaya bebas 100 meter putra, ia berhasil menyentuh garis finis tercepat dan membawa pulang medali emas.Catatan waktu yang diraihnya kali ini sekaligus memecahkan rekor pribadinya selama mengikuti sesi pemusatan latihan daerah dalam enam bulan terakhir.Pelatih menyampaikan bahwa kedisiplinan latihan pagi dan sore hari menjadi kunci konsistensi performa sang atlet sehingga mampu tampil maksimal di partai puncak.', 'posts/BApSCfyDJJbhha1CkJeH7uqyukks4BJrOWLPns9j.jpg', 0, 1, '2026-12-01 14:18:37', '2026-12-01 14:18:37', '2026-12-01 14:18:37');

-- --------------------------------------------------------

--
-- Struktur dari tabel `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'web', '2026-12-01 12:13:06', '2026-12-01 12:13:06');

-- --------------------------------------------------------

--
-- Struktur dari tabel `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('upd8AbqPn6FqS0V1lUVDxj9M3q9TzDd4ImjjfCSJ', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoibUd0ajNRUmsxaHZadlkzR1lEbFpoYzFJQm1qR0xXeDMyZ3c5a0Q4OSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiMjNiMTBiY2VkZWI1ZjFhZmVkZjViYzQ1ZDAwZWExMWIwMjUzNDVjYjRkN2U4YWM3MDBlMTU2ZDExMGVlYjBjMiI7fQ==', 1796140529);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', 'admin@blog.test', NULL, '$2y$12$Q4/.C78mramft21qyyTL9uGCbXVWnOtneo62MY5QmhT5CAufgS1G.', NULL, NULL, NULL, NULL, '2026-12-01 12:13:06', '2026-12-01 12:13:06'),
(2, 'User Biasa', 'user@blog.test', NULL, '$2y$12$rrUrIy9k0LHbvbfcHfFQwuk2tZmXYtulVkbQVBaL0zD1B346SHpfa', NULL, NULL, NULL, NULL, '2026-12-01 12:13:07', '2026-12-01 12:13:07');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indeks untuk tabel `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indeks untuk tabel `passkeys`
--
ALTER TABLE `passkeys`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `passkeys_credential_id_unique` (`credential_id`),
  ADD KEY `passkeys_user_id_index` (`user_id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indeks untuk tabel `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `posts_slug_unique` (`slug`),
  ADD KEY `posts_category_id_foreign` (`category_id`),
  ADD KEY `posts_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indeks untuk tabel `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `passkeys`
--
ALTER TABLE `passkeys`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `passkeys`
--
ALTER TABLE `passkeys`
  ADD CONSTRAINT `passkeys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
