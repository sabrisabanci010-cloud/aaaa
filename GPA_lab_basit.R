############################################################
#  Istatistik I - R Lab
#  "Yuksek GPA'li ogrenci kimdir?"
#  Veri: GPA2027.xlsx  (40 ogrenci)
#
#  Kodu satir satir calistir: Ctrl+Enter (Mac: Cmd+Enter)
############################################################


# ==========================================================
# BOLUM A. Veriyi yukleme ve ilk bakis
# ==========================================================

# --- A1. Veriyi yukle ---------------------------------------

# Once GPA2027.xlsx dosyasini bu R dosyasiyla ayni klasore koy.
# Sonra menuden: Session > Set Working Directory > To Source File Location

# readxl paketi yuklu degilse bir kere asagidaki satiri calistir (basindaki # isaretini sil)
# install.packages("readxl")

# Excel dosyasi okuyabilmek icin readxl paketini aciyoruz
library(readxl)

# Excel dosyasini okuyup "gpa" adinda bir tabloya kaydediyoruz
# Not: bizim dosyada sayfanin adi "dataset" degil "Sheet1",
# bu yuzden sheet = 1 yazdik (yani ilk sayfa)
gpa <- read_excel("GPA2027.xlsx", sheet = 1)

# Okunan tabloyu normal R tablosuna (data.frame) ceviriyoruz
gpa <- as.data.frame(gpa)

# Ilk sutunun adi bozuk okunuyor (basinda garip karakterler var),
# o yuzden adini elle "ID" yapiyoruz
names(gpa)[1] <- "ID"


# --- A2. Verinin yapisina bak -------------------------------

# Kac satir (ogrenci) ve kac sutun (degisken) var
dim(gpa)

# Degiskenlerin isimleri
names(gpa)

# Her degiskenin tipi (num = sayi, chr = yazi)
str(gpa)

# Ilk 10 ogrenciyi goster
head(gpa, 10)


# --- A3. Eksik veriler (NA) ---------------------------------

# is.na() eksik olan yerleri TRUE yapar,
# colSums() her sutundaki TRUE sayisini toplar
colSums(is.na(gpa))

# Eksik cevabi olan ogrencileri goster (sadece bazi sutunlar)
gpa[!complete.cases(gpa), c("ID", "Live", "Commute", "SNS", "Leisure", "Activity", "Classes")]

# Eksik veri ortalamayi nasil etkiler? Ikisini karsilastir:
mean(gpa$SNS)                 # NA cikar, cunku eksik deger var
mean(gpa$SNS, na.rm = TRUE)   # na.rm = TRUE eksikleri atlar, ortalama cikar


# --- A4/A5. Kategorik degiskenleri factor yapma -------------

# Live (nerede yasiyor) degiskenini factor yapiyoruz
# levels = Excel'deki yazilar, labels = bizim kullanacagimiz kisa isimler
gpa$Live <- factor(gpa$Live,
                   levels = c("Dorm", "with my family/relatives", "with my friends", "Other"),
                   labels = c("Dorm", "Family", "Friends", "Other"))

# Studyat (nerede calisiyor) degiskenini factor yapiyoruz
gpa$Studyat <- factor(gpa$Studyat,
                      levels = c("Library", "At home alone in my room", "At a study room", "At cafe"),
                      labels = c("Library", "Home", "Study room", "Cafe"))

# Year (sinif) sayi olarak duruyor, bir de factor halini YearF adiyla kaydediyoruz
gpa$YearF <- factor(gpa$Year)

# 0/1 olan evet-hayir degiskenlerini tek tek "No"/"Yes" yapiyoruz
gpa$JobF     <- factor(gpa$Job,     levels = c(0, 1), labels = c("No", "Yes"))
gpa$ChronicF <- factor(gpa$Chronic, levels = c(0, 1), labels = c("No", "Yes"))
gpa$ADHDF    <- factor(gpa$ADHD,    levels = c(0, 1), labels = c("No", "Yes"))
gpa$MathF    <- factor(gpa$Math,    levels = c(0, 1), labels = c("No", "Yes"))
gpa$MusicF   <- factor(gpa$Music,   levels = c(0, 1), labels = c("No", "Yes"))
gpa$EatF     <- factor(gpa$Eat,     levels = c(0, 1), labels = c("No", "Yes"))
gpa$AIF      <- factor(gpa$AI,      levels = c(0, 1), labels = c("No", "Yes"))

