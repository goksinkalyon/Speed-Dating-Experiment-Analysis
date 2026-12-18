data1 <- speeddatingdata_proje

library(dplyr)

#unique kisiler aliniyor

datauq <- data1[!duplicated(data1$iid), ]


#KATILIMCILAR VE ONLARIN GORUSTUGU KISILER YANI PARTNERLERI OLMAK UZERE IKI GRUP INSAN VAR. KATILIMCILARA BAZEN SUBJECT DIYORUM. BAZEN IKI GRUBU BIRLESTIRIP ANALIZ YAPARKEN DENEYE KATILAN HERKES MANASINDA KATILIMCILAR DIYORUM.
#DEGISKENLERI _o ILE BITEN GRUP PARNTERLERDIR.

#katilimcilarin ve partnerlerinin olmak uzere iki ayri karsi cinste neyi gormek istediklerine dair veri var
#deneyin dogasi geregi bazi wavelerde 1-10 arasi, bazilarindaysa toplam 100 olacak sekilde degerlendirilmis. bu iki farkli
#veri ayri olarak degerlendirilecek.

data1_5v10_21 <- filter(datauq, wave %in% c(1:5,10:21))

data6_9 <- filter(datauq, wave %in% 6:9)


#gozlemlerin buyuk bir kismi 100 puanin dagitildigi wavede oldugu icin 1-5 ve 10-21e ait veriler kullaniliyor

#katilimcilarin partnerlerinin cinsiyet sutunu ekleniyor

data1_5v10_21$partner_gender <- 1 - data1_5v10_21$gender

#katilimcilarin karsi cinste aradiklari ayriliyor

subjectpref <- select(data1_5v10_21,gender,iid, attr1_1, sinc1_1, intel1_1, fun1_1, amb1_1, shar1_1)

#partnerlerin karsi cinste aradiklari ayriliyor

partnerpref <- select(data1_5v10_21,pid,partner_gender, pf_o_att,pf_o_sin,pf_o_int,pf_o_fun,pf_o_amb,pf_o_sha)

#partnerlerden unique kisiler aliniyor

partnerprefuq <- partnerpref[!duplicated(partnerpref$pid),]

#partnerlerin verisinin sutunlarını katilimcilarla esitlemek icin islemler yapiliyor

subjectpref1<- select(subjectpref, -iid)
partnerprefuq1 <- select(partnerprefuq, -pid)
names(partnerprefuq1) <- c("gender","attr1_1","sinc1_1","intel1_1","fun1_1","amb1_1","shar1_1")

prefcomb <- bind_rows(subjectpref1,partnerprefuq1)

sum(is.na(prefcomb))

prefcomb[!complete.cases(prefcomb), ]

#NAlar impute yapilamiyor o yüzden satirlar tamamiyla cikarilacak

prefcomb <- na.omit(prefcomb)

#insanların karsi cinste neyi aradigini iddia ettiklerinin grafigi

mean_df <- aggregate(. ~ gender, data = prefcomb, FUN = function(x) mean(x, na.rm = TRUE))

long_df <- reshape(mean_df,
                   varying = names(mean_df)[-1],
                   v.names = "mean_value",
                   timevar = "variable",
                   times = names(mean_df)[-1],
                   direction = "long")

library(ggplot2)

prefcomb$gender <- factor(prefcomb$gender, levels = c(0, 1), labels = c("female", "male"))

mean_df <- aggregate(. ~ gender, data = prefcomb, FUN = function(x) mean(x, na.rm = TRUE))

long_df <- reshape(mean_df,
                   varying = names(mean_df)[-1],
                   v.names = "mean_value",
                   timevar = "variable",
                   times = names(mean_df)[-1],
                   direction = "long")

library(ggplot2)

