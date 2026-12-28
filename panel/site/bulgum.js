bulgu(async () => {
  const gunler = (await yukle("sehir")).gunler;
  const hat = (await yukle("hat_detay"))["İDO-İST2"];
  const enCok = hat.g.indexOf(Math.max(...hat.g));
  const gun = gunler[enCok];
  const haftaIci = toplam(hat.s[0]);
  const pazar = toplam(hat.s[2]);
  const beklenenGun = gun.gun === "2024-02-24";

  const ilk = [
    `Sirkeci - Harem vapur hattında olağan bir hafta içi günde ${sayi(haftaIci)} yolculuk yapılıyor.`,
    `Olağan bir pazar günü bu sayı ${sayi(pazar)}.`,
    `Üç ayın en yoğun günü ${tarih(gun.gun)} oldu: ${sayi(hat.g[enCok])} yolculuk.`,
  ].join(" ");

  const ikinci = beklenenGun
    ? "O gün cumartesiydi ve Berat Kandili'ydi. Fenerbahçe'nin Kadıköy'de maçı da vardı. Yoğunluk bunların aynı güne denk gelmesinden olabilir."
    : "Grafikte her çubuk bir günü gösteriyor. En yüksek çubuk, en yoğun günü işaret ediyor.";

  return {
    baslik: "Sirkeci - Harem vapurunun en yoğun günü",
    metin: [ilk, ikinci],
    cubuk: {
      etiketler: gunler.map(g => tarih(g.gun)),
      veri: hat.g,
      birim: "yolculuk",
      renk: hat.g.map((n, i) => (i === enCok ? RENK.deniz : "#c3cbe0")),
      aciklama: [["En yoğun gün", RENK.deniz], ["Diğer günler", "#c3cbe0"]],
    },
    not: "Ocak-Mart 2024 yolculuk sayıları." + (beklenenGun
      ? " Yoğunluğun nedeni tahmindir. Kandil: 'Fatih Belediyesi, berat kandili özel programı, 24 Şubat 2024' Maç: 'tff.org, Fenerbahçe - Kasımpaşa maçı, 24 Şubat 2024'"
      : ""), 
    //Kandil: https://www.fatih.bel.tr/tr/main/kultursanat/etkinlik/berat-kandili-ozel-programi/1207
    // Maç: https://www.tff.org/Default.aspx?pageID=29&macId=249418
  };
});