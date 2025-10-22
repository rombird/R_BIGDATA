### 1. 통계학
## 모집단과 표본
# 변수 
# 질적변수 : 명목변수(범주(levels)간의 순위 존재X) -> 분류분석 / 순위변수(범주간의 순위 존재)
# 양적변수(-> 회귀분석) : 이산변수(정수) , 연속변수(실수) 
# y = ax + b (a : 가중치, b : 절편)
# 독립변수(x) : 다른 변수에 영향을 미치는 변수(설명변수)
# 종속변수(y) : 다른 변수의 영향을 받는 변수(반응변수)

## 모수와 통계량
# 평균
# 분산 : 변량들이 퍼져있는 정도
# 표준편차 : 데이터의 분포의 퍼져있는 정도
# 편차 : 평균에서 떨어져 있는 정도, 편차의 합은 0
# 자유도(n-1) : 통계적추정을 할 때 표본자료 중 모집단에 대한 정보를 주는 독립적인 자료의 수

## 통계분석의 종류
# 분산분석
# 군집분석 -> 비지도
# 회귀분석 -> 지도
# 시계열예측 
# 연관분석 -> 비지도
# 다변량분석 -> 비지도
# 분류분석 -> 지도

## 귀무가설과 대립가설
# 귀무가설 : 채택하고싶은 내용과 반대되는 가설(H0 : 남성과 여성의 보수는 같다)
# 대립가설 : 입증하고 싶은 가설(H1 : 남성은 여성보다 보수가 더 많다)

## 신뢰구간 95%, 유의수준 5%
  
### 2. 단순선형회귀분석 
# y = ax_1 + bx_2 + cx_3 + ... +nx_n + Z 
# 독립변수가 1개 : 단순회귀
# 독립변수가 2개 이상 : 다중회귀

## 회귀분석 기본가정
# 선형성
# 독립성
# 등분산성
# 정규성


iris
str(iris)
iris$Species # 범주 levles : setosa, versicolor, virginica
factor() # 범주를 만드는 함수


var1 <- c("A형","B형","O형","AB형","A형","B형")
var2 <- factor(var1) # == as.factor(var1)
str(var2)

nlevels(var2)
levels(var2)
is.factor(var2)
table(var2) 

v1 <- c(175,177,179,181,183)
mean(v1)
sd(v1)
var(v1)  # 표본분산
# 표본분산에서 n-1을 사용 -> 불편추정량 때문

# 1. 단순선형회귀분석
# 오차 = 추정된 예측값 - 실제값들간의 차이
# 회귀분석은 오차를 최소화하는 회귀선을 추정해 a, b값을 찾게 됨 : 최소제곱법
# lm(종속변수 ~ 독립변수, data = 데이터셋)
summary(cars)
str(cars)
head(cars)

# H0 : 기울기가 0인 직선이다
# H1 : 기울기가 0이상인 선형관계이다
model <- lm(dist ~ speed, cars)

# 산점도를 통해 선형관계 확인(속도(x)에 따른 제동거리(y)를 확인)
plot(dist ~ speed, data = cars) 
abline(model)

summary(model)
## 결과확인
# dist = -17.5791 + 3.9324* speed
# p-값 > 유의수준 -> H0채택
# p-값 < 유의수준 -> H0기각 -> H1 채택
# 1.49e-12 < 0.05 -> H0기각, H1 채택
# 기울기가 0이상인 선형관계이다
# 속도는 제동거리에 영향을 미친다고 할 수 있다.

# Multiple R-squared(결정계수):  0.6511
# Adjusted R-squared(수정결정계수):  0.6438 --> 속도가 제동거리에 대하여 64.3%정도 설명할 수 있다.
# F-statistic: 89.57 on 1 and 48 DF 
# (F통계량 : 전체모델이 유의미한지를 나타내는 통계량으로 값이 크면 통계적으로 유의미 하다고 볼 수 있음

# coef() : 회귀계수 출력, 함수 안에 들어갈 객체는 lm()함수로 얻은 객체의 형태
coef(model)[1] # b값 
coef(model)[2] # a값

# 이변량 상관분석 : 변수들간의 관련(독립변수와 종속변수간의 선형적인 관계를 나타내는 척도)
x <- cars$speed
y <- cars$dist
cor.test(x, y)
# 결과
# cor 0.8068949 : 강한 양적 선형관계
# 피어슨 상관계수(r) -1 < r < 1 (x와 y가 완전히 동일 하면 +1, 전혀 다르면 0, 반대방향 -1)
# r^2 == 결정계수

pred <- predict(model, cars)
pred  # 예상 제동거리
cars[2] # dist
df <- data.frame(pred, cars[2], pred - cars[2]) # 실제 제동거리와 예상 제동거리의 차이
colnames(df) <- c('예상', "실제", "오차")
df
sum(df$오차) # 편차의 합

plot(model, which = c(1:6))
plot(model, which = 1) # 잔차 vs. 적합도 plot
plot(model, which = 2) # normal Q-Q (정규성 만족시 -> 45도 직선 형태)
plot(model, which = 3) # 이상점 탐지가능한 그래프
plot(model, which = 4) # 회귀 직선의 모양에 영향을 끼치는 점들을 찾는 그래프
plot(model, which = 5) # 설명변수(x)가 얼마나 극단에 치우쳐있는지
plot(model, which = 6) # 회귀의 결과와 정확성에 큰 영향을 미칠 수 있는 데이터 값을 감지 

###########실습
women # 키에 따른 몸무게
colnames(women) <- c('몸무게', '키')
x <- women$키
y <- women$몸무게
model <- lm(y ~ x, women)
model
summary(model)
# 결과
# H0 : 기울기는 0이다. H1 : 기울기는 0이 아니다
# y = 25.723456 + 0.287249*x
# 유의수준 1.09e-14 < 0.05 -> H0 기각(H1 채택) --> 키는 몸무게에 영향을 미친다고 할 수 있다.

cor.test(x, y)
plot(x, y)
abline(model, col = 'blue')

### 다중선형 회귀분석
install.packages('car')
library(car)
View(Prestige) # education, income, women, prestige를 가지고 다중선형 회귀분석
str(Prestige)
newdata <- Prestige[c(1:4)]
newdata
plot(newdata, pch = 6, col = 'red', main = 'Matrix Scatterplot')

# 3가지 변수(education, women, prestige에 따른 income 변화)
mod <- lm(income ~ education + women + prestige, newdata)
# == lm(income ~ ., newdata) : 종속변수를 제외한 나머지변수를 독립변수에 넣겠다(.)
mod
summary(mod)
# 결과
# income = -253.8 + 177.2*education - 50.9*women + 141.4*prestige
# 2.2e-16 < 0.05 : H0기각 --> 회귀식이 유의미하다고 볼 수 있다

########## 실습
library(MASS)
head(Boston) # crim, nox, rm, dis, ptratio, black, lstat, medv 변수 사용
# 7개의 변수에 따른 보스턴 집값예측 
# medv : 본인 소유의 주택가격
dataset <- Boston[-c(2,3,4,7,9,10)]
dataset
mod <- lm(medv ~ ., dataset)
mod
summary(mod)
# 결과
# 2.2e-16 < 0.05 : H0기각 --> 회귀식이 유의미하다고 볼 수 있다