ggplot(long_df, aes(x = variable, y = mean_value, fill = gender)) +
  geom_bar(stat = "identity", width = 0.6) +
  geom_text(aes(label = round(mean_value, 1)), vjust = -0.5, size = 3.5) +
  facet_wrap(~ gender) +
  labs(title = "Cinsiyete Göre Ortalama Değerler",
       x = "Değişken",
       y = "Ortalama") +
  theme_minimal(base_size = 13) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    strip.text = element_text(face = "bold", size = 14),
    plot.title = element_text(face = "bold", hjust = 0.5)
  ) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1)))

#kadinlarda dengeli bir dagilimi soz konusu. en yuksek puani zekaya vermisler. hemen ardindan yaklasik ayni puanlarla samimiyet, cekicilik ve mizah geliyor. en az puanlariysa azim ve ortak ilgi alanlari almis

#erkekler en yuksek puani azimsanamayacak bir farkla cekicilige vermis. hemen ardindan zeka,mizah,samimiyet geliyor. en az puanlariysa azim ve ortak ilgi alanlari almis.

#SONUC: Kadinlarin karsi cinste aradiklarini iddia ettikleri ozellikler dengeli diyebiliriz. En cok zekayi aradiklarini iddia ediyorlar. Azim ve ortak ilgi alanlarina onem vermediklerini iddia ediyorlar.
#Erkeklerin karsi cinste aradiklarini iddia ettikleri ozelliklerde alimlilik dikkat cekici derecede yuksek. Dıs gorunuse kadinlardan daha fazla baktiklarini iddia ediyorlar. Zekaya yaklasik kadinlar kadar onem verdiklerini iddia ediyorlar. Azim ozelligine kadinlar kadar onem vermiyorlar.

#insanlar karsi cinsin ne bekledigini dusunuyor.


opposite_pref<- select(data1_5v10_21,gender, attr2_1, sinc2_1, intel2_1, fun2_1, amb2_1, shar2_1)

sum(is.na(opposite_pref))

opposite_pref[!complete.cases(opposite_pref), ]

#NAlar impute yapilamiyor o yüzden satirlar tamamiyla cikarilacak

opposite_pref <- na.omit(opposite_pref)

#insanlarin karsi cinsin neye onem verdigini dusundugunun grafigi


mean_dfopposite <- aggregate(. ~ gender, data = opposite_pref, FUN = function(x) mean(x, na.rm = TRUE))


long_dfopposite <- reshape(mean_dfopposite,
                   varying = names(mean_dfopposite)[-1],
                   v.names = "mean_value",
                   timevar = "variable",
                   times = names(mean_dfopposite)[-1],
                   direction = "long")

library(ggplot2)

ggplot(long_dfopposite, aes(x = variable, y = mean_value, fill = gender)) +
  geom_bar(stat = "identity", width = 0.6) +
  geom_text(aes(label = round(mean_value, 1)), vjust = -0.5, size = 3.5) +
  facet_wrap(~ gender) +
  labs(title = "Cinsiyete Göre Ortalama Değerler",
       x = "Değişken",
       y = "Ortalama") +
  theme_minimal(base_size = 13) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    strip.text = element_text(face = "bold", size = 14),
    plot.title = element_text(face = "bold", hjust = 0.5)
  ) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1)))

#Kadinlar dikkat cekici bir cogunlukla erkeklerin alimliga onem verdigini dusunuyor. Ardindan mizah geliyor. Erkeklerin karsi cinste bakacagi son seyin azim oldugunu dusunuyorlar.
#Erkekler de kadinlar icin aynı seyi dusunuyor ve ayni kadinlar gibi onlar icin de alimliligin hemen ardindan mizah geliyor. Kadınlarin aksine karsi cinslerinin zeka, azim ve ictenlige onem verdiklerini dusunuyorlar. En az ilgi gosterecekleri ozelligin ortak ilgi alanlarinin varligi oldugunu dusunuyorlar.

#SONUC: Kadinlar da erkekler karsi cinsin en cok aradigi ozelligin alimlilik oldugunu dusunuyor. İki taraf da bir sonraki onemli ozelligin mizah oldugunu dusunuyorlar. Kadinlarin aksine erkekler karsi cinsinin zeka,azim ve ictenlik ozelliklerini aradigini dusunuyorlar.

