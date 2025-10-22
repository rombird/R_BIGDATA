# list, 리스트
list1 <- list(1, c(1,2,3), 'R', matrix(c(3,4,5,6,7,8), nrow=2), TRUE)
list1

str(list1)
class(list1)

#list 인덱싱
list1[3] 
list1[2]

list1[[2]][2]
list1[[4]][2,1]
list1[[4]][1,2] <- 99 # 리스트 원소조작
list1[4]
list1[[2]][1] <- 88
list1[2]

list2 <- list(1,2,3)
list2
list3 <- list('a', 'b', 'c')
list3
merge <- c(list2, list3) # 리스트 합치기
merge


list3 <- list(4,5,6)
list3
list2 + list3 # list 상태에서 연산X
x <- unlist(list2) # list를 vector로 변환  -> 연산가능
y <- unlist(list3)
x
y
class(x) # 문자열 벡터로 전환
str(x)
x+y # 연산가능

# list에 이름붙이기
names(list2) <- c('room1', 'room2', 'room3')
list2
list2$room3
list2[[3]]

#데이터 프레임 (개수 불일치 -> 오류)
id <- c(1,2,3,4,5)
sex <- c('M','F','F','M','F')
area <- c('한국','미국','중국','영국','일본')
df <- data.frame(id, sex, area)
df
View(df)
class(df)
str(df) # 변수 속성 
is.data.frame(df) # data frame인지 확인가능
# is.~ : ~인지 확인가능 / as.~ : 캐스트 연산

df$id
df$sex
df$area

# 데이터프레임 변수추가
# 데이터프레임명$변수명 <- 값
# transform(데이터프레임명, 변수명=값) 여러변수 추가가능

df$name <- c('Kim', 'Lee', 'Park', 'Tom', '')
df
transform(df, age=c(10,20,30,40,50)) 
df # df자체에 age 추가 X -> 변수 추가를 위해 다른 변수로 대입
df <- transform(df, age=c(10,20,30,40,50))
transform(df, age1=c(10,20,30,40,50), age2=c(10,20,30,40,50), age3=c(10,20,30,40,50))

# 데이터프레임 인덱싱 : 첨자([,]), $변수명[] 둘다 가능
df[3,3]
df[2,5] <- 99 # 값 바꾸기
df[3,]
df[,4] # = df$name
df$name[2]

#컬럼삭제
df.a <- df[-5] # age컬럼 삭제
df.a$name <- NULL # name 컬럼 삭제
df.a

# NULL : 메모리차지 X / 초기화되지 않은 값(drop한다고 생각)
# NA   : 메모리차지 O / 결측치(아직 할당하지 않은 값)
a <- c(1,2,3,NA) 
length(a) # 4
b <- c(1,2,3,NULL)
length(b) # 3

# 실습
cat(df$name[1], '의 나이는', df$age[1], '살입니다.')
cat(df[2,5], '의 나이는', df[2,4], '살입니다.')
cat("두사람의 나이차이는", df[2,4]-df[1,4], "살입니다.") # df$age[2]-df$age[1]
df$name[5] <- 'Choi'
df

# csv파일 읽어들이기 (문서에 넣어둔 자료만)
df1 <- read.csv('sample1.csv')
df1
View(df1)
class(df1)

# 연산자
10%/%3 # 몫
10%%3 # 나머지
# 공배수, 공약수, 나머지 ==> 짝수와 홀수

# 원의 면적 r=10, 20, 30인 원의 면적
pi
x <- c(10, 20, 30) # 벡터로 연산가능
x^2*pi

# 
x<- c(6, 8, 10)
y <- 2*x^2 + 5*x + 10
y

# 벡터간 연산가능 (벡터간 길이 일치 X ->  맨앞의 수를 순환)
d1 <- c(1:5)
d2 <- c(6:10) # c(5:10)

3 > 5
5 < 10
3 != 5

x <- c(1,2,3,4,5,8,9)
y <- c(8,5,4,3)
x %in% y    # 포함연산자 : 벡터x에서 일치하는 값 -> true
x[x %in% y] # x에서 true 값만 출력 

a <- seq(1,100)
a[a%%2 == 1] # a에서 나머지가 1인 값만 출력

b <- a[a > 51] # a >51인 a 값만 출력
b

x <- 3
y <- 5
z <- 7
# &(그리고) : 둘다 true 일때만 true
x > y & x < z 
# |(또는) : 둘 중에 하나만 true여도 true
x > y | x < z 

# not(!) 
!TRUE
!0 
!10 # 0을 제외한 모든값은 true

a <- c(11,12,13)
a
a[a%%2 == 1]

v1 <- c(51:90)
v1[v1 < 60]
v1[v1%%7 == 3]
v1[v1%%7 == 0] <- 7 
v1

v1[v1 > 60 & v1 < 73]
v1[v1 < 65 | v1 > 80]
v1[v1 %% 2 == 1 | v1 > 80]

# 3과 5의 공배수 
v1[v1 %% 3 == 0 & v1 %% 5 == 0]