# Ana degiskenimiz: GPA 3.00 ve ustu ise "High", degilse "Not high"
gpa$HighGPA <- ifelse(gpa$GPA >= 3, "High", "Not high")

# Bunu da factor yapiyoruz (once High, sonra Not high gelsin)
gpa$HighGPA <- factor(gpa$HighGPA, levels = c("High", "Not high"))

# Yeni degiskenler eklendi mi diye tekrar bakiyoruz
str(gpa)


# ==========================================================
# BOLUM B. Kategorik degiskenler: tablolar ve grafikler
# ==========================================================

# --- B1. Tek yonlu frekans tablosu --------------------------

# Her kategoride kac ogrenci var (NA sayilmaz, bu yuzden toplam 39)
table(gpa$Live)

# useNA = "ifany" eksik cevabi da gosterir
table(gpa$Live, useNA = "ifany")

# Oranlar (0 ile 1 arasi)
prop.table(table(gpa$Live))

# Yuzdeler (100 ile carpip 1 basamaga yuvarliyoruz)
round(100 * prop.table(table(gpa$Live)), 1)

# Duzgun bir frekans tablosu yapalim
frek  <- table(gpa$Live)                       # sayilar
yuzde <- round(100 * prop.table(frek), 1)      # yuzdeler
kum   <- cumsum(yuzde)                         # kumulatif (birikimli) yuzde

live_tab <- data.frame(Live = names(frek),
                       n = as.vector(frek),
                       percent = as.vector(yuzde),
                       cum_percent = as.vector(kum))
live_tab

# Toplam satiri
sum(live_tab$n)


# Baska bir kategorik degisken icin ayni tablo: Studyat
frek2  <- table(gpa$Studyat)
yuzde2 <- round(100 * prop.table(frek2), 1)
kum2   <- cumsum(yuzde2)

study_tab <- data.frame(Studyat = names(frek2),
                        n = as.vector(frek2),
                        percent = as.vector(yuzde2),
                        cum_percent = as.vector(kum2))
study_tab
sum(study_tab$n)


# --- B2. Cubuk grafik ve pasta grafik -----------------------

# Grafik kenar bosluklarini ayarliyoruz
par(mar = c(4, 4, 3, 1))

# Cubuk grafik: buyukten kucuge siralanmis
barplot(sort(table(gpa$Studyat), decreasing = TRUE),
        main = "Where do students study?",
        ylab = "Number of students",
        col = "darkseagreen")

# Basit pasta grafik
pie(table(gpa$Studyat), main = "Where do students study? (pie)")

# Yuzdeli pasta grafik
study_say <- table(gpa$Studyat)
study_yuz <- round(100 * prop.table(study_say), 1)
etiket1 <- paste(names(study_say), " (", study_yuz, "%)", sep = "")
pie(study_say, labels = etiket1,
    main = "Where do students study? (%)",
    col = c("steelblue", "darkseagreen", "khaki", "salmon"))

# Sayili (n) pasta grafik
etiket2 <- paste(names(study_say), " (n = ", study_say, ")", sep = "")
pie(study_say, labels = etiket2,
    main = "Where do students study? (counts)",
    col = c("steelblue", "darkseagreen", "khaki", "salmon"))

# Baska bir degisken icin cubuk ve pasta grafik: Live
barplot(table(gpa$Live),
        main = "Where do students live?",
        xlab = "Living arrangement", ylab = "Number of students",
        col = "lightblue")

live_say <- table(gpa$Live)
live_yuz <- round(100 * prop.table(live_say), 1)
etiket3 <- paste(names(live_say), " (", live_yuz, "%)", sep = "")
pie(live_say, labels = etiket3, main = "Where do students live? (%)")


# --- B3. Kendi denememiz: HighGPA ve MusicF -----------------