#katilimcilarin kendilerini nasil degerlendirdigi

self<- select(data1_5v10_21,gender, attr3_1, sinc3_1, intel3_1, fun3_1, amb3_1)

sum(is.na(self))

self[!complete.cases(self), ]

#NAlar impute yapilamiyor bu yüzden satirlar tamamiyla cikarilacak

self <- na.omit(self)

self$gender <- factor(self$gender, levels = c(0, 1), labels = c("female", "male"))

mean_self <- aggregate(. ~ gender, data = self, FUN = function(x) mean(x, na.rm = TRUE))

#grafigi

long_self <- reshape(mean_self,
                           varying = names(mean_self)[-1],
                           v.names = "mean_value",
                           timevar = "variable",
                           times = names(mean_self)[-1],
                           direction = "long")

library(ggplot2)

ggplot(long_self, aes(x = variable, y = mean_value, fill = gender)) +
  geom_bar(stat = "identity", width = 0.6) +
  geom_text(aes(label = round(mean_value, 1)), vjust = -0.5, size = 3.5) +
  facet_wrap(~ gender) +
  labs(title = "Cinsiyete Göre Ortalama Değerler",
       x = "Değişken",
       y = "Ortalama") +
  theme_minimal(base_size = 13) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    strip.text = element_text(face = "bold", size = 14),
    plot.title = element_text(face = "bold", hjust = 0.5)
  ) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1)))

#Her iki cinsiyet de kendi ozelliklerine yuksek puanlar vermis. Kadinlarin kendilerine en yuksek puani verdigi ozellik ictenlikkten en az puan verdikleri ozellik alimlilik.
#Erkekler kendilerine en yuksek puanlari zeka icin verirken en dusuk puanlari alimlilik icin vermis.

#SONUC: Cinsiyetten bagimsiz herkes kendisini yuksek puanlamis ve puan dagilimlari her iki cinsiyette de yaklasik degerlerde. Kadinlar ictenliklerine en yuksek puani verirken erkekler zekasina en yuksek puanlari vermis.

#Bazi wavelerde kisitli tercihler varken bazilarinsaysa bu durum yok. Insanlarin deneyden once iddia ettikleriyle tercih ettikleri kisilere verdikleri puanlarin kiyaslanarak bu konuda ne kadar isabetli olduklarini gormek icin ayni sartlarin uygulandigi gozlemler kullanilacaktir.


data_homogen <- filter(data1_5v10_21, wave %in% c(1:4,10:11,15:17))

data_homogen <- filter(data_homogen, condtn %in% 2)

#subjectlerin karsi cinste aradiklarini iddia ettikleri

subjectprefhom <- select(data_homogen,gender,iid, attr1_1, sinc1_1, intel1_1, fun1_1, amb1_1, shar1_1)

#partnerlerin karsi cinste aradiklarini iddia ettikleri

data_homogen$partner_gender <- 1 - data_homogen$gender

partnerprefhom <- select(data_homogen,pid,partner_gender, pf_o_att,pf_o_sin,pf_o_int,pf_o_fun,pf_o_amb,pf_o_sha)
partnerprefuqhom <- partnerprefhom[!duplicated(partnerprefhom$pid),]

#birlestiriliyorlar

subjectprefhom1<- select(subjectprefhom, -iid)
partnerprefuqhom1 <- select(partnerprefuqhom, -pid)
names(partnerprefuqhom1) <- c("gender","attr1_1","sinc1_1","intel1_1","fun1_1","amb1_1","shar1_1")

prefcombhom <- bind_rows(subjectprefhom1,partnerprefuqhom1)

sum(is.na(prefcombhom))

prefcombhom[!complete.cases(prefcombhom), ]

prefcombhom <- na.omit(prefcombhom)

#grafigi

prefcombhom$gender <- factor(prefcombhom$gender, levels = c(0, 1), labels = c("female", "male"))

