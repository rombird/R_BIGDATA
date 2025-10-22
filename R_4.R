# 조건문
#if문 : if(조건 - 비교연산자, 논리연산자) { } -> FALSE면 아무 일도 일어나지 X
grade <- 70
if (grade >= 80){
  print('합격')
  print('축하합니다.')
}

if(grade >= 70){
  print('합격')
} else { 
  print('불합격')}

#else if 여러개 쌓일 수 있음 -> 중첩if문 : if ~ else if ~ else(조건X : 앞 조건들 FALSE일때)
g <- 'C'
if(g =='A'){
  print('합격')
} else if (g == 'B'){
  print('보류')
} else {
  print('불합격')
}

# if문에서 and조건
# if문에서는 가급적 && 사용(연산의 효율성차이가 있음)
korea <- 60; math <- 60;
if(korea >= 60 && math >= 60){
  print('합격')
} else{
  print('불합격')
}

# if문에서 or조건
k <- 60; m <- 89;
if(k >= 60 || m >= 60){
  print('합격')
} else{
  print('불합격')
}

score <- 99
if(score < 50){
  print('F')
} else if (score >= 50 && score < 60){
  print('E')
} else if (score >= 60 && score < 70){
  print('D')
} else if (score >= 70 && score < 80){
  print('C')
} else if (score >= 80 && score < 90){
  print('B')
} else if (score >= 90){
  print('A')
}

month <- 112
if(month == 2){
  print('월의 날 수는 28 또는 29')
} else if(month == 1 || month ==3 || month ==5 || month == 7 || month ==8 || month ==10 || month == 12){
  print('월의 날 수는 31')
} else if(month == 4 || month == 6 || month == 9 || month == 11){
  print('월의 날 수는 30')
} else {
  print('잘못 입력하셨습니다.')
}

## 중첩if 2
year <- 2020 # 2020년은 윤달
month <- 2

# month == 2 && year %% 4 == 0과 if(){if()} 같음
if (month == 2 && year %% 4 == 0){
  paste(year, '년', month, "월의 날 수는 29일입니다.")
} else{
  paste(year, '년', month, '월의 날 수는 28일입니다.')
}

if(month == 2){
  if(year %% 4 == 0){
    paste(year, '년', month, "월의 날 수는 29일입니다.")
  } else{
    paste(year, '년', month, '월의 날 수는 28일입니다.')
  }
}

# != 연산자
a = 10
b <- 20
if(a != b){
  print('참')
} else{
  print('거짓')
}

# NA : 비어있는 값, 결측값 -> 조건연산 실행 XX (NULL도 마찬가지)
a <- NA
if(a){
  print('TRUE')
} else{
  print('FALSE')
} # 에러발생

# a값이 NA냐? 물어볼 수 있게 if문 사용
if(is.na(a)){
  print('TRUE')
} else{
  print('FALSE')
}

# if문에서 문자열의 비교시 사전식순서
# 순서 : a<A<b<B<c<C<d<D<...<z<Z

# 벡터 내 if -> %in% 연산자 사용
vec1 <- c(10,20,30)
if(vec1[vec1 == 10]){
  print('인사부')
} else {
  print('총무부')
}

i <- 20
vec1 <- c(10,20,30)
if(i %in% vec1){
  print(1)
} else{
  print(0)
}
# if(비교값 %in% 벡터)
# i %in% vec1 != vec1 %in% i


month <- 2
m30 <- c(4,6,9,11)
m31 <- c(1,3,5,7,8,10,12)

if(month %in% m30){
  cat(month, "월의 날 수는 30")
} else if (month %in% m31){
  cat(month, "월의 날 수는 31")
} else {
  cat(month, "월의 날 수는 28 또는 29")
}

# ifelse문 : ifelse(조건, True일때 처리, False일 때처리 )
vec1 <- c(10,20,30)
ifelse (vec1 == 10, '인사부',
        ifelse(vec1==20, '재무부', '총무부'))

ifelse (vec1 == 10, 'T', ifelse(vec1 == 20, 'TT', 'FF'))


# 연습문제
#options("scipen"=100) : 지수 -> 숫자형으로 표기

del <- 100
if(del <= 10){
  cat('주문 도시락', del,'개의 금액 :', del*2500,'원')
} else if(del > 10 && del < 100){
  cat('주문 도시락', del,'개의 금액 :', del*2400,'원')
} else if(del >= 100){
  cat('주문 도시락', del,'개의 금액 :', del*2200,'원')
}

ifelse(del <= 10, paste0('주문 도시락', del,'개의 금액 :', del*2500,'원'),
       ifelse(del > 10 && del < 100, paste0('주문 도시락', del,'개의 금액 :', del*2400,'원'),
              paste0('주문 도시락', del,'개의 금액 :', del*2200,'원')))

# paste0 : 공백없이 이어주는 함수
# paste(,,, sep='') == paste0(,,)

paste('a', 'p', 'p', 'l', 'e', sep=' ')
paste0('a', 'p', 'p', 'l', 'e')


# switch문 -> else if문의 연장선 (거의 사용X)
ename <- 'hong'
switch(ename, kang = a <- 300, hong = a <- 200, park = a <- 200, a <- 400)
a
switch(ename, 'kang' = a <- 300,'hong' = a <- 200, 'park' = a <- 200, a <- 400)
# 문자값에 '' 없어도 ok

#which문 -> 특정값의 위치 찾을 수 있음, 인덱스를 찾을 수 있는 함수
name <- c('kim', 'lee',' choi', 'park')
which(name == 'lee') #2번 위치 찾음
name[which(name == 'lee')]
name[which(name == 'lee'|name == 'park')]

num <- c(10, 20, 30, 40)
num[which(num >= 20)]

#dataframe 이용
df <- data.frame(name, num)
df$name[which(df$num >=20)]

#kim의 점수가 궁금?
df$num[which(df$name == 'kim')]

#연습문제
no <- c('A101', 'A102', 'A103', 'A104')
name <- c('홍길동', '이순신', '강감찬', '유관순')
score <- c(80, 60, 50, 90)
df <- data.frame(no, name, score)
df

a <- which(df$no == 'A104')
cat(df$name[a], '의 학번은', df$no[a], '이고 , 성적은', df$score[a], '입니다.')

i <- which(df$name == '유관순')
paste0(df$name[i], '의 학번은 ', df$no[i], '이고 , 성적은 ', df$score[i], '입니다.')


# ********* if , which, ifelse문 ******* 꼭 알아두기

# |, &, ||, && 
# 벡터간의 연산에서는 |, & 사용 -> 모든 조건을 끝까지 검사
# v1[v1%%2 == 1 | v1 > 80]

# ||, && -> 결과가 결정될때까지만 진행
# If 문에 사용 if (a > 0 && b > 0 )

# A && B -> 
# T    T -> T
# F      -> F (B를 검사할 필요X)

# 반복문 : for(형식정해짐, 몇번반복할지 정해졌을때), while(조건이 참일때만), repeat(무조건 돌림) 
# 제어문(반복문을 제어) : next, break(필수) 

# for문 : for(반복변수 in 벡터)
v1 <- c('a', 'b', 'c')
k <- ''
for(i in v1){
  print(i)
}

dan <- 5
# 5 * 1 = 5 로 출력

for(j in c(1:9)){
  cat(dan, '*', j, '=', dan*j , '\n')
}
# \n 줄바꿈(엔터)

sum <- 0
for(i in 1:100){
  sum <- sum + i
}
cat('1부터 100까지의 합은', sum, '입니다.')

# sum == sum + i : 누적합 개념 외우기