# HighGPA frekans ve yuzde
table(gpa$HighGPA)
round(100 * prop.table(table(gpa$HighGPA)), 1)

# HighGPA cubuk grafik
barplot(table(gpa$HighGPA),
        main = "High-GPA students",
        xlab = "GPA group", ylab = "Number of students",
        col = c("darkorange", "grey70"))

# HighGPA pasta grafik (yuzdeli)
h_say <- table(gpa$HighGPA)
h_yuz <- round(100 * prop.table(h_say), 1)
pie(h_say, labels = paste(names(h_say), " (", h_yuz, "%)", sep = ""),
    main = "High GPA? (%)", col = c("steelblue", "salmon"))

# MusicF (calisirken muzik dinliyor mu) frekans ve yuzde
table(gpa$MusicF)
round(100 * prop.table(table(gpa$MusicF)), 1)

# MusicF cubuk grafik
barplot(table(gpa$MusicF),
        main = "Listens to music while studying",
        xlab = "Music", ylab = "Number of students",
        col = c("grey70", "steelblue"))

# MusicF pasta grafik
m_say <- table(gpa$MusicF)
m_yuz <- round(100 * prop.table(m_say), 1)
pie(m_say, labels = paste(names(m_say), " (", m_yuz, "%)", sep = ""),
    main = "Music while studying (%)", col = c("grey70", "steelblue"))


# --- B4. Iki yonlu (capraz) tablo ---------------------------

# Live ile HighGPA capraz tablosu
tab_live <- table(gpa$Live, gpa$HighGPA)
tab_live

# Toplamlarla birlikte
addmargins(tab_live)

# Satir yuzdesi: her yasam grubunun icinde High olanlarin payi
round(100 * prop.table(tab_live, margin = 1), 1)

# Sutun yuzdesi: High olanlar nerede yasiyor
round(100 * prop.table(tab_live, margin = 2), 1)

# Studyat ile HighGPA (satir yuzdesi)
tab_study <- table(gpa$Studyat, gpa$HighGPA)
tab_study
round(100 * prop.table(tab_study, margin = 1), 1)

# Sinif (YearF) ile HighGPA
tab_year <- table(gpa$YearF, gpa$HighGPA)
addmargins(tab_year)


# --- B5. Iki kategorik degisken icin grafik -----------------

# %100 yigilmis cubuk grafik
# t() tabloyu ceviriyor (satir <-> sutun), boylece her cubuk bir yasam grubu oluyor
yuzde_live <- 100 * prop.table(tab_live, margin = 1)
barplot(t(yuzde_live),
        beside = FALSE,
        col = c("darkorange", "grey70"),
        legend.text = TRUE,
        main = "Share of high-GPA students by living arrangement",
        ylab = "% of students in the group")

# Yan yana cubuk grafik
barplot(t(tab_study),
        beside = TRUE,
        col = c("darkorange", "grey70"),
        legend.text = TRUE,
        main = "Study place by GPA group",
        ylab = "Number of students")


# ==========================================================
# BOLUM C. Sayisal degiskenler
# ==========================================================

# --- C1. GPA'yi tanimla -------------------------------------

summary(gpa$GPA)            # min, Q1, medyan, ortalama, Q3, max
mean(gpa$GPA)               # ortalama
median(gpa$GPA)             # medyan
var(gpa$GPA)                # varyans (n - 1'e boler)
sd(gpa$GPA)                 # standart sapma (varyansin karekoku)
range(gpa$GPA)              # en kucuk ve en buyuk
max(gpa$GPA) - min(gpa$GPA) # aralik (range) tek sayi olarak
IQR(gpa$GPA)                # ceyrekler arasi aciklik (Q3 - Q1)
quantile(gpa$GPA, c(0.10, 0.25, 0.50, 0.75, 0.90))

# Varyansi formulle elle hesaplayalim
n <- length(gpa$GPA)                    # ogrenci sayisi
ort <- mean(gpa$GPA)                    # ortalama
farklar <- gpa$GPA - ort                # her ogrencinin ortalamadan farki
kareler <- farklar^2                    # farklarin karesi
sum(kareler) / (n - 1)                  # varyans (var() ile ayni cikmali)
sqrt(sum(kareler) / (n - 1))            # standart sapma (sd() ile ayni cikmali)