mean_hom <- aggregate(. ~ gender, data = prefcombhom, FUN = function(x) mean(x, na.rm = TRUE))


long_hom <- reshape(mean_hom,
                     varying = names(mean_hom)[-1],
                     v.names = "mean_value",
                     timevar = "variable",
                     times = names(mean_hom)[-1],
                     direction = "long")

library(ggplot2)

ggplot(long_hom, aes(x = variable, y = mean_value, fill = gender)) +
  geom_bar(stat = "identity", width = 0.6) +
  geom_text(aes(label = round(mean_value, 1)), vjust = -0.5, size = 3.5) +
  facet_wrap(~ gender) +
  labs(title = "Cinsiyete Göre Ortalama Değerler",
       x = "Değişken",
       y = "Ortalama") +
  theme_minimal(base_size = 13) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    strip.text = element_text(face = "bold", size = 14),
    plot.title = element_text(face = "bold", hjust = 0.5)
  ) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1)))

#ayni kisilerin tercihlerinden yola cikarak neye onem verdikleri

subjectreel <- select(data_homogen,gender,iid, attr, sinc, intel, fun, amb, shar,dec)
subjectreel <- subjectreel[subjectreel$dec == 1, ]
partnereel <- select(data_homogen,pid,partner_gender, attr_o,sinc_o,intel_o,fun_o,amb_o,shar_o,dec_o)
partnereeluq <- partnereel[!duplicated(partnereel$pid),]
partnereeluq <- partnereeluq[partnereeluq$dec_o == 1, ]

subjectreel<- select(subjectreel, -iid)
partnereeluq <- select(partnereeluq, -pid)
names(partnereeluq) <- c("gender","attr","sinc","intel","fun","amb","shar","dec")

reelcomb <- bind_rows(subjectreel,partnereeluq)

sum(is.na(reelcomb))

reelcomb[!complete.cases(reelcomb), ]

# Her satırda kaç tane NA var
na_count_per_row <- rowSums(is.na(reelcomb))

# 3 veya daha fazla eksik varsa, o satırı at
reelcomb1 <- reelcomb[na_count_per_row < 3, ]

#kalanlarin impute edilmesi

for (col in names(reelcomb1)) {
  if (is.numeric(reelcomb1[[col]])) {
    reelcomb1[[col]][is.na(reelcomb1[[col]])] <- mean(reelcomb1[[col]], na.rm = TRUE)
  }
}

sum(is.na(reelcomb1))

reelcomb1 <- subset(reelcomb1, select = -dec)

reelcomb1$gender <- factor(reelcomb1$gender, levels = c(0, 1), labels = c("female", "male"))

mean_r <- aggregate(. ~ gender, data = reelcomb1, FUN = function(x) mean(x, na.rm = TRUE))

long_r <- reshape(mean_r,
                   varying = names(mean_r)[-1],
                   v.names = "mean_value",
                   timevar = "variable",
                   times = names(mean_r)[-1],
                   direction = "long")

library(ggplot2)

ggplot(long_r, aes(x = variable, y = mean_value, fill = gender)) +
  geom_bar(stat = "identity", width = 0.6) +
  geom_text(aes(label = round(mean_value, 1)), vjust = -0.5, size = 3.5) +
  facet_wrap(~ gender) +
  labs(title = "Cinsiyete Göre Ortalama Değerler",
       x = "Değişken",
       y = "Ortalama") +
  theme_minimal(base_size = 13) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    strip.text = element_text(face = "bold", size = 14),
    plot.title = element_text(face = "bold", hjust = 0.5)
  ) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1)))

#Her iki cinsiyette her ozelligi yuksek puanladiklari insanlara olumlu bakmislar. Dengeli bir dagilim var.
#Kadinlarin tercih ettigi erkeklerde en yuksek puan alan ozellik zeka olmus. Hemen ardindan birbirine yakin puanlarla mizah, ictenlik ve azim geliyor. En az puanlariysa alimlilik ve ortak ilgi alanlarinin varligi almis.
#Erkeklerde de en yuksek puanı zeka almis hemen ardindan birbirine yakin puanlarla ictenlik,mizah ve azim geliyor. En az puaniysa alimlilik ve ortak ilgi alanlari almis.
#SONUC:Her iki cinsiyette dengeli bir bicimde her ozelligi yuksek olan insanlara yoneliyor. Her iki taraf icin de en onemli ozellik zeka ve en az onemli ozellikler alimlik ve ortak ilgi alanlari.

