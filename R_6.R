# 복습
# 반복문
for(반복변수 in 벡터){
  반복실행문
}

while(조건){ # 조건이 참인동안 반복
  반복실행문
  조건이 거짓이 되도록하는 증가문
}

repeat{
  반복실행문
  if(조건) break # 반복을 벗어남
}

next : 반복을 처음으로 되돌림
break : 반복을 벗어남


## 문자열 자르기 : substr(문자열 or 벡터, 시작위치, 종료위치)
substr('abcdefghij', 3, 100) #문자열을 초과하는 위치를 지정해도 가능(끝까지 출력)
substr('abcdefghij', 0, 5) 
time <- c('20150725104011', "20150725104122", "20150725104233", "20150725104344")
time
substr(time, 5, 8) # 다른 프로그램과 달리 for문 사용하지 않고 4개의 데이터를 순회

## 문자열 분리(나누기) : strsplit(문자열 or 벡터, split = "구분자")
#                        리스트 형식으로 출력
a <- strsplit('2025-02-09', split="-")
a
class(a)

b <- unlist(a)
class(b) # 문자열로 출력된걸 확인할 수 있음
b 

c <- as.numeric(b) # 연산가능하도록 바꿔줌
c

date <- c("2025-02-07", "2025-02-08")
date
a <- strsplit(date, split="-")
unlist(a)

## 문자열 대체(replace)
# sub(old, new, 문자열) : 처음나오는 old --> new문자로 한번만 바꿈
# gsub(old, new, 문자열) : 모든 old 문자 --> new문자로 모두 바꿈
a1 <- "abcdabcdabcd"
sub("a", "z", a1)
gsub("a", "z", a1)

sub("2","A",date)
gsub('2', 'A', date)

## 날짜 내장함수
Sys.Date() # 날짜
Sys.time() # 날짜 + 시간
date()     # 날짜 + 시간을 영어로

time <- Sys.time()
yyyy <- substr(time, 1, 4)
mm <- substr(time, 6, 7)
dd <- substr(time, 9, 10)
hh <- substr(time, 12, 13)
mi <- substr(time, 15, 16)
ss <- substr(time, 18, 19)

## 대/소문자 바꾸기
tolower("DATE")
toupper("date")

## 함수 : ()가 있으면 대부분 함수로 봄
# 사용자 정의 함수 

# [] : []안에 첨자
cat('a') # a = 매개변수, 인자, 인수, 아큐먼트(argument)
cat(1, 2, 'a', 'b') # 가변형(여러 매개변수)

# 매개변수가 없는 사용자 정의 함수
func1 <- function(){
  print('사용자정의함수입니다.')
}
func1 # 함수 내용(함수 설정)를 실행
func1() # 지정한 함수 실행

# 매개변수가 1개인 사용자 정의함수
func2 <- function(arg1){
  cat('입력된 매개변수 = ', arg1)
}
func2('R') # func2() --> arg1누락되어 있어 오류발생
func2(1, 2) # 매개변수가 1개 초과인 경우 오류
func2(date) # 매개변수가 벡터인 경우 실행가능

# 매개변수가 2개인 사용자 정의함수
func3 <- function(w, h){
  re <- (w * h) / 2
  cat('삼각형의 넓이 = ', re)
}
func3(4,5)
w1 <- 1:10
h1 <- 1:10
func3(w1, h1) # 매개변수가 벡터인 경우(2개의 매개변수 중 한 변수만 벡터라도 실행)

# 매개변수에 defalut값 지정
func4 <- function(w, h=10){
  re <- (w * h)/2
  cat('삼각형의 넓이', re)
}
func4(w1) # h값이 입력X --> default값으로 계산
func4(w1, 100) # h값이 입력되면 입력된대로 바뀜 

# 가변형 매개변수()
func5 <- function(...){
  arg <- c(...) # 벡터로 출력
# arg <- list(...) # 리스트로 출력  
  cat(arg)
}
func5(1,2,3,4)
func5('a', 'b', 'c', 'd')

