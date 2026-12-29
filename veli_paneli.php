$oturumdaki_veli_id = $_SESSION['kullanici_id'];
$query = "SELECT s.*, g.grup_adi,
          (SELECT COUNT(*) FROM yoklamalar y JOIN antrenmanlar a ON y.antrenman_id = a.id WHERE y.sporcu_id = s.id AND a.grup_id = s.grup_id) as toplam_antrenman,
          (SELECT COUNT(*) FROM yoklamalar y JOIN antrenmanlar a ON y.antrenman_id = a.id WHERE y.sporcu_id = s.id AND a.grup_id = s.grup_id AND y.katildi = 1) as katildigi_antrenman
          FROM sporcular s
          JOIN gruplar g ON s.grup_id = g.id
          WHERE s.veli_id = :veli_id";