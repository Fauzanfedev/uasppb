CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE events (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    date DATETIME NOT NULL,
    location VARCHAR(200) NOT NULL,
    thumbnail VARCHAR(255),
    price INT NOT NULL,
    quota INT NOT NULL,
    sold INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    event_id INT NOT NULL,
    quantity INT NOT NULL,
    total_price INT NOT NULL,
    status ENUM('pending', 'paid', 'cancelled') DEFAULT 'paid',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE
);


INSERT INTO events (title, description, date, location, thumbnail, price, quota, sold) VALUES
('Music Fest Karawang 2025', 'Festival musik terbesar di Karawang dengan lineup band nasional.', '2025-03-12 19:00:00', 'Stadion Singaperbangsa, Karawang', 'img/musicfest.jpg', 150000, 5000, 1200),
('Tech Expo 2025', 'Pameran teknologi terbaru dan seminar dari startup Indonesia.', '2025-04-05 09:00:00', 'Hall Universitas Telkom', 'img/techexpo.jpg', 50000, 2000, 850),
('Karawang Food Carnival', 'Festival kuliner UMKM lokal dengan lebih dari 120 tenant makanan.', '2025-05-17 10:00:00', 'Lapangan Galuh Mas', 'img/foodcarnival.jpg', 30000, 3000, 940),
('Lomba Lari 10K Karawang', 'Event lari 10 kilometer untuk umum dan komunitas olahraga.', '2025-06-10 06:00:00', 'Alun-Alun Karawang', 'img/run10k.jpg', 80000, 1500, 700),
('Workshop UI/UX Design', 'Pelatihan intensif desain antarmuka dan pengalaman pengguna.', '2025-02-25 08:00:00', 'Coworking Space Technopark', 'img/uiux.jpg', 120000, 100, 45),
('Anime Cosplay Day', 'Event cosplay dan lomba kostum dengan hadiah menarik.', '2025-07-14 10:00:00', 'Mall Karawang Central Plaza', 'img/cosplay.jpg', 60000, 800, 390),
('E-Sport Championship 2025', 'Turnamen Esports Mobile Legends tingkat nasional.', '2025-08-03 09:00:00', 'Sport Hall UNSIKA', 'img/esport.jpg', 40000, 2000, 1100),
('Festival Film Pendek', 'Pemutaran film pendek karya sineas muda Indonesia.', '2025-04-22 19:00:00', 'CGV Karawang', 'img/film.jpg', 50000, 300, 150),
('Business Startup Meetup', 'Networking event untuk pelaku startup dan investor.', '2025-09-18 13:00:00', 'Hotel Resinda Karawang', 'img/startup.jpg', 75000, 500, 210),
('Photography Masterclass', 'Kelas fotografi profesional bersama fotografer nasional.', '2025-03-16 09:00:00', 'Studio Foto KMG', 'img/photo.jpg', 90000, 120, 60),
('Karawang Book Fair', 'Pameran buku murah dan talkshow penulis nasional.', '2025-11-02 09:00:00', 'Perpustakaan Daerah Karawang', 'img/bookfair.jpg', 20000, 1500, 530),
('Coding Bootcamp Junior', 'Bootcamp pemrograman dasar untuk pelajar SMA/SMK.', '2025-08-21 08:00:00', 'Lab Komputer UNSIKA', 'img/coding.jpg', 100000, 150, 85),
('Charity Concert 2025', 'Konser amal untuk penggalangan dana bencana alam.', '2025-12-20 19:30:00', 'Stadion Singaperbangsa', 'img/charity.jpg', 130000, 4000, 980),
('Startup Pitching Day', 'Acara presentasi startup ke investor.', '2025-10-11 10:00:00', 'Technopark Karawang', 'img/pitch.jpg', 60000, 300, 130),
('Youth Leadership Seminar', 'Seminar pengembangan kepemimpinan untuk mahasiswa.', '2025-05-04 09:00:00', 'Aula UNSIKA', 'img/leadership.jpg', 40000, 600, 240),
('Karawang Dance Challenge', 'Kompetisi dance modern dan K-pop.', '2025-07-29 15:00:00', 'Mall KCP', 'img/dance.jpg', 35000, 800, 380),
('Digital Marketing Class', 'Pelatihan strategi marketing digital untuk bisnis.', '2025-06-22 08:30:00', 'Coworking Space KWM', 'img/digital.jpg', 95000, 200, 100),
('Healthy Living Expo', 'Pameran produk kesehatan dan senam pagi gratis.', '2025-03-09 07:00:00', 'Alun-Alun Karawang', 'img/health.jpg', 25000, 2000, 760),
('Fashion Week Karawang', 'Fashion show dari brand lokal dan desainer muda.', '2025-09-02 19:00:00', 'Resinda Park', 'img/fashion.jpg', 85000, 700, 350),
('Pet Lovers Gathering', 'Kumpul pecinta hewan dan lomba kostum hewan lucu.', '2025-04-15 09:00:00', 'Taman Galuh Mas', 'img/pet.jpg', 30000, 500, 210);
