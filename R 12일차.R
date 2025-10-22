### 반정형데이터 시각화 - JSON

install.packages('RCurl')
library(RCurl)
install.packages('jsonlite')
library(jsonlite)

# sample_data_2개월 -> job(json)파일 문서로 이동
# job.json : 남여별 직업선택요인
data = fromJSON('job.json') 
data
class(data) # 리스트형식
jdf = data.frame(data) # data frame으로 변경 
View(jdf) # 데이터 확인
jdf <- jdf[-9] # 9번째 열은 성별을 알려주는 열이기 때문에 제외

# 비교그래프에서는 matrix구조로만 처리가능
b <- as.numeric(jdf[1,])
c <- as.numeric(jdf[2,])
m <- matrix(c(b,c), nrow = 2, byrow = T)
m 
barplot(m, names = c('근로시간', '기타', '명성', '발전성', 
                     '자아실현', '수입', '안정성', '적성'), 
        beside = T, col = c('blue', 'red'))

barplot(m, names = c('근로시간', '기타', '명성', '발전성', 
                     '자아실현', '수입', '안정성', '적성'), 
        col = c('blue', 'red'))
# beside = T 옵션 지정 X -> 하나의 막대그래프로 표현

# 범례지정
legend('topleft', legend = c('men', 'women'), 
       fill = c('blue', 'red'), border = 'white', cex=0.8)


url <- 'https://api.odcloud.kr/api/15122500/v1/uddi:4a955071-6339-4461-92eb-a2992c2f492e?page=1&perPage=10&serviceKey=BF%2Fk0APiASB2VJUOH%2B2A1lBnFwuFRxBLaGQ5nmzSDjdh8yJBS9zDTVj5fxvtkpqIneTunHiqfvxhUJ%2BcBqR51A%3D%3D'
page <- getURL(url)
page

data <- fromJSON(page) # fromJSON으로 데이터 parsing
class(data) # list 형식임을 확인
a <- data$data # 전처리과정 data$data == data[2]
View(a)

names(a) <- c('max', 'min', 'median', 'job')
a
install.packages('ggplot2')
library(ggplot2)
# 막대그래프
ggplot(a, aes(x = job, y = max)) + geom_col(fill = 'grey')

# 원그래프
ggplot(data = a, aes(x = '', y = max, fill = job)) 
+ geom_bar(stat = 'identity', width = 0.5) 
+ coord_polar('y', start = 0) 
+ geom_text(aes(label = paste0(round(max,1), '원')), position = position_stack(vjust = 0.5))

### 실습
## 지도로 만들기
url2 <- 'https://api.odcloud.kr/api/15061583/v1/uddi:29f2cb94-b6e2-4483-8b08-ccb5ed73c5cc?page=1&perPage=10&serviceKey=BF%2Fk0APiASB2VJUOH%2B2A1lBnFwuFRxBLaGQ5nmzSDjdh8yJBS9zDTVj5fxvtkpqIneTunHiqfvxhUJ%2BcBqR51A%3D%3D'
page <- getURL(url2)
page
data <- fromJSON(page)
data
a <- data$data
View(a)
# view에서 보고 원하는 열만 추출 -> 관광지명, 도로명주소만 
df1 <- a[c(3,8)]
df1
names(df1) <- c('name','addr') # 열 이름변경
View(df1)
n <- df1$name 
ad <- df1$addr
## 8일차 지도 만들기 참고!!!
install.packages('ggmap')
library(ggmap)
register_google(key='AIzaSyBBxqVByCSgMga2-Rt4b-ssmapTp0mAh1c') # 구글키등록
gc <- geocode(enc2utf8(ad))
cen <- c(mean(gc$lon), mean(gc$lat))
cen

map <- get_googlemap(center = cen,
                     maptype = 'roadmap',
                     zoom = 13,
                     size = c(640, 640),
                     marker = gc)
ggmap(map)

df <- data.frame(name = n, lon = gc$lon, lat = gc$lat)
df
gmap <- ggmap(map)
gmap + geom_text(data = df, aes(x = lon, y = lat, fontface = 2), size = 3, label = df$name)

## hml
install.packages('XML')
library(XML)
data1 <- xmlParse('job.xml')
data1
class(data1)

a <- xmlToDataFrame(nodes = getNodeSet(data1,"//data/item"))[c('적성_흥미', '기타', '명예_명성', '발전성_장래성', '보람_자아실현_성취', '근로시간', '수입', '안정성','특성별')]
a
jdf <- a[-9]
View(jdf)
class(jdf[1,1])
b <- as.numeric(jdf[1,])
b
c <- as.numeric(jdf[2,])
c
m <- matrix(c(b,c), nrow = 2, byrow= T)
m
# (세로) 그룹으로 묶어서 
barplot(m,  names =  c('적성_흥미','기타','명예_명성','발전성_장래성','보람_자아실현_성취','근로시간','수입','안정성'), beside = T, col = c("blue","red"))  