#Tercih edildigi iddia edilen ozelliklerle, tercih edilen kisilerin ozelliklerinin karsilastirilmasi
#Daha once bu tur bir sorunu gidermek icin waveler ayrilmis olsa da deneyden once 1-100 puan dagitimi yapmis herkes deneyden sonra partnerlerini 1-10 arasi ve toplami 10 olmayacak bicimde puanlamis. Bundan yola cikarak iddia edilen puanlarla bu puanlari olceklendirmenin mumkun oldugu kanisina variliyor.


scale_to_range <- function(x, new_min, new_max) {
  old_min <- min(x, na.rm = TRUE)
  old_max <- max(x, na.rm = TRUE)
  scaled <- (x - old_min) / (old_max - old_min) * (new_max - new_min) + new_min
  return(scaled)
}

# Sayısal sütunlar
num_cols <- 2:7

prefsc <- prefcombhom
for(i in num_cols){
  prefsc[, i] <- scale_to_range(prefcombhom[, i], 1, 10)
}

#grafigi


mean_sc <- aggregate(. ~ gender, data = prefsc, FUN = function(x) mean(x, na.rm = TRUE))

long_sc <- reshape(mean_sc,
                  varying = names(mean_sc)[-1],
                  v.names = "mean_value",
                  timevar = "variable",
                  times = names(mean_sc)[-1],
                  direction = "long")

library(ggplot2)

ggplot(long_sc, aes(x = variable, y = mean_value, fill = gender)) +
  geom_bar(stat = "identity", width = 0.6) +
  geom_text(aes(label = round(mean_value, 1)), vjust = -0.5, size = 3.5) +
  facet_wrap(~ gender) +
  labs(title = "Cinsiyete Göre Ortalama Değerler",
       x = "Değişken",
       y = "Ortalama") +
  theme_minimal(base_size = 13) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    strip.text = element_text(face = "bold", size = 14),
    plot.title = element_text(face = "bold", hjust = 0.5)
  ) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1)))


#grafikleri yanyana görmek 

install.packages("gridExtra")

library(gridExtra)

p1 <- ggplot(long_sc, aes(x = variable, y = mean_value, fill = gender)) +
  geom_bar(stat = "identity", width = 0.6) +
  geom_text(aes(label = round(mean_value, 1)), vjust = -0.5, size = 3.5) +
  facet_wrap(~ gender) +
  labs(title = "Cinsiyete Göre Ortalama Değerler (IDDIA_EDILEN)",
       x = "Değişken",
       y = "Ortalama") +
  theme_minimal(base_size = 13) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    strip.text = element_text(face = "bold", size = 14),
    plot.title = element_text(face = "bold", hjust = 0.5)
  ) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1)))

p2 <- ggplot(long_r, aes(x = variable, y = mean_value, fill = gender)) +
  geom_bar(stat = "identity", width = 0.6) +
  geom_text(aes(label = round(mean_value, 1)), vjust = -0.5, size = 3.5) +
  facet_wrap(~ gender) +
  labs(title = "Cinsiyete Göre Ortalama Değerler (REEL)",
       x = "Değişken",
       y = "Ortalama") +
  theme_minimal(base_size = 13) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    strip.text = element_text(face = "bold", size = 14),
    plot.title = element_text(face = "bold", hjust = 0.5)
  ) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1)))

grid.arrange(p1, p2, ncol = 2)

