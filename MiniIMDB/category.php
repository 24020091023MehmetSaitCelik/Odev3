<?php
require_once 'db.php';

// Gelen kategori ID'sini güvenli bir şekilde alıyoruz
$genreId = intval($_GET['genreId'] ?? 0);

// Üst menü için tüm kategorileri tekrar çekiyoruz
$genres = $db->query("SELECT * FROM genres")->fetchAll();

// Seçilen kategorinin adını bulalım
$genreStmt = $db->prepare("SELECT tur_adi FROM genres WHERE id = ?");
$genreStmt->execute([$genreId]);
$currentGenre = $genreStmt->fetch();

// Sadece bu kategoriye ait olan filmleri çekiyoruz (JOIN ile tür adını da alarak)
$stmt = $db->prepare("SELECT m.*, g.tur_adi FROM movies m 
                      LEFT JOIN genres g ON m.tur_id = g.id 
                      WHERE m.tur_id = ?");
$stmt->execute([$genreId]);
$movies = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mini IMDb — <?= htmlspecialchars($currentGenre['tur_adi'] ?? 'Kategori') ?></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #141414; color: #fff; }
        .movie-card {
            background-color: #1f1f1f;
            border: 1px solid #2d2d2d;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .movie-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(229, 9, 20, 0.5);
            border-color: #e50914;
        }
        .btn-netflix { background-color: #e50914; color: white; }
        .btn-netflix:hover { background-color: #b81d24; color: white; }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark bg-black shadow mb-4">
        <div class="container">
            <a class="navbar-brand text-danger fw-bold fs-3" href="index.php">🎬 MİNİ IMDb</a>
        </div>
    </nav>

    <div class="container">
        <div class="mb-4">
            <h5 class="text-secondary uppercase tracking-wider small fw-bold">KATEGORİLER</h5>
            <div class="d-flex flex-wrap gap-2 mt-2">
                <a href="index.php" class="btn btn-sm btn-outline-secondary rounded-pill text-white">Tümü</a>
                <?php foreach($genres as $genre): ?>
                    <a href="category.php?genreId=<?= $genre['id'] ?>" 
                       class="btn btn-sm <?= $genre['id'] == $genreId ? 'btn-danger' : 'btn-outline-secondary text-white' ?> rounded-pill">
                        <?= htmlspecialchars($genre['tur_adi']) ?>
                    </a>
                <?php endforeach; ?>
            </div>
        </div>

        <hr class="border-secondary mb-4">

        <h2 class="fw-bold mb-4">
            Tür: <span class="text-danger"><?= htmlspecialchars($currentGenre['tur_adi'] ?? 'Bulunamadı') ?></span>
        </h2>
        
        <div class="row row-cols-1 row-cols-md-3 row-cols-lg-4 g-4">
            <?php if (count($movies) === 0): ?>
                <div class="col-12">
                    <div class="alert alert-warning bg-dark text-warning border-warning" role="alert">
                        Bu kategoriye ait henüz bir film eklenmemiş!
                    </div>
                </div>
            <?php endif; ?>

            <?php foreach($movies as $movie): ?>
                <div class="col">
                    <div class="card h-100 movie-card rounded-3 text-white">
                        <div class="card-body d-flex flex-column">
                            <span class="badge bg-danger align-self-start mb-2"><?= htmlspecialchars($movie['tur_adi']) ?></span>
                            <h5 class="card-title fw-bold mb-1"><?= htmlspecialchars($movie['film_adi']) ?></h5>
                            <p class="text-secondary small mb-3">Yayın Yılı: <?= $movie['yayin_yili'] ?></p>
                            <p class="card-text text-secondary small flex-grow-1">
                                <?= mb_strimwidth(htmlspecialchars($movie['ozet']), 0, 100, "...") ?>
                            </p>
                            <div class="mt-3 pt-3 border-top border-secondary d-flex justify-content-between align-items-center">
                                <a href="movie-detail.php?movieId=<?= $movie['id'] ?>" class="btn btn-sm btn-netflix px-3">Detaylar</a>
                                <div>
                                    <a href="manage-movie.php?action=edit&id=<?= $movie['id'] ?>" class="btn btn-sm btn-outline-warning py-0 px-2">✍</a>
                                    <a href="manage-movie.php?action=delete&id=<?= $movie['id'] ?>" onclick="return confirm('Bu filmi silmek istediğinize emin misiniz?')" class="btn btn-sm btn-outline-danger py-0 px-2">🗑</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            <?php endforeach; ?>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>