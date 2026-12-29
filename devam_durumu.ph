<?php
// veli_paneli.php
session_start();
require_once 'db.php'; // PDO bağlantısı

// Giriş kontrolü ve yetki kontrolü
if (!isset($_SESSION['kullanici_id']) || $_SESSION['rol'] !== 'veli') {
    header("Location: login.php");
    exit;
}

$veli_id = $_SESSION['kullanici_id'];

// Velinin çocuklarını ve devamsızlık durumlarını getir
$sorgu = $db->prepare("
    SELECT s.id, s.isim, s.dogum_tarihi, g.grup_adi,
           COUNT(y.id) as toplam_seans,
           SUM(CASE WHEN y.katildi = 1 THEN 1 ELSE 0 END) as gelen_seans,
           SUM(CASE WHEN y.katildi = 0 THEN 1 ELSE 0 END) as gelmeyen_seans
    FROM sporcular s
    LEFT JOIN gruplar g ON s.grup_id = g.id
    LEFT JOIN yoklamalar y ON s.id = y.sporcu_id
    WHERE s.veli_id = :veli_id
    GROUP BY s.id
");
$sorgu->execute([':veli_id' => $veli_id]);
$cocuklar = $sorgu->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Veli Paneli - Bursa Spor Kulübü Altyapı</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <h2>Çocuklarımın Devam Durumu</h2>
        <?php if (empty($cocuklar)): ?>
            <p>Kayıtlı çocuğunuz bulunamadı.</p>
        <?php else: ?>
            <?php foreach ($cocuklar as $cocuk): ?>
                <div class="card">
                    <h3><?= htmlspecialchars($cocuk['isim']) ?></h3>
                    <p><strong>Grup:</strong> <?= htmlspecialchars($cocuk['grup_adi']) ?></p>
                    <p><strong>Katılım:</strong> <?= $cocuk['gelen_seans'] ?> / <?= $cocuk['toplam_seans'] ?></p>
                    <p><strong>Devamsızlık:</strong> <?= $cocuk['gelmeyen_seans'] ?> gün gelmedi</p>
                    <a href="cocuk_detay.php?id=<?= $cocuk['id'] ?>">Detaylı Yoklama Geçmişi</a>
                </div>
            <?php endforeach; ?>
        <?php endif; ?>
    </div>
</body>
</html>