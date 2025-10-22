# 조건문 : if, ifelse, switch, which
# if 문 
# 단순 if
if(조건){ # 조건은 최종적으로 T/F 가진다
  실행문 # 조건이 참인 경우에 실행
}

# if-else
if(조건){
  실행문1 # 조건이 참인 경우에 실행
}else{
  실행문2 # 조건이 거짓인 경우에 실행
}

# 중첩 if
if(조건1){
  실행문1 # 조건1이 참인경우에 실행
}else if(조건2){
  실행문2 # 조건1이 거짓이고 조건2가 참인 경우
}else if(조건3){
  실행문3 # 조건1이 거짓, 조건2도 거짓, 조건 3이 참인 경우
}else{
  실행문4 # 모든 조건이 거짓인 경우
}

# ifelse
ifelse(조건, 참인 경우에 실행, 거짓인 경우에 실행)

# which문
which(조건) # 조건이 참인 경우의 인덱스를 반환

# switch문
switch(입력값, 조건1 = 명령문1, 조건2 = 명령문2, ... , other)

# for문
no <- c(1:4)
name <- c("홍길동","이순신","강감찬","유관순")
score <- c(80,60,50,90)
exam <- data.frame(no, name, score)
exam
 for(i in exam$name){
   print(i)
 }

sum <- 0
for(i in 1:10){
  sum = sum + i
}
print(sum)

total <- 0
for(i in exam$score){
  total = total + i
}
print(total)
print(total/length(exam$score))

# while문
while(조건){
  반복할 식
  조건을 거짓으로 만드는 구문 
}

i <- 1
while(i <= 5){
  print(i)
  i <- i + 1 # 증가구문이 없으면 i = 1로 무한루프
}
i # 6

dan <- 5
j <- 1
while(j <= 9){
  cat(dan, '*', j, '=', dan*j, '\n')
  j = j + 1
}

# for문보다 while문에서 손이 좀 더 많이간다(변수를 꺼내주는 증가구문이 필요)

sum <- 0
i <- 0
while(i <= 10){
  sum = sum + i
  i = i + 1
}
print(sum)

exam

j <- 1
tot <- 0
while(j <= length(exam$score)){
  tot <- exam$score[j] + tot
  j <- j + 1
}
tot
tot/length(exam$score)


#repeat문
repeat{
  반복할 식
  break
}

i <- 1
repeat{
  print(i)
  i <- i + 1
  if(i >= 5){ # i가 5이상일 경우 반복문 종료
    break 
  }
} # 4까지 출력
# break문을 사용하지 않으면 무한 반복

i <- 5
j <- 1
repeat{
  cat(i, '*', j, '=', i*j, '\n')
  j <- j + 1
  if(j > 9){
    break
  }
} 
i <- 0
sum <- 0
repeat{
  sum <- sum + i
  i <- i+1
  if(i > 10){
    break
  }
}
sum

# next 
for(i in 1:5){
  if(i == 2) next 
  print(i)
}

# 중첩루프문
dan <- 1
j <- 1
for(dan in 1:9){
  for(j in 1:9){
    cat(dan, '*', j, '=', dan*j, '\n')
  }
}

i <- 1
j <- 1
while(i <= 9){
  while(j <= 9){
    cat(i, '*', j, '=', i*j, '\n')
    j <- j + 1
  }
  i <- i + 1
  # j == 10
  j <- 1
}


for(dan in 1:9){
  for(i in 1:9){
    cat(dan, '*', i, '=', dan * i, '\n')
    if(i > 9) break
  }
}

for(i in 1:9){
  for(j in 1:9){
    cat(i, '*', j, '=', i * j, '\n')
    break # 안쪽 for문 멈춤 -> j == 1
  }
}

# 내장함수
seq(1, 10, by = 0.2)
runif(10, min = 0, max = 100) # 0 ~ 100에서 10개의 난수데이터 생성
sample(1:100, 20) # 정수형으로 난수, 1 ~ 100에서 정수형 데이터 20개 생성
View(exam)
nrow(exam) # 데이터프레임의 행의 개수
length(exam$name) # 벡터의 개수
vec <- 1:100
range(vec) # 벡터의 구간

head(iris, 5) # 위에서부터 데이터 미리보기
tail(iris, 5)

# 수
sum(exam$score)
mean(exam$score)
median(exam$score) # 중위값
abs(-5) # 절대값
sqrt(16) # 제곱근

vec <- c(1:10, 1, 2)
table(vec) # 막대그래프 그릴때(각 데이터값의 빈도수)
max(vec)
min(vec)
sd(vec) # 표준편차
var(vec) # 분산(편차(변량-평균)의 제곱의 평균)

vec <- c(1:10, 1, 2, NA) # NA는 다른 언어에서 NULL
max(vec) # NA
min(vec) # NA

a <- read.csv('C:\\Users\\com\\OneDrive\\Documents\\sample1.csv',header = T)
a$id

# 데이터 가져오기 http://서버의 위치/파일의 위치
df < - read.csv('http://goo.gl/QPDdm1')
View(df)

# csv파일에 저장
exam
write.csv(exam, 'aaaaa.csv')

# 행이름 바꾸기
rownames(exam) = c('a', 'b', 'c', 'd')

rownames(exam) = exam$name
exam

# 기본경로 확인 : tools -> global options... 에서도 바꿀수 있음
getwd()

# 기본경로지정 변경 : setwd('경로') : 권장 X

# 데이터프레임에서 특정 데이터 추출
subset(데이터프레임명, select = c(변수명1, 변수명2, ...))
subset(exam, select = -c(no, score))

summary(vec)
vec

# 올림, 내림, 반올림
ceiling(3.8) # 올림 : x보다 큰 수 중 가장 작은 정수
floor(3.8) # 내림 : x보다 작은 수 중 가장 큰 정수
ceiling(-3.8)
floor(-3.8)

round(x, 자리수)
round(123.4567, 3)
round(123456.045, -2) # 정수 2번째 자리에서 반올림

# 변환함수
is.na()
as.numeric()
a <- 1
class(a)

a <- '1' # 문자형
b <- as.numeric(a) # 숫자데이터라서 계산 가능
c <- as.character(b) # 문자로 변환