# --- C2. GPA frekans dagilimi -------------------------------

# GPA'yi 0.5 genisliginde siniflara ayiriyoruz
# right = FALSE: [1, 1.5) seklinde, yani sol taraf dahil
gpa$GPAclass <- cut(gpa$GPA, breaks = c(1, 1.5, 2, 2.5, 3, 3.5, 4), right = FALSE)

gpa_freq <- table(gpa$GPAclass)          # her sinifta kac kisi
gpa_rel  <- round(prop.table(gpa_freq), 3)  # oran
gpa_cum  <- cumsum(gpa_freq)             # birikimli sayi

cbind(n = gpa_freq, rel = gpa_rel, cum = gpa_cum)


# --- C3. Histogram ve kutu grafik ---------------------------

hist(gpa$GPA, breaks = seq(1, 4, by = 0.5),
     main = "Distribution of GPA", xlab = "GPA", col = "lightblue")

# Kirmizi cizgi = ortalama
abline(v = mean(gpa$GPA), col = "red", lwd = 2)

# Mavi kesikli cizgi = medyan
abline(v = median(gpa$GPA), col = "blue", lwd = 2, lty = 2)

# Kutu grafik (yatay)
boxplot(gpa$GPA, horizontal = TRUE, main = "GPA", xlab = "GPA", col = "lightblue")


# --- C4. Bircok degisken icin ozet tablo --------------------

# Bakacagimiz degiskenler
num_vars <- c("GPA", "Attend", "StudyDay", "StudyEnd", "Sleep", "SNS",
              "Cellphone", "Leisure", "Commute", "WorkHr", "Activity")

# Sonuclari koyacagimiz bos tablo
ozet <- data.frame()

# Her degisken icin sirayla hesap yapiyoruz
for (v in num_vars) {
  x <- gpa[[v]]                 # degiskenin degerlerini al
  x <- x[!is.na(x)]             # eksikleri at
  satir <- data.frame(variable = v,
                      n = length(x),
                      mean = mean(x),
                      median = median(x),
                      var = var(x),
                      sd = sd(x),
                      min = min(x),
                      max = max(x),
                      IQR = IQR(x),
                      CV = 100 * sd(x) / mean(x))   # degisim katsayisi (%)
  ozet <- rbind(ozet, satir)    # satiri tabloya ekle
}

# Tabloyu 2 basamaga yuvarlayip goster
ozet[, 2:10] <- round(ozet[, 2:10], 2)
ozet


# ==========================================================
# BOLUM D. Gruplara gore GPA
# ==========================================================

# --- D1. Gruplara gore ozet ---------------------------------

# Her yasam grubunun GPA ortalamasi
tapply(gpa$GPA, gpa$Live, mean)

# Her yasam grubu icin n, ortalama, medyan, sd ve varyans
tapply(gpa$GPA, gpa$Live, length)
tapply(gpa$GPA, gpa$Live, mean)
tapply(gpa$GPA, gpa$Live, median)
tapply(gpa$GPA, gpa$Live, sd)
tapply(gpa$GPA, gpa$Live, var)

# Sinifa gore: kisi sayisi, ortalama, sd
tapply(gpa$GPA, gpa$YearF, length)
tapply(gpa$GPA, gpa$YearF, mean)
tapply(gpa$GPA, gpa$YearF, sd)

# ADHD'ye gore
tapply(gpa$GPA, gpa$ADHDF, length)
tapply(gpa$GPA, gpa$ADHDF, mean)
tapply(gpa$GPA, gpa$ADHDF, sd)

# Is (Job) durumuna gore
tapply(gpa$GPA, gpa$JobF, length)
tapply(gpa$GPA, gpa$JobF, mean)
tapply(gpa$GPA, gpa$JobF, sd)

# Calisma yerine gore
tapply(gpa$GPA, gpa$Studyat, length)
tapply(gpa$GPA, gpa$Studyat, mean)
tapply(gpa$GPA, gpa$Studyat, sd)


