# Lua Proje

Lua ile yazılmış, konsol üzerinden oynanan iki küçük mini oyun içeren pratik/öğrenme projesi.

## İçerik

### 🗡️ damage.lua — Sıra Tabanlı Savaş Oyunu

Oyuncu ve düşman arasında geçen, terminalden komut girilerek oynanan sıra tabanlı bir dövüş simülasyonu.

**Özellikler:**
- Rastgele hasar aralığı (min/max damage)
- Kritik vuruş (crit) ve kaçınma (dodge) şansı sistemleri
- **Attack:** Normal saldırı
- **Power Strike:** Hasarı ve kritik şansını 2 katına çıkaran güçlü saldırı
- **Heal:** Kendine +25 can bastırma
- Renkli terminal çıktıları (ANSI escape kodları ile)
- Oyuncu veya düşmandan biri ölene kadar devam eden savaş döngüsü

**Nasıl oynanır:**
```bash
lua damage.lua
```
Terminalde şu komutlardan birini yazarak ilerlersiniz: `Attack`, `Power Strike`, `Heal`

### 🎲 rngzar.lua — Zar Oyunu

Kullanıcı ile bota karşı oynanan, 5 tur süren bir zar atma oyunu.

**Özellikler:**
- Her turda kullanıcı ve bot birer zar atar (1-6 arası)
- Yüksek zarı atan turu kazanır
- 5 tur sonunda toplam skor karşılaştırılıp kazanan ilan edilir

**Nasıl oynanır:**
```bash
lua rngzar.lua
```
Her turda zar atmak için `zar` yazıp Enter'a basmanız yeterli.

## Gereksinimler

- [Lua](https://www.lua.org/download.html) (5.1 veya üzeri) yüklü olmalı

## Kurulum

1. Repoyu klonlayın:
   ```bash
   git clone https://github.com/huseyinsarikayadev/lua_proje.git
   cd lua_proje
   ```

2. İstediğiniz oyunu çalıştırın:
   ```bash
   lua damage.lua
   # veya
   lua rngzar.lua
   ```

## Notlar

- Bu proje, Lua dilinde temel kavramları (fonksiyonlar, tablolar, döngüler, kullanıcı girdisi okuma, rastgele sayı üretimi) pratik etmek amacıyla hazırlanmıştır.
- Renkli terminal çıktıları ANSI escape kodları kullanır; Windows'un eski `cmd` sürümlerinde renkler düzgün görünmeyebilir (Windows Terminal, PowerShell veya Linux/macOS terminallerinde sorunsuz çalışır).

## Katkıda Bulunma

Katkılarınızı bekliyoruz! Bir issue açabilir veya pull request gönderebilirsiniz.

## Lisans

Belirtilmemiştir.
