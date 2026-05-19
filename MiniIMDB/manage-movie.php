<?php
require_once 'db.php';
$action = $_GET['action'] ?? '';
$id = intval($_GET['id'] ?? 0);

if ($action === 'delete' && $id > 0) {
    $stmt = $db->prepare("DELETE FROM movies WHERE id = ?");
    $stmt->execute([$id]);
    header("Location: index.php");
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $movie_id = intval($_POST['id']);
    $name = $_POST['film_adi'];
    $year = intval($_POST['yayin_yili']);
    $summary = $_POST['ozet'];

    $stmt = $db->prepare("UPDATE movies SET film_adi = ?, yayin_yili = ?, ozet = ? WHERE id = ?");
    $stmt->execute([$name, $year, $summary, $movie_id]);
    header("Location: index.php");
    exit;
}

$stmt = $db->prepare("SELECT * FROM movies WHERE id = ?");
$stmt->execute([$id]);
$movie = $stmt->fetch();
if (!$movie) die("Geçersiz işlem.");
?>
<!DOCTYPE html>
<html>
<head><title>Film Düzenle</title></head>
<body>
    <h1>Filmi Düzenle</h1>
    <form action="manage-movie.php" method="post">
        <input type="hidden" name="id" value="<?= $movie['id'] ?>">
        Film Adı: <input type="text" name="film_adi" value="<?= htmlspecialchars($movie['film_adi']) ?>" required><br><br>
        Yayın Yılı: <input type="number" name="yayin_yili" value="<?= $movie['yayin_yili'] ?>" required><br><br>
        Özet: <textarea name="ozet" rows="5" cols="40"><?= htmlspecialchars($movie['ozet']) ?></textarea><br><br>
        <button type="submit">Güncelle</button>
    </form>
    <a href="index.php">İptal Et</a>
</body>
</html>