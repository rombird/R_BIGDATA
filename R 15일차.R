# 은닉층 여러개 쌓아보기
install.packages('neuralnet')
library(neuralnet)

View(iris)
iris2 <- cbind(scale(iris[-5]),iris[5]) # scale함수를 이용하여 iris데이터 표준화

index <- ""  # index 초기화
index <- sample(1:150, 105)

train <- iris2[index,]
nrow(train)
test <- iris2[-index,]
nrow(test)

m1 <- neuralnet(Species ~., data = train, hidden = c(2,3,2))
plot(m1)

pre <- predict(m1, test, type = 'class')
pre

pre1 <- round(pre)
a <- ifelse(pre1[,1] == 1, 'setosa', ifelse(pre1[,2] == 1, 'versicolor', ifelse(pre1[,3] == 1, 'virginica', '')))

actual <- test$Species
table(actual, a)

#######
wine <- read.csv('wine.csv')
View(wine)
str(wine) 
wine$Type <- as.factor(wine$Type) # Type : chr -> Factor 바뀜

wine1 <- cbind(scale(wine[-1]), wine[1])
str(wine1)

nrow(wine1)
index <- ""
index <- sample(1:178, 178*0.7)
train <- wine1[index,]
nrow(train) # 124
test <- wine1[-index,]
nrow(test) # 54

str(train)
str(test)
m1 <- neuralnet(Type ~ ., data = train, hidden = c(2, 3, 2))
plot(m1)

pre <- predict(m1, test, type = 'class')
pre
prero <- round(pre)
prero

# 분류형태로 변환
a <- ifelse(prero[,1] == 1, 't1', ifelse(prero[,2] == 1, 't2', ifelse(prero[,3] == 1, 't3','')))
a
pre2 <- data.frame(prero)
pre2

pre3 <- cbind(pre2, a) 
pre3

actual <- test$Type
table(actual, a)


##########
# 군집분석
# 계층적 군집 
iris2 <- iris[-5]
iris2
euclid <- dist(iris2, method = 'euclidean')
hc1 <- hclust(euclid, method = 'single')
plot(hc1, hang = -1, main = '단일연결법dendrogram', las = 1)

hc2 <- hclust(euclid, method = 'complete')
plot(hc2, hang = -1, main = '완전연결법dendrogram', las = 1)

hc3 <- hclust(euclid, method = 'average')
plot(hc3, hang = -1, main = '평균연결법dendrogram', las = 1)

hc4 <- hclust(euclid, method = 'centroid')
plot(hc4, hang = -1, main = '중심연결법dendrogram', las = 1)

hc5 <- hclust(euclid, method = 'ward.D')
plot(hc5, hang = -1, main = '와이드연결법dendrogram', las = 1)

install.packages('NbClust')
library(NbClust)
nc <- NbClust(iris2, distance = 'euclidean', min.nc = 2, max.nc = 15, method = 'average')
nc

# 비계층적 군집
wine <- read.csv('wine.csv')
View(wine)
mydata <- wine[-1]
euclid <- dist(mydata, method = 'euclidean')
hc <- hclust(euclid)
hc
plot(hc, hang = -1, main = '완전연결법dendrogram', las = 1)
nc <- NbClust(mydata, distance = 'euclidean', min.nc = 2, max.nc = 15, method = 'complete')
nc
fit <- kmeans(x=mydata, centers = 2)
fit
fit$cluster
fit$centers
library(cluster)
clusplot(mydata, fit$cluster, color = TRUE, shade = TRUE, labels = 2, lines = 0)

mydata <- scale(mydata)
euclid <- dist(mydata, method = 'euclidean')
hc <- hclust(euclid)
hc
plot(hc, hang = -1, main = '완전연결법dendrogram', las = 1)
nc <- NbClust(mydata, distance = 'euclidean', min.nc = 2, max.nc = 15, method = 'complete')
nc

fit <- kmeans(mydata, centers = 3)
fit
fit$cluster
clusplot(mydata, fit$cluster, color = TRUE, shade = TRUE, labels = 2, lines = 0)

# 실습
iris
iris2 <- iris[-5]
eu <- dist(iris2, method = 'euclidean')
h <- hclust(eu, method = 'complete')
h
plot(h, hang = -1, main = '완전연결법', las = 1)
nbc <- NbClust(iris2, distance = 'euclidean', min.nc = 2, max.nc = 15, method = 'average')


myiris <- iris[1:4]
fit <- kmeans(x = myiris, center = 3)
fit
clusplot(myiris, fit$cluster, color = TRUE, shade = TRUE, labels = 2, lines = 0)





