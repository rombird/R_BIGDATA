# 결측치
id = 1:5
age = c(20, 22, NA, 30, 80)
area=c('서울',NA,'대구','부산','울산')
exam <- data.frame(id, age, area )
exam

# 결측치 확인(결측치인 값 = TRUE)
is.na(exam) # false = 0, true = 1
sum(is.na(exam)) # 2 : 결측치 2개

# 결측치 제거
a <- na.omit(exam) # NA가 포함된 row 제거되지만 원본데이터는 보존

mean(exam$age, na.rm = T) # 결측치만 제외하고 연산
# (20 + 22 + 30 + 80)/4 -> 결측치를 제외했기때문에 5가 아닌 4로 나눈 평균값

# 결측치 대체(조건문 ifesle문 이용)
exam$age <- ifelse(is.na(exam$age), 4, exam$age)
exam$area <- ifelse(is.na(exam$area), '평양', exam$area)
exam


# 산점도 plot(x=벡터, y=벡터)
class(cars)
nrow(cars)
cars
plot(x = cars$speed, y = cars$dist)

# plot(formula = y축 ~ x축, data = 데이터프레임명)
plot(dist ~ speed, data=cars, type = 's')

View(swiss)
plot(y = swiss$Agriculture, x = swiss$Education)
plot(swiss$Agriculture ~ swiss$Education)

# plot 옵션
# plot(y ~ x, data =데이트프레임명, 
#             main='그래프이름',
#             xlab = 'x축설명', ylab = 'y축설명',
#             xlim = x축눈금, ylim = y축눈금,
#             pch = 점모양번호,
#             type = "좌표연결인자값")

plot(swiss$Agriculture ~ swiss$Education, 
     data = swiss,
     main = 'scatter plot',
     xlab = '교육울',
     ylab = '농업종사율',
     xlim = c(0, 100),
     ylim = c(0,120),
     col = c('khaki','red', '#0000FF', '#FFBB00', 'black', 'rosybrown2'),
     pch = 20,
     type = 'b'
     )

colors()

mtcars
plot(mtcars$mpg ~ mtcars$wt,
     main = '중량-연비',
     xlab = '중량', ylab='연비',
     col = 'violet',
     pch = 18
     )

# 막대그래프 barplot()
exam <- read.csv('csv_exam.csv')
View(exam)
a <- table(exam$class) #table : 빈도수 (교실의 빈도수)

bp1 <- barplot(a, col = c('red', 'green', 'blue', 'yellow', 'brown'),
               names = c('1반', '2반', '3반', '4반', '5반'))

# 빈도수 숫자 찍기
text(bp1, a-0.3, as.character(a), col = 'grey')

# 라인 그리기(lwd = 라인의 굵기)
lines(bp1, a, col='grey', lwd = 5)

#horiz = TRUE : 수평
bp1 <- barplot(a, names = c('1반', '2반', '3반', '4반', '5반'), horiz = TRUE)


exam1 <- read.csv('IMDB-Movie-Data.csv')
head(exam1)
sum(is.na(exam1$Year)) # 연도별 제작건수
exam2 <- table(exam1$Year) # 대소문자구별!!
exam2
barplot(exam2)

# barplot(y축 ~ x축, data=데이트프레임명)
point <- read.csv('exam_bar.csv')
point
barplot(kor_score ~ korean_name, data=point, ylim = c(0, 100))


# 비교막대그래프
m <- matrix(c(4,6,7,3),nrow = 2)
m
n <- c('men','women')
barplot(m ~ n, beside = T, col = c('red', 'blue')) # 1행이 men, 2행 women -> beside = T : 세로그룹으로 묶어서
 
legend("topleft", legend=c("men","women"), fill=c("blue","red"), border="white", cex=0.8)

# 상자그래프
spray <- read.csv('spray_test.csv')
rest <- spray[-1] # A,B,C,D,E_에 대한 결과만 
boxplot(spray$A, spray& B, spray$C, spray$D, spray$E)

aa <- boxplot(rest, main = 'spray test', col = c('grey', 'red','black', 'blue'))
aa$out
# b살충제 : 최고의 살충제 (중위수가 가장 높고 평균적으로 데이터가 평균값에 몰려있음)
# A와 E살충제는 상자의 크기가 비슷하지만 박스크기가 크다

aa <- airquality
head(aa)
temp5 <- aa[aa$Month == 5, 4] # month==5인 4번째 temp열의 값
temp6 <- aa[aa$Month == 6, 4]
temp7 <- aa[aa$Month == 7, 4]
temp8 <- aa[aa$Month == 8, 4]
temp9 <- aa[aa$Month == 9, 4]
boxplot(temp5, temp6, temp7, temp8, temp9,
        names = c('5월', '6월', '7월', '8월', '9월'))

# 꺾은  선 그래프 # type = 'l', 'o'
atemp <- aa[aa$Month == 5,]
plot(Temp ~ Day, data = atemp, type = 'o') 


# ggplot(data = 데이터프레임, aes(x=x출벡터, y=y축벡터)) + 그래프종류(옵션)
install.packages('ggplot2')
library(ggplot2)

swiss
ggplot(data=swiss, aes(x=Catholic, y=Education)) + geom_point(size=swiss$Education / 10, 
                                                              color=ifelse(swiss$Education >= 20, 'black', 'grey'))
# 버블차트 (education/10 --> education이 높을수록 표기 사이즈 큼)

cars
summary(cars)
ggplot(data=cars, aes(x=speed, y=dist)) + geom_point(size = cars$speed/15, color = 'blue')
                                                

