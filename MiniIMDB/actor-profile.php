<?php
require_once 'db.php';
$actorId = intval($_GET['actorId'] ?? 0);

$stmt = $db->prepare("SELECT * FROM actors WHERE id = ?");
$stmt->execute([$actorId]);
$actor = $stmt->fetch();

if (!$actor) die("Oyuncu bulunamadı!");

// Oynadığı Filmleri Çekme
$filmStmt = $db->prepare("SELECT m.id, m.film_adi, m.yayin_yili, c.rol_adi 
                          FROM casting c 
                          JOIN movies m ON c.film_id = m.id 
                          WHERE c.oyuncu_id = ?");
$filmStmt->execute([$actorId]);
$movies = $filmStmt->fetchAll();
?>
<!DOCTYPE html>
<html>
<head><title><?= htmlspecialchars($actor['oyuncu_adi']) ?></title></head>
<body>
    <h1>Oyuncu: <?= htmlspecialchars($actor['oyuncu_adi']) ?></h1>
    <p><b>Doğum Tarihi:</b> <?= $actor['dogum_tarihi'] ?></p>
    <h3>Biyografi:</h3>
    <p><?= nl2br(htmlspecialchars($actor['biyografi'])) ?></p>

    <h2>Filmografisi</h2>
    <ul>
        <?php foreach($movies as $movie): ?>
            <li><a href="movie-detail.php?movieId=<?= $movie['id'] ?>"><?= htmlspecialchars($movie['film_adi']) ?></a> (<?= $movie['yayin_yili'] ?>) - Rol: <?= htmlspecialchars($movie['rol_adi']) ?></li>
        <?php endforeach; ?>
    </ul>
    <a href="index.php">Ana Sayfa</a>
</body>
</html>