#범례지정
legend("topleft",legend=c("men","women"),fill=c("blue","red"),border="white",cex=0.8)

barplot(m,  names =  c('적성_흥미','기타','명예_명성','발전성_장래성','보람_자아실현_성취','근로시간','수입','안정성'),  col = c("blue","red"))   

legend("topleft",legend=c("men","women"),fill=c("blue","red"),border="white",cex=0.8)

## 오류 발생시 https -> http로 
xurl <- 'http://apis.data.go.kr/B552584/OzYlwsndOccrrncInforInqireSvc/getOzAdvsryOccrrncInfo?serviceKey=BF%2Fk0APiASB2VJUOH%2B2A1lBnFwuFRxBLaGQ5nmzSDjdh8yJBS9zDTVj5fxvtkpqIneTunHiqfvxhUJ%2BcBqR51A%3D%3D&returnType=xml&numOfRows=1000&pageNo=1&year=2021'
data1 <- xmlParse(xurl)
data1

#### XML 시각화
# xml parsing
# xpath : body -> items -> item
# item의 열은 clearVal, sn, maxVal, districtName, dataDate, ...
# --> dustructName만 필요 (지역별 건수 확인)
a < -xmlToDataFrame(nodes=getNodeSet(data1,"//body/items/item"))[c('districtName')]
a
class(a)

ozon <- table(a)
ozon
barplot(ozon, col = 'steelblue4')

## XML파일 엑셀로 변환
install.packages('xml2')
library(xml2)
xurl <- 'https://apis.data.go.kr/B552584/OzYlwsndOccrrncInforInqireSvc/getOzAdvsryOccrrncInfo?serviceKey=BF%2Fk0APiASB2VJUOH%2B2A1lBnFwuFRxBLaGQ5nmzSDjdh8yJBS9zDTVj5fxvtkpqIneTunHiqfvxhUJ%2BcBqR51A%3D%3D&returnType=xml&numOfRows=1000&pageNo=1&year=2023'
page <- read_xml(xurl)
write_xml(page, file='page.xml')

### API로 XML을 호출하여 텍스트마이닝 & 지도시각화
xurl <- 'http://apis.data.go.kr/6260000/AttractionService/getAttractionKr?serviceKey=BF%2Fk0APiASB2VJUOH%2B2A1lBnFwuFRxBLaGQ5nmzSDjdh8yJBS9zDTVj5fxvtkpqIneTunHiqfvxhUJ%2BcBqR51A%3D%3D&pageNo=1&numOfRows=5'
data1 <- xmlParse(xurl)
data1
class(data1)
a <- xmlToDataFrame(nodes = getNodeSet(data1, "//body/items/item"))[c('MAIN_TITLE', 'LNG', 'LAT', 'ADDR1')]
a
df1 <- a[-4]
df1
names(df1) <- c('name', 'lon', 'lat')
## df1$lon은 character이기 때문에 데이터 프레임에 넣을 때 as.numeric해주기!!
class(df1$lon)
gc <- data.frame(as.numeric(df1$lon), as.numeric(df1$lat))
names(gc) <- c('lon', 'lat')
gc
cen = c(mean(gc$lon), mean(gc$lat))
cen
map <- get_googlemap(center = cen,
                     maptype = 'roadmap',
                     zoom = 11,
                     size = c(640, 640),
                     marker = gc)
gmap <- ggmap(map)
gmap + geom_text(data = gc, aes(x=lon, y=lat), size = 3, label = df1$name)

### 텍스트 마이닝
install.packages('RcppMeCab')
library(RcppMeCab)
install.packages('dplyr')
library('dplyr')
install.packages('RmecabKo')
library(RmecabKo)
RmecabKo::install_mecab('c:/mecab')

a <- xmlToDataFrame(nodes = getNodeSet(data1, "//body/items/item"))[c('ITEMCNTNTS')]
a
class(a)
w <- token_nouns(a$ITEMCNTNTS) 
class(w)
w2 <- unlist(w)
w2
w3 <- table(w2)
w4 <- Filter(function(x){
  nchar(x) >= 2
}, w2)
w5 <- table(w4)
library(wordcloud2)
wordcloud2(w5)
w6 <- w5[which(w5 >= 10)]
wordcloud2(w6)





