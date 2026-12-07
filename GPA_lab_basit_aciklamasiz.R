
library(readxl)

gpa <- read_excel("GPA2027.xlsx", sheet = 1)

gpa <- as.data.frame(gpa)

names(gpa)[1] <- "ID"

dim(gpa)

names(gpa)

str(gpa)

head(gpa, 10)

colSums(is.na(gpa))

gpa[!complete.cases(gpa), c("ID", "Live", "Commute", "SNS", "Leisure", "Activity", "Classes")]

mean(gpa$SNS)
mean(gpa$SNS, na.rm = TRUE)

gpa$Live <- factor(gpa$Live,
                   levels = c("Dorm", "with my family/relatives", "with my friends", "Other"),
                   labels = c("Dorm", "Family", "Friends", "Other"))

gpa$Studyat <- factor(gpa$Studyat,
                      levels = c("Library", "At home alone in my room", "At a study room", "At cafe"),
                      labels = c("Library", "Home", "Study room", "Cafe"))

gpa$YearF <- factor(gpa$Year)

gpa$JobF     <- factor(gpa$Job,     levels = c(0, 1), labels = c("No", "Yes"))
gpa$ChronicF <- factor(gpa$Chronic, levels = c(0, 1), labels = c("No", "Yes"))
gpa$ADHDF    <- factor(gpa$ADHD,    levels = c(0, 1), labels = c("No", "Yes"))
gpa$MathF    <- factor(gpa$Math,    levels = c(0, 1), labels = c("No", "Yes"))
gpa$MusicF   <- factor(gpa$Music,   levels = c(0, 1), labels = c("No", "Yes"))
gpa$EatF     <- factor(gpa$Eat,     levels = c(0, 1), labels = c("No", "Yes"))
gpa$AIF      <- factor(gpa$AI,      levels = c(0, 1), labels = c("No", "Yes"))

gpa$HighGPA <- ifelse(gpa$GPA >= 3, "High", "Not high")

gpa$HighGPA <- factor(gpa$HighGPA, levels = c("High", "Not high"))

str(gpa)

table(gpa$Live)

table(gpa$Live, useNA = "ifany")

prop.table(table(gpa$Live))

round(100 * prop.table(table(gpa$Live)), 1)

frek  <- table(gpa$Live)
yuzde <- round(100 * prop.table(frek), 1)
kum   <- cumsum(yuzde)

live_tab <- data.frame(Live = names(frek),
                       n = as.vector(frek),
                       percent = as.vector(yuzde),
                       cum_percent = as.vector(kum))
live_tab

sum(live_tab$n)

frek2  <- table(gpa$Studyat)
yuzde2 <- round(100 * prop.table(frek2), 1)
kum2   <- cumsum(yuzde2)

study_tab <- data.frame(Studyat = names(frek2),
                        n = as.vector(frek2),
                        percent = as.vector(yuzde2),
                        cum_percent = as.vector(kum2))
study_tab
sum(study_tab$n)

par(mar = c(4, 4, 3, 1))

barplot(sort(table(gpa$Studyat), decreasing = TRUE),
        main = "Where do students study?",
        ylab = "Number of students",
        col = "darkseagreen")

pie(table(gpa$Studyat), main = "Where do students study? (pie)")

study_say <- table(gpa$Studyat)
study_yuz <- round(100 * prop.table(study_say), 1)
etiket1 <- paste(names(study_say), " (", study_yuz, "%)", sep = "")
pie(study_say, labels = etiket1,
    main = "Where do students study? (%)",
    col = c("steelblue", "darkseagreen", "khaki", "salmon"))

etiket2 <- paste(names(study_say), " (n = ", study_say, ")", sep = "")
pie(study_say, labels = etiket2,
    main = "Where do students study? (counts)",
    col = c("steelblue", "darkseagreen", "khaki", "salmon"))

barplot(table(gpa$Live),
        main = "Where do students live?",
        xlab = "Living arrangement", ylab = "Number of students",
        col = "lightblue")

live_say <- table(gpa$Live)
live_yuz <- round(100 * prop.table(live_say), 1)
etiket3 <- paste(names(live_say), " (", live_yuz, "%)", sep = "")
pie(live_say, labels = etiket3, main = "Where do students live? (%)")

table(gpa$HighGPA)
round(100 * prop.table(table(gpa$HighGPA)), 1)

barplot(table(gpa$HighGPA),
        main = "High-GPA students",
        xlab = "GPA group", ylab = "Number of students",
        col = c("darkorange", "grey70"))

h_say <- table(gpa$HighGPA)
h_yuz <- round(100 * prop.table(h_say), 1)
pie(h_say, labels = paste(names(h_say), " (", h_yuz, "%)", sep = ""),
    main = "High GPA? (%)", col = c("steelblue", "salmon"))

table(gpa$MusicF)
round(100 * prop.table(table(gpa$MusicF)), 1)

barplot(table(gpa$MusicF),
        main = "Listens to music while studying",
        xlab = "Music", ylab = "Number of students",
        col = c("grey70", "steelblue"))

