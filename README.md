# AeroLink: LoRa Link Budget & EIRP Analyzer

Bu proje, LoRa tabanlı haberleşme sistemleri için **Link Bütçesi** ve **EIRP** (Equivalent Isotropically Radiated Power) analizi yapan interaktif bir MATLAB GUI uygulamasıdır. Özellikle yer istasyonu ve uydu/İHA haberleşme senaryolarında sinyal kalitesini tahmin etmek için tasarlanmıştır.

## ✨ Özellikler
* **Gerçek Zamanlı Hesaplama:** Mesafe, frekans ve güç değerleri değiştikçe sonuçlar anında güncellenir.
* **EIRP Analizi:** Verici gücü ve anten kazancını birleştirerek efektif yayın gücünü hesaplar.
* **FSPL Modelleme:** Serbest Uzay Yol Kaybı (Free Space Path Loss) modelini kullanır.
* **Görselleştirme:** Teorik sinyal düşüş eğrisi ile saha ölçümlerini (RSSI) aynı grafik üzerinde karşılaştırır.
* **Link Marjı Hesabı:** Sistemin kopma noktasına ne kadar yakın olduğunu dinamik olarak gösterir.

## 📐 Kullanılan Formüller
Proje kapsamında aşağıdaki temel haberleşme denklemleri kullanılmaktadır:

* **EIRP:** $$EIRP = P_{tx} + G_{tx}$$
* **Yol Kaybı (FSPL):** $$L_{path} = 20\log(d) + 20\log(f) - 27.55$$
* **Alınan Güç (RSSI):** $$P_{rx} = EIRP - L_{path} + G_{rx}$$
* **Link Marjı:** $$Margin = P_{rx} - Sensitivity$$

## 🛠 Kurulum ve Çalıştırma
1. MATLAB'ı açın.
2. `LoRa_LinkBudget_Vibrant_EIRP_GUI.m` dosyasını indirin.
3. MATLAB komut penceresine dosya adını yazın veya "Run" butonuna basın.

## 📸 Ekran Görüntüsü
<img width="1123" height="969" alt="image" src="https://github.com/user-attachments/assets/d6bb10df-1261-44af-8fbf-f7ccb8cc0378" />


---
**Gül - Havacılık ve Uzay Mühend
