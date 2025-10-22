######## dplyr 패키지 ########
install.packages("dplyr")
library(dplyr)

### 패키지 내 주요함수
# select(데이터프레임명, column명,...) : 열추출
exam <- read.csv("csv_exam.csv")
exam
select(exam, id, math) # == exam[c(1,3)]
select(exam, -class, -english)

# filter(데이터프레임명, 조건) : 조건에 맞는 행 추출
filter(exam, math >= 50 & english >= 70)
# == exam[exam$math >= 50 & exam$english >= 70,]
# 데이터프레임 인덱싱 ',' (column을 지정)을 해야 실행

# chain operator : %>% !!!!!
exam %>% filter(math >= 50) %>% filter(science >= 50) %>% select(id, class)
# exam 데이터프레임을 filter 함수로 넘겨서 math >= 50 처리
# 처리된 데이터를 다시 filter함수로 넘겨서 science >= 50 처리
# 처리끝난 데이터를 select 함수로 넘겨서 id, class만 추출 


# 실습
exam %>% filter(math >= 50 & class == 3) %>% select(id, class, math)

# sorting --> 오름차순(ascending), 내림차순(descending)
# arrange(데이터프레임명, 컬럼명, 옵션) 
arrange(exam, english) # == exam %>% arrange(english)

arrange(exam, math, desc(english))
# 먼저 적은 변수기준으로 정렬

# sort()
sort(exam$english, decreasing = T)
# == exam$english %>% sort(decreasing=T)

# distinct(데이터프레임명, column명) : 중복제거
exam$math
table(exam$math) # 수학점수의 빈도수

b <- distinct(exam, math)
table(b) # 중복제거된거 확인
# == distinct(exam, math) %>% table()

# summarise(데이터프레임명, 통계함수(변수명))
summarise(exam, sum(math)) # == sum(exam$math)
summarise(exam, mean(english)) # == mean(exam$english)

# group_by() !!!!!
# class별로 데이터 보고싶을때
exam %>% group_by(class) %>% summarise(mean(math)) # 평균
exam %>% group_by(class) %>% summarise(n()) # 건수
# == table(exam$class)
exam %>% group_by(class) %>% summarise(sum(math), sum(english)) # 합계
exam %>% group_by(class) %>% summarise(sum(math), mean(math))

# 실습
exam %>% group_by(class) %>% summarise(sum(math), sum(english), sum(science))
exam %>% group_by(class) %>% summarise(mean(math),mean(english), mean(science))
a <- exam %>% group_by(class) %>% summarise(mean(math+english+science))
names(a) <- c('class','avg') # 열이름변경
a


# 세로결합 union : 기존데이터에 행을 추가 
# bind_rows(데이터프레임1, 2, ...)
group.a <- data.frame(id = c(1,2), area = c('seoul', 'jeju'))
group.b <- data.frame(id = c(3,4), area= c('daegu', 'busan'))
group.ab <- bind_rows(group.a, group.b)
# column의 개수가 다른 경우
group.b <- data.frame(id = c(3,4))
bind_rows(group.a, group.b) # group.b의 area가 없는 곳은 <NA>로 표시

# 가로결합 join : 기존데이터에 변수를 추가 !!!!!(left/right_join, inner_join, full_join)
# --> pk(primary key - unique값)를 중심으로 데이터 결합
# bind_cols(데이터프레임1, 2, ...)
group.a <- data.frame(id = c(1,2), area = c('seoul', 'jeju'))
group.b <- data.frame(id = c(3,4), area= c('daegu', 'busan'))
group.ab <- bind_rows(group.a, group.b)
group.c <- data.frame(age = c(21, 22, 23, 24))
group.abc <- bind_cols(group.ab, group.c)
# 새로운 열을 추가할 경우 데이터의 개수가 기존데이터와 동일해야함

# left_join(데이터세트1, 2, by = "pk의 변수명") : 데이터세트의 교집합 + 데이터세트1(left_join에서 왼쪽기준)
# inner_join(데이터세트1, 2, by = "pk의 변수명") : 데이터세트의 교집합
# full_join(데이터세트1, 2, by = "pk의 변수명") : 데이터세트의 합집합

kor <- read.csv('kor.csv')
eng <- read.csv('eng.csv')

inner_join(kor, eng, by = 'id') # kor, eng의 id같은 데이터
full_join(kor, eng, by = 'id') # kor 데이터 + eng 데이터
left_join(eng, kor, by ='id') # == right_join(kor, eng, by = 'id')
right_join(eng, kor, by = 'id')

### 데이터 결합하기 : rbind(), cbind(), merge()
# merge(x=데이터프레임1, y=데이터프레임2 ,by = 'pk변수명') : 기본내장함수
merge(x = kor, y = eng, by = 'id') # inner_join
merge(x = kor, y = eng, by = 'id', all = TRUE) # full_join
merge(x = kor, y = eng, by = 'id', all.x = TRUE) # left_join
merge(x = kor, y = eng, by = 'id', all.y = TRUE) # right_join

# 기본내장함수                 == dplyr 패키지 내 함수
# rbind(데이터프레임1, 2, ...) == bind_rows()
# cbind(데이터프레임1, 2, ...) == bind_cols()
group.a <- data.frame(id = c(1,2), area = c('seoul', 'jeju'))
group.b <- data.frame(id = c(3,4), area= c('daegu', 'busan'))
group <- rbind(group.a, group.b)
bind_rows(group.a, group.b)
group.c <- data.frame(age = c(21, 22, 23, 24))
cbind(group, group.c)

# 실습
t1 <- read.csv('t1.csv')
t2 <- read.csv('t2.csv')
inner_join(t1, t2, by = 'id')
full_join(t1, t2, by = 'id')
left_join(t1, t2, by = 'id')
right_join(t2, t1, by = 'id') 
# left_join(t1, t2, by = 'id')와 결과는 같지만 id의 순서는 다름
# --> t2를 우선적으로 배치하기때문에

merge(x = t1, y = t2, by = 'id')
merge(x = t1, y = t2, by = 'id', all.x = TRUE)
merge(x = t1, y = t2, by = 'id', all.y = TRUE)
merge(x = t1, y = t2, by = 'id', all = TRUE)