m_say <- table(gpa$MusicF)
m_yuz <- round(100 * prop.table(m_say), 1)
pie(m_say, labels = paste(names(m_say), " (", m_yuz, "%)", sep = ""),
    main = "Music while studying (%)", col = c("grey70", "steelblue"))

tab_live <- table(gpa$Live, gpa$HighGPA)
tab_live

addmargins(tab_live)

round(100 * prop.table(tab_live, margin = 1), 1)

round(100 * prop.table(tab_live, margin = 2), 1)

tab_study <- table(gpa$Studyat, gpa$HighGPA)
tab_study
round(100 * prop.table(tab_study, margin = 1), 1)

tab_year <- table(gpa$YearF, gpa$HighGPA)
addmargins(tab_year)

yuzde_live <- 100 * prop.table(tab_live, margin = 1)
barplot(t(yuzde_live),
        beside = FALSE,
        col = c("darkorange", "grey70"),
        legend.text = TRUE,
        main = "Share of high-GPA students by living arrangement",
        ylab = "% of students in the group")

barplot(t(tab_study),
        beside = TRUE,
        col = c("darkorange", "grey70"),
        legend.text = TRUE,
        main = "Study place by GPA group",
        ylab = "Number of students")

summary(gpa$GPA)
mean(gpa$GPA)
median(gpa$GPA)
var(gpa$GPA)
sd(gpa$GPA)
range(gpa$GPA)
max(gpa$GPA) - min(gpa$GPA)
IQR(gpa$GPA)
quantile(gpa$GPA, c(0.10, 0.25, 0.50, 0.75, 0.90))

n <- length(gpa$GPA)
ort <- mean(gpa$GPA)
farklar <- gpa$GPA - ort
kareler <- farklar^2
sum(kareler) / (n - 1)
sqrt(sum(kareler) / (n - 1))

gpa$GPAclass <- cut(gpa$GPA, breaks = c(1, 1.5, 2, 2.5, 3, 3.5, 4), right = FALSE)

gpa_freq <- table(gpa$GPAclass)
gpa_rel  <- round(prop.table(gpa_freq), 3)
gpa_cum  <- cumsum(gpa_freq)

cbind(n = gpa_freq, rel = gpa_rel, cum = gpa_cum)

hist(gpa$GPA, breaks = seq(1, 4, by = 0.5),
     main = "Distribution of GPA", xlab = "GPA", col = "lightblue")

abline(v = mean(gpa$GPA), col = "red", lwd = 2)

abline(v = median(gpa$GPA), col = "blue", lwd = 2, lty = 2)

boxplot(gpa$GPA, horizontal = TRUE, main = "GPA", xlab = "GPA", col = "lightblue")

num_vars <- c("GPA", "Attend", "StudyDay", "StudyEnd", "Sleep", "SNS",
              "Cellphone", "Leisure", "Commute", "WorkHr", "Activity")

ozet <- data.frame()

for (v in num_vars) {
  x <- gpa[[v]]
  x <- x[!is.na(x)]
  satir <- data.frame(variable = v,
                      n = length(x),
                      mean = mean(x),
                      median = median(x),
                      var = var(x),
                      sd = sd(x),
                      min = min(x),
                      max = max(x),
                      IQR = IQR(x),
                      CV = 100 * sd(x) / mean(x))
  ozet <- rbind(ozet, satir)
}

ozet[, 2:10] <- round(ozet[, 2:10], 2)
ozet

tapply(gpa$GPA, gpa$Live, mean)

tapply(gpa$GPA, gpa$Live, length)
tapply(gpa$GPA, gpa$Live, mean)
tapply(gpa$GPA, gpa$Live, median)
tapply(gpa$GPA, gpa$Live, sd)
tapply(gpa$GPA, gpa$Live, var)

tapply(gpa$GPA, gpa$YearF, length)
tapply(gpa$GPA, gpa$YearF, mean)
tapply(gpa$GPA, gpa$YearF, sd)

tapply(gpa$GPA, gpa$ADHDF, length)
tapply(gpa$GPA, gpa$ADHDF, mean)
tapply(gpa$GPA, gpa$ADHDF, sd)

tapply(gpa$GPA, gpa$JobF, length)
tapply(gpa$GPA, gpa$JobF, mean)
tapply(gpa$GPA, gpa$JobF, sd)

tapply(gpa$GPA, gpa$Studyat, length)
tapply(gpa$GPA, gpa$Studyat, mean)
tapply(gpa$GPA, gpa$Studyat, sd)

boxplot(GPA ~ Live, data = gpa, col = "lightblue",
        main = "GPA by living arrangement", ylab = "GPA")

stripchart(GPA ~ Live, data = gpa, vertical = TRUE, method = "jitter",
           add = TRUE, pch = 19, col = "grey30")

boxplot(GPA ~ YearF, data = gpa, col = "lightyellow",
        main = "GPA by year of study", xlab = "Year", ylab = "GPA")

boxplot(GPA ~ ADHDF, data = gpa, col = "mistyrose",
        main = "GPA by ADHD / study-affecting condition", ylab = "GPA")

