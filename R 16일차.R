### 연관분석측정

install.packages("arules")
library(arules)
buylist <- list(c("우유","버터","시리얼"),
                c("우유","시리얼"),
                c("우유","빵"),
                c("버터","맥주","오징어"))

# 트랜잭션 데이터 형변환(리스트 -> 트랜잭션데이터)
buylist <- as(buylist, 'transactions')
buylist
# 트랜잭션 데이터 확인
inspect(buylist)
# 연관성 찾기
a <- apriori(buylist)
inspect(a)
# 신뢰도 0.5이상
a1 <- apriori(buylist, parameter = list(conf = 0.5))
inspect(a1)
# 지지도가 0.5이상 보기
inspect(subset(a1, support >= 0.5))

# 
inspect(subset(a1, confidence >=1 | lift == 1))
inspect(subset(a1, lhs %in% c('시리얼', '버터')))
inspect(subset(a1, rhs %in% c('버터', '오징어')))

# 연관성 그래프그리기
install.packages('arulesViz')
library(arulesViz)
plot(a1, method = 'graph')

#######연관분석 실습

tran <- read.transactions('tran.txt', format = 'basket', sep =",")
tran
inspect(tran)

pra_a <- apriori(tran, parameter = list(supp = 0.1, conf = 0.1))
pra_a
inspect(pra_a)

########딥러닝 실습
# 딥러닝 5단계 : 데이터분리 -> 데이터 가공 -> 모델구성 -> 학습fitting -> 검증
install.packages('torch')
library(torch)
library(ggplot2)
rm(list=ls())
# 1. 데이터 분리
data1 <- scale(iris[,-5, drop = F])
data1 <- cbind(data1, iris[,5, drop = F])
data1

set.seed(1) # 항상 같은 값의 난수를 발생
idx <- sample(1:150, 150*0.7) # 훈련데이터생성
train <- data1[idx,] # 7
test <- data1[-idx,] # 3
train
test

# 2. 데이터가공 
# train 데이터를 x와 y로 분리
# x는 matrix, y는 숫자형(long | Float 타입)

device <- 'cpu'
# x는 tensor타입에 float형
ts.x.train <- train[1:4] %>% as.matrix() %>% torch_tensor(device = device)
head(ts.x.train)
str(ts.x.train)  # x : Float형 
# y는 tensor타입에 long형
ts.y.train <- train[,5] %>% as.integer() %>% torch_tensor()
ts.y.train
str(ts.y.train)  # y : long형

# 3. 모델생성(은닉층구성)
# 입력층(4)과 출력층(3)은 data에 의해 자동으로 지정
# 4 -> 6 -> 10 -> 3
set.seed(1)
model <- nn_sequential(nn_linear(4,6), nn_relu(), nn_linear(6,10), nn_relu(), nn_linear(10,3))
model$to(device = device)
loss.fun <- nn_cross_entropy_loss()
optimizer <- optim_sgd(model$parameters, lr=0.01)
num_epoch <- 1500 # 작업의 반복횟수
losses <- torch_tensor(matrix(0, ncol = 1, nrow = num_epoch))
losses


# 4. 학습(fitting)
for(i in 1:num_epoch){
  optimizer$zero_grad()
  out= model(ts.x.train)
  loss= loss.fun(out,ts.y.train)
  loss$backward()
  optimizer$step()
  losses[i,1]= loss
}
losses
losses[1]
losses[1500]

install.packages('recipes')
library(recipes)
tibble(i= 1:num_epoch, loss=losses$to(device="cpu") %>% as.array()) %>% 
  ggplot(aes(i,loss))+
  geom_point(color="blue", size=0.1)

pred <- model(as.matrix(test[1:4]))
test.pred <- torch_max(pred, dim = 2)
pred <- test.pred[[2]] %>% as.numeric()

label <- as.numeric(test$Species)
table(pred, label)