# --- D2. Yan yana kutu grafikler ----------------------------

# Yasam yerine gore GPA
boxplot(GPA ~ Live, data = gpa, col = "lightblue",
        main = "GPA by living arrangement", ylab = "GPA")

# Ustune her ogrenciyi nokta olarak ekliyoruz
stripchart(GPA ~ Live, data = gpa, vertical = TRUE, method = "jitter",
           add = TRUE, pch = 19, col = "grey30")

# Sinifa gore GPA
boxplot(GPA ~ YearF, data = gpa, col = "lightyellow",
        main = "GPA by year of study", xlab = "Year", ylab = "GPA")

# ADHD'ye gore GPA
boxplot(GPA ~ ADHDF, data = gpa, col = "mistyrose",
        main = "GPA by ADHD / study-affecting condition", ylab = "GPA")


# --- D3. Yuksek GPA grubunun profili ------------------------

profile_vars <- c("Attend", "StudyDay", "StudyEnd", "Sleep", "SNS",
                  "Cellphone", "Leisure", "Commute", "WorkHr", "Activity")

# High ve Not high gruplarini ayri tablolara ayiriyoruz
yuksek <- gpa[gpa$HighGPA == "High", ]
dusuk  <- gpa[gpa$HighGPA == "Not high", ]

# Sonuc tablosu
profil <- data.frame()

for (v in profile_vars) {
  ort_yuksek <- mean(yuksek[[v]], na.rm = TRUE)   # High grubunun ortalamasi
  ort_dusuk  <- mean(dusuk[[v]],  na.rm = TRUE)   # Not high grubunun ortalamasi
  satir <- data.frame(variable = v,
                      High = round(ort_yuksek, 2),
                      NotHigh = round(ort_dusuk, 2),
                      Difference = round(ort_yuksek - ort_dusuk, 2))
  profil <- rbind(profil, satir)
}
profil


# ==========================================================
# BOLUM E. Sayisal degiskenler arasi iliski
# ==========================================================

# --- E1. Serpilme (scatter) grafikleri ----------------------

# Ekrani 2x2 dort parcaya boluyoruz
par(mfrow = c(2, 2))

plot(gpa$Attend, gpa$GPA, pch = 19, xlab = "Weeks attended (of 14)", ylab = "GPA", main = "Attendance")
plot(gpa$StudyEnd, gpa$GPA, pch = 19, xlab = "Weekend study hours", ylab = "GPA", main = "Weekend study")
plot(gpa$Sleep, gpa$GPA, pch = 19, xlab = "Sleep hours per day", ylab = "GPA", main = "Sleep")
plot(gpa$Cellphone, gpa$GPA, pch = 19, xlab = "Phone minutes in lecture", ylab = "GPA", main = "Phone use")

# Ekrani tekrar tek parcaya donduruyoruz
par(mfrow = c(1, 1))

# Bir grafige egilim cizgisi ekleyelim
plot(gpa$Attend, gpa$GPA, pch = 19, xlab = "Weeks attended (of 14)", ylab = "GPA",
     main = "GPA vs attendance")
abline(lm(GPA ~ Attend, data = gpa), col = "red", lwd = 2)


# --- E2. Kovaryans ve korelasyon ----------------------------

cov(gpa$GPA, gpa$Attend)    # kovaryans
cor(gpa$GPA, gpa$Attend)    # korelasyon (r)

# r = kovaryans / (sd_x * sd_y) oldugunu kontrol edelim
kov <- cov(gpa$GPA, gpa$Attend)
sd1 <- sd(gpa$GPA)
sd2 <- sd(gpa$Attend)
kov / (sd1 * sd2)

# Birim degisince kovaryans degisir, korelasyon degismez
# use = "complete.obs": eksik olan satirlari hesaba katma
cov(gpa$GPA, gpa$Commute, use = "complete.obs")        # dakika
cov(gpa$GPA, gpa$Commute / 60, use = "complete.obs")   # saat
cor(gpa$GPA, gpa$Commute, use = "complete.obs")        # dakika
cor(gpa$GPA, gpa$Commute / 60, use = "complete.obs")   # saat