## 지역변수(함수내에서 정의되고 사라지는 변수)와 
#  전역변수(함수와 상관없이 프로그램 전체에서 사용)
rm(list=ls()) # 메모리 삭제
func3 <- function(w, h){
  re <- (w * h) / 2
  cat('삼각형의 넓이 = ', re)
}
# re, w, h : 지역변수 --> 함수 밖에서 찾을 수 X

re <- 100 # 전역변수 --> 지역변수 영역내에서 전역변수를 쓰고 싶을 때 '<<-'
func3 <- function(w, h){
  re <- (w * h) / 2 
  cat('삼각형의 넓이 = ', re)
}
func3(1,2)
re # 출력결과 : 100(영향X)

# 전역변수 --> 지역변수 영역내에서 전역변수를 쓰고 싶을 때 '<<-'
re <- 100 
func3 <- function(w, h){
  re <<- (w * h) / 2 
  cat('삼각형의 넓이 = ', re)
}
func3(1,2)
re # 출력결과 : 1

## 연습문제
dan <- 2
if ((dan >= 2) && (dan <= 9)){
  for (i in 1:9){
    cat(dan, "*", i, "=", dan*i, '\n')
  }
}else{
  print('구구단은 2~9단까지만 가능합니다!!!')
}

# 매개변수 1개만 사용가능
f <- function(j){
  if ((j >= 2) && (j <= 9)){
    for (i in 1:9){
      cat(j, "*", i, "=", j*i, '\n')
    }
  }else{
    cat('요청하신 ', j, '단은 출력할 수 없습니다. 2~9단까지만 가능합니다!!!')
  }
}
f(10)

# 매개변수 여러개 사용 *****다시생각해보기
f2 <- function(...){
  for(i in c(...)){
    if ((i >= 2) && (i <= 9)){
      for (j in 1:9){
        cat(i, "*", j, "=", i*j, '\n')
      }
    }else{
      cat('요청하신 ', i, '단은 출력할 수 없습니다. 2~9단까지만 가능합니다!!!', '\n')
    }
  }
}
f2(1,100,5,6,7)


## 패키지 설치
install.packages('reshape2') 
library(reshape2) # 패키지 설치경로와 설치된 패키지 목록 표시 --> library작업을 해야 
                  # 패키지 내 함수 사용가능
acast # 사용가능
detach(package : reshape2) # 라이브러리 해제
acast # 에러 
remove.packages("reshape2") # 패키지 삭제(delete)

install.packages("stringr")
library(stringr)
str_to_lower('HONG GIL DONG')
str_to_upper('hong gil dong')
str_to_title('hong gil dong')

install.packages('readxl')
library(readxl)

## 엑셀파일 불러오기(문서폴더에 넣은 뒤 불러들이기)
# read_excel() : 기본으로 첫번째 행을 변수로 인식
# File --> Import dataset --> From excel : 불러들이기

sample1 <- read_excel('sample1.xls', col_names=F) # col_names=F : 첫번째 행을 데이터로 인식
read_excel('excel_exam.xlsx', sheet=3, col_names=F)

## 이상치
score = c(5,7,10,15,17,21,21,22,22,23,23,23,23,24,24,24,24,24,25,32)
summary(score) # 최소값, 분위수, 중앙값, 평균, 최대값
# IQR(사분위수 범위) : Q3(제 3사분위수) - Q1(제 1사분위수)
# 하한 이상치 : Q1 - 1.5 * IQR 보다 작은 값// 상한 이상치 : Q3 + 1.5 * IQR 보다 큰 값
z <- boxplot(score)
z # 관련 속성 모두 출력
z$out # 이상치 출력

x <- c(3,5,2,6,4,3,5,9,-1,4)
x
summary(x)
iq <- 5-3
lo <- 3-1.5*iq
up <- 5+1.5*iq
y <- boxplot(x)
y$out

## 결측치
# NA(=NULL) -> 데이터에 값이 없는 것