###GOKSO SONUCLAR ILGINC DAHA ONCEKI HICBIR ANALIZE BENZEMIYOR :D BAZI DEGISKENLER INANDIRICI GELMEDI AMA WAVELERI BOLMEK NEDEN OLMUS OLABILIR. ANALIZ BUNU GOSTERDIYSE BUDUR
##YORUMLAMA GOKSIN KALYONA BIRAKILMISTIR
#:D

###MODELLEME###

#ozelliklerler birlikte like ve dec degiskeni hem subject hem partnerlar icin aliniyor

sub <- select(data_homogen,gender,iid, attr, sinc, intel, fun, amb, shar,dec,like)
par <- select(data_homogen,pid,partner_gender, attr_o,sinc_o,intel_o,fun_o,amb_o,shar_o,dec_o,like_o)
par <- par[!duplicated(par$pid),]

sub<- select(sub, -iid)
par <- select(par, -pid)
names(par) <- c("gender","attr","sinc","intel","fun","amb","shar","dec","like")

dfcomb <- bind_rows(sub,par)

#veri hazir

###Varsayimlar

##Eksik Veri Kontrolu

sum(is.na(dfcomb))

print(dfcomb[!complete.cases(dfcomb), ],n = 58)

#%30dan fazla eksik veri iceren satirlar cikariliyor

dfcomb <- dfcomb[rowMeans(is.na(dfcomb)) < 0.3, ]

#degiskenlerin NA oranina bakiliyor

colSums(is.na(dfcomb)) / nrow(dfcomb)

#NAlar icin MCAR testi

install.packages("MissMech")
library(MissMech)

TestMCARNormality(dfcomb)

#NAlar MCAR ama shar'da %15 eksik oldugundan imputation yapilacak

install.packages("mice")
library(mice)

imputed_data <- mice(dfcomb, m = 5, maxit = 50, method = 'pmm', seed = 123)

dfcombim <- complete(imputed_data, 1)

##Hedef Degiskenin Dengesinin Kontrolu

table(dfcombim$dec)

#Dengesizlik oldugu icin SMOTE uygulaniyor

install.packages("ROSE")
library(ROSE)

set.seed(3169)
df_rose <- ROSE(dec ~ ., data = dfcombim, seed = 1)$data

table(df_rose$dec)

#basarili bir smote

##Coklu Dogrusal Baglanti Kontrolu

library(car)
model <- glm(dec ~ attr + sinc + intel + fun + amb + shar + like + gender, 
             data = df_rose, family = binomial)
vif(model)

#Sorun yok

model1 <- glm(dec ~ attr + sinc + intel + fun + amb + shar + like,
             data = df_rose, family = binomial)

summary(model1)

#cinko karbon lojistige gore yalnizca like anlamli ve guclu bir etkisi var attr, intel, fun %10 duzeyinde sinirda etkili OLABİLİR

#Random Forest ve SVM

install.packages("caret")
install.packages("e1071")
install.packages("randomForest")
install.packages("pROC")

library(caret)
library(e1071)
library(randomForest)
library(pROC)

set.seed(3169)

# Eğitim/Test bölünmesi
index <- createDataPartition(df_rose$dec, p = 0.7, list = FALSE)
train_data <- df_rose[index, ]
test_data  <- df_rose[-index, ]

# 1. Lojistik Regresyon
model_log <- glm(dec ~ ., data = train_data, family = binomial)
pred_log <- predict(model_log, test_data, type = "response")
pred_log_class <- ifelse(pred_log > 0.5, 1, 0)

# 2. Random Forest
model_rf <- randomForest(as.factor(dec) ~ ., data = train_data)
pred_rf <- predict(model_rf, test_data, type = "response")

# 3. SVM
model_svm <- svm(as.factor(dec) ~ ., data = train_data, probability = TRUE)
pred_svm <- predict(model_svm, test_data, probability = TRUE)

# Performans karşılaştırması
confusionMatrix(as.factor(pred_log_class), as.factor(test_data$dec), positive = "1")
confusionMatrix(pred_rf, as.factor(test_data$dec), positive = "1")
confusionMatrix(pred_svm, as.factor(test_data$dec), positive = "1")