profile_vars <- c("Attend", "StudyDay", "StudyEnd", "Sleep", "SNS",
                  "Cellphone", "Leisure", "Commute", "WorkHr", "Activity")

yuksek <- gpa[gpa$HighGPA == "High", ]
dusuk  <- gpa[gpa$HighGPA == "Not high", ]

profil <- data.frame()

for (v in profile_vars) {
  ort_yuksek <- mean(yuksek[[v]], na.rm = TRUE)
  ort_dusuk  <- mean(dusuk[[v]],  na.rm = TRUE)
  satir <- data.frame(variable = v,
                      High = round(ort_yuksek, 2),
                      NotHigh = round(ort_dusuk, 2),
                      Difference = round(ort_yuksek - ort_dusuk, 2))
  profil <- rbind(profil, satir)
}
profil

par(mfrow = c(2, 2))

plot(gpa$Attend, gpa$GPA, pch = 19, xlab = "Weeks attended (of 14)", ylab = "GPA", main = "Attendance")
plot(gpa$StudyEnd, gpa$GPA, pch = 19, xlab = "Weekend study hours", ylab = "GPA", main = "Weekend study")
plot(gpa$Sleep, gpa$GPA, pch = 19, xlab = "Sleep hours per day", ylab = "GPA", main = "Sleep")
plot(gpa$Cellphone, gpa$GPA, pch = 19, xlab = "Phone minutes in lecture", ylab = "GPA", main = "Phone use")

par(mfrow = c(1, 1))

plot(gpa$Attend, gpa$GPA, pch = 19, xlab = "Weeks attended (of 14)", ylab = "GPA",
     main = "GPA vs attendance")
abline(lm(GPA ~ Attend, data = gpa), col = "red", lwd = 2)

cov(gpa$GPA, gpa$Attend)
cor(gpa$GPA, gpa$Attend)

kov <- cov(gpa$GPA, gpa$Attend)
sd1 <- sd(gpa$GPA)
sd2 <- sd(gpa$Attend)
kov / (sd1 * sd2)

cov(gpa$GPA, gpa$Commute, use = "complete.obs")
cov(gpa$GPA, gpa$Commute / 60, use = "complete.obs")
cor(gpa$GPA, gpa$Commute, use = "complete.obs")
cor(gpa$GPA, gpa$Commute / 60, use = "complete.obs")

gpa$StudyTotal <- gpa$StudyDay + gpa$StudyEnd

all_num <- c("Attend", "StudyDay", "StudyEnd", "StudyTotal", "Sleep", "SNS",
             "Cellphone", "Leisure", "Commute", "WorkHr", "Activity", "Classes", "Year")

r_gpa <- c()
for (v in all_num) {
  r <- cor(gpa$GPA, gpa[[v]], use = "complete.obs")
  r_gpa <- c(r_gpa, r)
}
names(r_gpa) <- all_num

sort(round(r_gpa, 2))

r_sirali <- sort(r_gpa)
renkler <- ifelse(r_sirali > 0, "steelblue", "firebrick")
par(mar = c(4, 7, 3, 1))
barplot(r_sirali, horiz = TRUE, las = 1, col = renkler,
        main = "Correlation with GPA", xlim = c(-1, 1))
abline(v = 0)
par(mar = c(4, 4, 3, 1))

round(cor(gpa[, c("GPA", "Attend", "StudyEnd", "Sleep", "SNS", "Cellphone")],
          use = "pairwise.complete.obs"), 2)

pairs(gpa[, c("GPA", "Attend", "StudyEnd", "Sleep", "Cellphone")], pch = 19)

plot(gpa$Attend, gpa$GPA, pch = 19, xlab = "Weeks attended (of 14)", ylab = "GPA")
text(gpa$Attend, gpa$GPA, labels = gpa$ID, pos = 4, cex = 0.7)

gpa[gpa$Attend == min(gpa$Attend), c("ID", "GPA", "Attend", "Year", "Sleep")]

cor(gpa$GPA, gpa$Attend)

without7 <- gpa[gpa$ID != 7, ]
cor(without7$GPA, without7$Attend)

cor(gpa$GPA, gpa$Sleep)

tapply(gpa$Sleep, gpa$ADHDF, mean)

tapply(gpa$Sleep, gpa$YearF, mean)

yr2 <- gpa[gpa$Year == 2, ]
cor(yr2$GPA, yr2$Sleep)

renk <- ifelse(gpa$ADHD == 1, "firebrick", "grey40")
plot(gpa$Sleep, gpa$GPA, pch = 19, col = renk,
     xlab = "Sleep hours per day", ylab = "GPA",
     main = "GPA vs sleep (red = ADHD/condition)")

png("fig_gpa_by_live.png", width = 900, height = 600, res = 120)
boxplot(GPA ~ Live, data = gpa, col = "lightblue",
        main = "GPA by living arrangement", ylab = "GPA")
dev.off()

write.csv(profil, "table_high_gpa_profile.csv", row.names = FALSE)
