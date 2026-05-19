<?php
require_once 'db.php';
$movieId = intval($_GET['movieId'] ?? 0);

// Film ve Yönetmen Bilgisi
$stmt = $db->prepare("SELECT m.*, g.tur_adi, d.ad_soyad as yonetmen_adi 
                      FROM movies m 
                      LEFT JOIN genres g ON m.tur_id = g.id 
                      LEFT JOIN directors d ON m.yonetmen_id = d.id 
                      WHERE m.id = ?");
$stmt->execute([$movieId]);
$movie = $stmt->fetch();

if (!$movie) {
    header("Location: index.php");
    exit;
}

// Oyuncu Kadrosu
$castStmt = $db->prepare("SELECT a.id as actor_id, a.oyuncu_adi, c.rol_adi 
                         FROM casting c 
                         JOIN actors a ON c.oyuncu_id = a.id 
                         WHERE c.film_id = ?");
$castStmt->execute([$movieId]);
$cast = $castStmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($movie['film_adi']) ?> — Detaylar</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #141414; color: #fff; }
        .detail-container { background-color: #1f1f1f; border: 1px solid #2d2d2d; border-radius: 12px; }
    </style>
</head>
<body>

    <nav class="navbar navbar-dark bg-black shadow mb-4">
        <div class="container">
            <a class="navbar-brand text-danger fw-bold fs-3" href="index.php">🎬 MİNİ IMDb</a>
            <a href="index.php" class="btn btn-outline-light btn-sm">← Vitrine Dön</a>
        </div>
    </nav>

    <div class="container">
        <div class="p-4 p-md-5 detail-container shadow">
            <div class="row">
                <div class="col-md-8">
                    <span class="badge bg-danger mb-2 px-3 py-2 fs-6"><?= htmlspecialchars($movie['tur_adi'] ?? 'Genel') ?></span>
                    <h1 class="display-4 fw-bold mb-3"><?= htmlspecialchars($movie['film_adi']) ?></h1>
                    
                    <div class="d-flex gap-4 text-secondary mb-4">
                        <span><strong>Yıl:</strong> <?= $movie['yayin_yili'] ?></span>
                        <span>|</span>
                        <span><strong>Yönetmen:</strong> <?= htmlspecialchars($movie['yonetmen_adi'] ?? 'Bilinmiyor') ?></span>
                    </div>

                    <h4 class="fw-bold text-white mb-2">Özet</h4>
                    <p class="text-secondary lead fs-6">
                        <?= nl2br(htmlspecialchars($movie['ozet'])) ?>
                    </p>
                </div>

                <div class="col-md-4 border-start border-secondary ps-md-4 mt-4 mt-md-0">
                    <h4 class="fw-bold mb-3 text-danger">Oyuncu Kadrosu</h4>
                    <?php if(count($cast) == 0): ?>
                        <p class="text-muted small">Bu filme ait oyuncu kadrosu girilmemiş.</p>
                    <?php else: ?>
                        <div class="list-group list-group-flush bg-transparent">
                            <?php foreach($cast as $actor): ?>
                                <a href="actor-profile.php?actorId=<?= $actor['actor_id'] ?>" class="list-group-item bg-transparent text-white border-secondary px-0 py-3">
                                    <div class="fw-bold text-info"><?= htmlspecialchars($actor['oyuncu_adi']) ?></div>
                                    <small class="text-muted">Rol: <?= htmlspecialchars($actor['rol_adi']) ?></small>
                                </a>
                            <?php endforeach; ?>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </div>

</body>
</html>