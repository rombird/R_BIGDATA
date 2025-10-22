## 다중회귀분석의 변수선택방법
# 1. 전진선택법(forward selection) -> forward
# 
# 2. 후진제거법(backward elimination) -> backward
# 3. 단계선택법(stepwise method) -> both
# step(lm(종속변수 ~ 설명변수, 데이터셋), 
# scope = list(lower=~1, upper=~설명변수), direction='변수선택방법')


# 2. 후진제거법(backward elimination)
x1 <- c(7,1,11,11,7,11,3,1,2,21,1,11,10)
x2 <- c(26,29,56,31,52,55,71,31,54,47,40,66,68)
x3 <- c(6,15,8,8,6,9,17,22,18,4,23,9,8)
x4 <- c(60,52,20,47,33,22,6,44,22,26,34,12,12)
y <- c(78.5,74.3,104.3,87.6,95.9,109.2,102.7,72.5,93.1,115.9,83.8,113.3,109.4)

df <- data.frame(x1, x2, x3, x4, y)
head(df)
a1 <- lm(y ~ ., df)
a1
summary(a1)
# 결과
# x3의 유의수준 : 0.8959, x4의 유의수준 0.8441

# x3를 제거한 회귀식
a2 <- lm(y ~ x1+x2+x4, df)
summary(a2)
# 결과 : x4의 유의수준 0.205395

# x3, x4를 제거한 회귀식
a3 <- lm(y ~ x1+x2, df)
summary(a3)


# 전진선택법 - step()함수
step(lm(y ~ 1, df), scope = list(lower = ~1, upper = ~x1+x2+x3+x4), direction = "forward")

# 단계별선택법 
step(lm(y ~ 1, df), scope = list(lower = ~1, upper=~x1+x2+x3+x4), direction='both')
step(lm(y ~ ., df), scope=list(lower= ~1, upper= ~x1+x2+x3+x4), direction='both')


## 실습
head(mtcars)
step(lm(mpg ~ 1, mtcars), scope = list(lower = ~1, upper =~.), direction='forward')
step(lm(mpg ~ ., mtcars), scope = list(lower = ~1, upper =~.), direction='backward')
# AIC값보다 작은변수 중 제일 작은변수 1개씩 제거하면서 다음 step 진행
# mpg = 9.618 -3.917*wt + 1.226*qsec + 2.936*am
step(lm(mpg ~ 1, mtcars), scope = list(lower = ~1, upper =~.), direction='both')


#######인공신경망 --> 집에가서 강의 다시듣고 관련부분 강의찾아서 들어보기 여러번 반복해서 듣기
# 인공지능 > 머신러닝 > 딥러닝

## 머신러닝 
# 지도학습 -> 예측, 분류
# 비지도학습 -> 연관규칙, 군집
# 강화학습 -> 보상

## 인공신경망
# DNN(심층신경망)
# CNN(합성곱신경망)
# RNN(순환신경망)

## 인공신경망(분류분석)
## 활성화 함수
# 렐루(ReLU) : 0보다 작은 값은 0을 반환, 0보다 큰 값은 그대로 반환(은닉층에 많이 사용)
# 소프트맥스(softmax) : 결과값의 총합은 1(출력층에 많이 사용)

# 역전파 알고리즘

## 인공신경망 실습
install.packages('nnet')
library(nnet)
install.packages('reshape')
library(reshape)
install.packages('scales')
library(scales)

View(iris)
class(iris$Species) 
nlevels(iris$Species) # 범주 개수확인
levels(iris$Species) # 범주 확인

### 데이터 분석을 수행하기 전 데이터 스케일링 필요
# 데이터 스케일링 : 데이터의 범위가 같아지도록 값을 조정하는 것
# --> 표준화와 정규화의 방법
# 표준화(데이터의 평균을 기준으로 값을 조정) 
# -> scale(데이터명, center=TRUE, scale=TRUE)
# center 옵션 : 데이터에서 데이터의 평균을 뺌
# scale 옵션 : center가 False일 경우에 나누는 과정 생략,
# center = T, scale = T : 데이터에서 평균을 뺀후 표준편차로 나눔
# 정규화(데이터범위를 0~1사이로 조정)

# scale()함수를 이용하여 데이터 표준화
iris.scaled <- cbind(scale(iris[-5]), iris[5]) 
# 5번째 열이 범주형이라 제외하고 나머지 변수들만 scale 함수로 지정
iris.scaled

### 학습용 데이터와 테스터용 데이터로 분리 7:3
# iris 150개의 데이터를 갖기있기 때문에 150*(7/10)=105, 150*(3/10)=45개로 나뉨

index <- "" # 초기화
index <- c(sample(1:50, 35), sample(51:100, 35), sample(101:150, 35)) # 난수생성
index # index <- c(sample(1:150, 105))
# 1 ~ 50까지의 수에서 35개 추출 sample(1:50, 35)

train <- iris.scaled[index,]
train
str(train)
test <- iris.scaled[-index,]
test # train에서 추출된 난수에서 제외한 난수(train에서 나온 난수는 제외)
str(test)
# View(iris.scaled) # 를 해보면 난수 생성된 곳에 해당 iris.scaled 데이터가 붙여짐 

model.nnet <- nnet(Species ~ ., data=train, size = 2, rang = 0.1, decay = 5e-04)
# size : hidden node 개수 
# decay : overfitting을 피하기 위해 사용하는 weight decay parameter
# (원래 default = 0인데 위 옵션이 가장 정확)
# rang : 초기 랜덤 가중치(W1 ~ Wn) -> 기본값 = 0.5
# 
# 이 경우 hidden layer의 노드 수를 2개로 지정하여
# 4(입력) - 2(은닉) - 3(출력)의 신경망이 구성
# 입력층 : 변수의 개수(꽃잎의 길이와 너비, 꽃받침의 길이와 너비)
# 은닉층 : 사용자 지정
# 출력층 : 붓꽃의 3가지 종
summary(model.nnet) # 파라메터와 가중치 정보보기

install.packages('devtools')
library(devtools)
source('https://gist.githubusercontent.com/fawda123/7471137/raw/466c1474d0a505ff044412703516c34f1a4684a5/nnet_plot_update.r')
plot.nnet(model.nnet) 

# predict 함수를 이용하여 예측 잘되었는지 확인 -> test데이터로
# predict(모델명, dataframe명, type = 'class') 
# type은 예측결과의 유형
# class는 분류(type의 기본값이 class라 생략가능)
# raw는 0 ~ 1사이 확률값
pre <- predict(model.nnet, test, type = 'class') # 테스트의 예측값
actual <- test$Species # 테스트의 실제값
table(actual, pre) # 정오행렬표(confusion martix) 생성

#######실습
wine <- read.csv('wine.csv')
View(wine)
str(wine) # Type : char로 되어있기 때문에 범주형으로 만들기
wine$Type <- as.factor(wine$Type) # 범주형으로 만들기

# wine은 총 178개의 데이터
# 7 : 3 = 124.6 : 53.4 (125, 53)
wine.sca <- cbind(scale(wine[-1]), wine[1])
wine.sca

i <- ""
i <- c(sample(1:178, 125))
train <- wine.sca[i,]
test <- wine.sca[-i,]
str(train)
str(test)

mo.nnet <- nnet(Type ~ ., train, size=3, decay = 5e-04, maxit = 1000)
# maxit = 1000 : 1000번 반복하며 가장 좋은 모델 뽑아라
mo.nnet
predic <- predict(mo.nnet, test, type = 'class')
predic
act <- test$Type
act
table(act, predic)