# ROC eğrisi ve AUC (örnek: Lojistik ve RF)
roc_log <- roc(test_data$dec, pred_log)
roc_rf <- roc(test_data$dec, as.numeric(pred_rf))

plot(roc_log, col = "blue", main = "ROC Curves")
lines(roc_rf, col = "red")
legend("bottomright", legend = c("Logistic", "RF"), col = c("blue", "red"), lwd = 2)



#ROC eğrisi ile hangi model daha iyi ayrım yapıyor göreceksin.

#Confusion Matrix ile sınıflandırma doğruluğunu ve hatalarını analiz edersin.

###MODELLERIN EGITILMESİ

install.packages("class")

library(caret)
library(e1071)
library(randomForest)
library(class)
library(pROC)

set.seed(123)

# Eğitim/Test bölünmesi
index <- createDataPartition(df_rose$dec, p = 0.7, list = FALSE)
train_data <- df_rose[index, ]
test_data  <- df_rose[-index, ]

# Lojistik Regresyon
model_log <- glm(dec ~ ., data = train_data, family = binomial)
pred_log <- predict(model_log, test_data, type = "response")
pred_log_class <- ifelse(pred_log > 0.5, 1, 0)

# Random Forest
model_rf <- randomForest(as.factor(dec) ~ ., data = train_data)
pred_rf <- predict(model_rf, test_data)

# SVM
model_svm <- svm(as.factor(dec) ~ ., data = train_data, probability = TRUE)
pred_svm <- predict(model_svm, test_data)

# k-NN (özellikle skorlama için scale etmeyi unutma)
train_knn <- train_data
test_knn <- test_data

train_knn[, -which(names(train_knn) == "dec")] <- scale(train_knn[, -which(names(train_knn) == "dec")])
test_knn[, -which(names(test_knn) == "dec")] <- scale(test_knn[, -which(names(test_knn) == "dec")])

pred_knn <- knn(train = train_knn[, -which(names(train_knn) == "dec")],
                test  = test_knn[, -which(names(test_knn) == "dec")],
                cl = train_knn$dec, k = 5)

#Model Performanslarinin Kiyasi

# Confusion matrix'ler
cm_log <- confusionMatrix(as.factor(pred_log_class), as.factor(test_data$dec), positive = "1")
cm_rf  <- confusionMatrix(pred_rf, as.factor(test_data$dec), positive = "1")
cm_svm <- confusionMatrix(pred_svm, as.factor(test_data$dec), positive = "1")
cm_knn <- confusionMatrix(pred_knn, as.factor(test_data$dec), positive = "1")

# Özet karşılaştırma
list(
  Logistic_Accuracy = cm_log$overall["Accuracy"],
  RF_Accuracy       = cm_rf$overall["Accuracy"],
  SVM_Accuracy      = cm_svm$overall["Accuracy"],
  KNN_Accuracy      = cm_knn$overall["Accuracy"]
)

#ROC, AUC

# ROC eğrisi için numeric olmalı
roc_log <- roc(test_data$dec, pred_log)
roc_rf  <- roc(test_data$dec, as.numeric(pred_rf))
roc_svm <- roc(test_data$dec, as.numeric(pred_svm))
roc_knn <- roc(test_data$dec, as.numeric(pred_knn))

# ROC çizimi
plot(roc_log, col = "blue", main = "ROC Curves")
lines(roc_rf, col = "red")
lines(roc_svm, col = "green")
lines(roc_knn, col = "purple")
legend("bottomright", legend = c("Logistic", "RF", "SVM", "k-NN"),
       col = c("blue", "red", "green", "purple"), lwd = 2)

#Her modelin doğruluk oranı, F1 skoru ve confusion matrix

#ROC eğrileri ve AUC kıyaslamaları

#Hangi modelin en iyi performansı verdiğine dair açık bir fikir

#diyor chatgpt

#kiyaslamalar ortada degerlere gore tartismalari ortaya koyup bir model secmeni arz ederim, kolay gelsin -E.C

