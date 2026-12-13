-- Oturum 6 | Ödev: bir hafta önceyle karşılaştırma
-- Bu dosyayı siz dolduruyorsunuz. Çalıştırma, terminalde depo kökünden:
--   bash oturumlar/06/spark.sh -f spark/kopru_haftalik.sql
-- Dosya kendi başına çalışır: ikinci kez çalıştığında aynı tabloyu verir.

-- Adım 1. lake.gold.kopru_haftalik tablosu
-- Kaynak: lake.gold.kopru_saatlik. Her köprü, gün ve saat için bir satır. Kolonlar:
--   kopru, tarih, saat, ort_arac  kaynak tablodaki gibi
--   gecen_hafta                   aynı köprüde, 7 gün önce, aynı saatteki ort_arac
--   fark                          ort_arac - gecen_hafta, bir ondalıkla
-- 7 gün önceki satırı olmayan satırlar tabloya girmez.

CREATE OR REPLACE TABLE lake.gold.kopru_haftalik
USING iceberg
AS
SELECT b.kopru, b.tarih, b.saat, b.ort_arac,
    g.ort_arac AS gecen_hafta,
    round(b.ort_arac - g.ort_arac, 1) AS fark
FROM lake.gold.kopru_saatlik b
JOIN lake.gold.kopru_saatlik g
 ON b.kopru = g.kopru AND b.tarih = date_add(g.tarih, 7) AND b.saat = g.saat;

-- kontrol -> SELECT count(*) AS satir, min(tarih) AS ilk, max(tarih) AS son FROM lake.gold.kopru_haftalik;

-- Adım 2. Bakım ekibinin sorusu: gece 03.00'te trafiği haftadan haftaya en çok oynayan köprü
-- Her köprü için saat 3 satırlarında fark'ın mutlak değerinin ortalaması (abs), büyükten küçüğe.
SELECT kopru, round(avg(abs(fark)), 1) AS ort_oynama
FROM lake.gold.kopru_haftalik
WHERE saat = 3
GROUP BY kopru
ORDER BY ort_oynama DESC;


-- Performans notu. Her sorunun altındaki Cevap satırını doldurun; satırlar -- ile başlar.
-- 1. Spark Adım 1'deki join için hangi stratejiyi seçti? Planın hangi satırında gördünüz, neden bu stratejiyi seçti?
-- Cevap: BroadcastHashJoin seçti,plan başlığının altındaki 3. satırda yazıyor. Join edilen tablo küçük ve broadcast edilebilir. 
--        Eğer tablo büyük olsaydı, Spark SortMergeJoin seçerdi ve iki tablo da anahtara göre shuffle edilirdi.

-- 2. lake.gold.kopru_haftalik kaç dosyadan oluşuyor? Bu tabloya partition ekler miydiniz? Neden?
-- Cevap:
--  dosya   ort_kb
--  1       262.4   ->  Partition eklemezdim çünkü tablo küçük ve partition eklemek gereksiz karmaşıklık yaratır. 
--                      Hem storage açısından hem de sparkın planlama açısından partition eklemek gereksiz iş yükü olurdu.

-- 3. Adım 2'nin sonucuna göre bakım ekibi geçen haftanın gece trafiğine hangi köprüde en az güvenebilir?
-- Cevap:
-- Yavuz Sultan Selim Köprüsü, 13.1 oranla en çok oynayan köprü olmuş. 
-- Bu yüzden bakım ekibi geçen haftanın gece trafiğine en az bu köprüde güvenebilir.
