## 간단한 명령어
# rm(korea) : 변수 한개만 메모리에서 삭제
# rm(list=ls()) : 변수 전체를 메모리에서 삭제

# 변수명 생성시
# 대, 소문자 구별!

korea <- 10
eng <- 10
math <- 30

print(korea)
print(eng)
print(math)
print(korea, eng, math) # 10

cat(korea)
cat(eng)
cat(math)
cat(korea, eng, math) # 10 10 30

paste(korea, eng, math) # "10 10 30"
paste0(korea, eng, math) # "101030"

korea <- '국어'
eng <- '영어'
math <- '수학'

print(korea)
print(eng)
print(math)
print(korea, eng, math) # Error

cat(korea)
cat(eng)
cat(math)
cat(korea, eng, math)

paste(korea, eng, math)
paste0(korea, eng, math)

# cat은 문자형, 숫자형 상관없이 원하는 출력값을 나열해서 출력가능
# paste0 : 띄어쓰기 x, paste : 띄어쓰기 o

korea <- 10
eng <- 10
math <- 30

print("국어 = " , korea) # "국어 = "

cat("국어 = " , korea) # 국어 = 10

####cat

cat("1","test")  # sep의 default가 " " 임을 알 수 있습니다.
cat("1","test",sep="")
cat("1","test",sep=".")
cat("1","test","test2",sep=".")
cat("1","test","test2",sep=",")
cat("1","test","test2",sep="|")

# 실습
k <- 100
e <- 90
m <- 80

cat('철수의 국어점수는', k, '점이고, 영어점수는', e,'점이고, 수학점수는', m,'점 입니다.')
cat('철수의 3과목 합계는', k+e+m, '점 입니다.')
cat('철수의 3과목 평균은',(k+e+m)/3, '점 입니다.' )

# \n : 줄바꿈(엔터)
cat("1","\n","test","\n","test2")
cat("1","\n","test","\n","test2", sep="")