# --- E3. GPA ile tum sayisal degiskenlerin korelasyonu ------

# Toplam calisma saati = hafta ici + hafta sonu
gpa$StudyTotal <- gpa$StudyDay + gpa$StudyEnd

all_num <- c("Attend", "StudyDay", "StudyEnd", "StudyTotal", "Sleep", "SNS",
             "Cellphone", "Leisure", "Commute", "WorkHr", "Activity", "Classes", "Year")

# Korelasyonlari tek tek hesaplayip bir vektore koyuyoruz
r_gpa <- c()
for (v in all_num) {
  r <- cor(gpa$GPA, gpa[[v]], use = "complete.obs")
  r_gpa <- c(r_gpa, r)
}
names(r_gpa) <- all_num     # her sayinin yanina degisken adini yaz

# Kucukten buyuge sirali goster
sort(round(r_gpa, 2))

# Korelasyonlarin cubuk grafigi (pozitif = mavi, negatif = kirmizi)
r_sirali <- sort(r_gpa)
renkler <- ifelse(r_sirali > 0, "steelblue", "firebrick")
par(mar = c(4, 7, 3, 1))   # sol tarafta isimler icin yer aciyoruz
barplot(r_sirali, horiz = TRUE, las = 1, col = renkler,
        main = "Correlation with GPA", xlim = c(-1, 1))
abline(v = 0)
par(mar = c(4, 4, 3, 1))   # bosluklari geri al

# Birkac degiskenin korelasyon matrisi
round(cor(gpa[, c("GPA", "Attend", "StudyEnd", "Sleep", "SNS", "Cellphone")],
          use = "pairwise.complete.obs"), 2)

# Ikili serpilme grafikleri
pairs(gpa[, c("GPA", "Attend", "StudyEnd", "Sleep", "Cellphone")], pch = 19)


# --- E4. Tek bir ogrenci r'yi ne kadar degistirir? ----------

# Noktalarin yanina ogrenci numarasini yaziyoruz
plot(gpa$Attend, gpa$GPA, pch = 19, xlab = "Weeks attended (of 14)", ylab = "GPA")
text(gpa$Attend, gpa$GPA, labels = gpa$ID, pos = 4, cex = 0.7)

# Derse en az gelen ogrenci
gpa[gpa$Attend == min(gpa$Attend), c("ID", "GPA", "Attend", "Year", "Sleep")]

# 40 ogrenciyle korelasyon
cor(gpa$GPA, gpa$Attend)

# 7 numarali ogrenci olmadan korelasyon
without7 <- gpa[gpa$ID != 7, ]
cor(without7$GPA, without7$Attend)


# --- E5. Bulmaca: uyku --------------------------------------

# Uyku ile GPA korelasyonu
cor(gpa$GPA, gpa$Sleep)

# ADHD olan/olmayanlarin ortalama uykusu
tapply(gpa$Sleep, gpa$ADHDF, mean)

# Siniflara gore ortalama uyku
tapply(gpa$Sleep, gpa$YearF, mean)

# Sadece 2. sinif ogrencileri ile korelasyon
yr2 <- gpa[gpa$Year == 2, ]
cor(yr2$GPA, yr2$Sleep)

# ADHD olanlar kirmizi, olmayanlar gri
renk <- ifelse(gpa$ADHD == 1, "firebrick", "grey40")
plot(gpa$Sleep, gpa$GPA, pch = 19, col = renk,
     xlab = "Sleep hours per day", ylab = "GPA",
     main = "GPA vs sleep (red = ADHD/condition)")


# ==========================================================
# BOLUM F. Grafik ve tablolari kaydetme
# ==========================================================

# Grafigi PNG dosyasi olarak kaydet
png("fig_gpa_by_live.png", width = 900, height = 600, res = 120)
boxplot(GPA ~ Live, data = gpa, col = "lightblue",
        main = "GPA by living arrangement", ylab = "GPA")
dev.off()   # dosyayi kapat (kaydetmeyi bitir)

# Tabloyu CSV dosyasi olarak kaydet
write.csv(profil, "table_high_gpa_profile.csv", row.names = FALSE)
