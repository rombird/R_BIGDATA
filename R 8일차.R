
install.packages('ggplot2')
library(ggplot2)

# ggplot() + geom_col(fill = 막대 색, color = 막대 테두리색)
# reorder() : 크기순으로 정렬(x축, y축 모두 입력)
jeju_exam <- read.csv("jeju1.csv")
ggplot(jeju_exam, aes(x=reorder(country, sum), y=sum)) + geom_col()


point <- read.csv('exam_bar.csv')
point
ggplot(point, aes(x=korean_name, y=kor_score)) + geom_col(fill='grey')

# ggplot() + geom_bar() : 막대그래프 ggplot에서 x축만 지정
#                         --> 빈도수 알아서 산출
movie <- read.csv('IMDB-Movie-Data.csv')
View(movie)
ggplot(movie, aes(x = as.character(Year))) + geom_bar()
# as.character : Year가 수로 되어있어서 x축값이 이상하게 출력되기때문에 
# --> 문자형으로 변경

# ggplot() + geom_boxplot() : box그래프
ggplot(airquality, aes(x=Month, y = Temp, group = Month))+geom_boxplot(fill='blue')

# ggplot() + geom_line() : 꺾은 선 그래프
# + labs(x='x축 이름', y='y축 이름', title='그래프이름')
atemp # Month = 5(airquality의 5월달 그래프)
ggplot(atemp, aes(x=Day, y= Temp))+geom_line()+
  labs(x='일자', y='온도', title='5월 뉴욕의 온도변화')

# ggplot내 옵션 _ ppt7일차 101참고
# alpha(점의 투명도), color(점 색깔), fill(점내의 색), group(데이터의 그룹정보) 
# shape(점의 모양), size(점의 크기), Stroke(테두리 굵기)

### pie() : 원그래프(파이차트)
# radius(파이차트의 반지름 지정 -1 ~ 1, 1을 초과하면 그래프 짤림)
# radius = -1 : 180도 회전한 그래프
# label에 설정한 문자열이 너무 길면 radius 값 작게지정
pie(jeju_exam$sum, radius = 1, labels=jeju_exam$country)
pie(jeju_exam$sum, radius = -1, labels=jeju_exam$country) 

# label에 비율 추가
# country별로 해당 연도에 몇명 방문했는지 퍼센트를 추가
percent <- jeju_exam$sum/sum(jeju_exam$sum)*100
pie(jeju_exam$sum, radius = 1, 
    labels=paste(jeju_exam$country, round(percent, 2), '%'))

# init.angle =  : 파이차트의 시작각도 지정
pie(jeju_exam$sum, init.angle = -90, radius = 1, labels=jeju_exam$country) 
  # jeju_exam의 데이터시작이 일본 -> 일본 시작각도 지정



########## 8차시_지도시각화
# get_goolemap()
# ggmap(get_goolemap())
install.packages('ggmap')
library(ggmap)
register_google(key='AIzaSyBBxqVByCSgMga2-Rt4b-ssmapTp0mAh1c') # 구글키등록

addr <- c("제주시 용두암길 15",  "서귀포시 성산읍 성산리",
          "서귀포시 동홍동 299-3", "제주시 한경면 고산리 125")

gc <- geocode(enc2utf8(addr)) # addr을 utf8코드로 바꿔줌 
gc # lon(경도-세로), lat(위도-가로) 
cen <- c(mean(gc$lon), mean(gc$lat)) # 평균으로 4개의 지역의 중심점좌표 찾기
cen

map <- get_googlemap(center = cen,   # 지도중심점좌표
                     maptype='roadmap',  # 지도의 형태
                     zoom = 10,         # 지도의 확대크기
                     size = c(640, 640), # 지도의 크기
                     marker = gc) # 마커의 위치
ggmap(map)
# maptype ="terrain","roadmap","satellite","hybrid"
# zoom(3(대륙)~21(빌딩), 기본값 = 10)

# geom_text() : 지도 위에 텍스트표시
names <- c("용두암", "성산일출봉", "정방폭포", "차귀도")
df <- data.frame(name=names, lon=gc$lon, lat=gc$lat)
df
gmap <- ggmap(map)
gmap + geom_text(data=df, aes(x=lon, y=lat+0.05), size=3, label=df$name)
# geom_text(aes(텍스트 위치), size=텍스트크기, label=텍스트내용)                       


names <- c("현재위치")
now_addr <- c("대구 중구 중앙대로 366")
gc2 <- geocode(enc2utf8(now_addr))
df2 <- data.frame(name=names, lon=gc2$lon, lat=gc2$lat)
cen2 <- c(mean(gc2$lon), mean(gc2$lat)) 
map2 <- get_googlemap(center=cen2,
                      maptype = 'roadmap', 
                      zoom=20, 
                      size=c(640, 640),
                      marker=gc2) 
ggmap(map2)
ggmap(map2) + geom_text(data=df2, 
                        aes(x=lon, y=lat, fontface = 2), 
                        size = 7, 
                        label=df2$name)
# fontface =2(bold), 3(italic), 4(bold, italic)


######## 벡터 -> 데이터프레임으로 만들어주기!!!


### 텍스트마이닝 : 비정형데이터 --> 정형화

install.packages("RcppMeCab") # 형태소분석기
library(RcppMeCab)

install.packages("RmecabKo")
library(RmecabKo)
install_mecab("c:/mecab") 

song <- readLines("song.txt") # UTF-8로 저장해서 불러들이기
# token_nouns() : 명사추출
song2 <- token_nouns(song)
token_nouns('나는 이 영화가 정말 재밌다')

# pos() : 형태소 분리
pos('나는 이 영화가 정말 재밌다')

class(song2) # list
song3 <- unlist(song2)
class(song3) # character
song4 <- table(song3) # 단어의 빈도확인
View(song4)
song5 <- song3[nchar(song3) >= 2] #nchar(song) : 빈도수만
song6 <- table(song5)

# 워드클라우드 생성
install.packages('wordcloud2')
library(wordcloud2)
wordcloud2(song6) # (빈도수가 있는 데이터를 입력)

song7 <- song6[which(song6 >= 2)]
barplot(song7)
text(barplot(song7), song7-0.3, as.character(song7), col='black')

# 뉴스기사로 클라우드 만들기
n <- readLines('news.txt')
n2 <- token_nouns(n)
class(n2)
n3 <- unlist(n2)
class(n3)
n3t <- table(n3)

n4 <- n3t[which(n3t >= 5)] # table한, character형 뉴스데이터에서 5번 이상 등장한 단어만
n4
wordcloud2(n4)

### 글자수 함수 
n5 <- Filter(function(x) {nchar(x) >= 3}, n3) # character 데이터넣기
n5
n5t <- n5[which(n5 >= 5)]
n6 <- table(n5t)
wordcloud2(n6, fontFamily = '명조', size=1.0, backgroundColor = 'black', shape = 'square')












