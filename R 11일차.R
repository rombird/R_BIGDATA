# 비정형데이터
### 크롤링 혹은 스크래핑 : 웹페이지를 그대로 가져와서 데이터를 추출해내는 행위
# 크롤링(crawling) : 웹페이지를 가져오는 역할
# 스크래핑(scraping) : 웹페이지를 분석하여 데이터를 추출

### 크롤링 html(뼈대), css(예쁘게)
# html(hyper text markup language)
# css(cascading style sheets)
### css선택자 
# 아이디(id)선택자 -> #  : 오직 1개
#  클래스(class)선택자 -> .

## 크롤링실습패키지
install.packages('rvest')
library('rvest')

## rvest 패키지 함수
# read_html()

# html_nodes('원하는 태그, id, class등을 지정') : 모든 요소를 반환 
# -> tag, class 같은 요소를 모두 추출할 경우 사용
# html_node() : 한 요소만 반환 -> id를 찾을 경우 사용
# html_text(html_nodes에서 추출한 변수명) : html문서에서 텍스트만 추출

# 크롤링
url = 'https://news.sbs.co.kr/news/endPage.do?news_id=N1007857773&plink=STAND&cooper=NAVER'
html = read_html(url)
html

html2 <- html_nodes(html, '.text_area') # class : .-로 지정
html2

html3 <- html_text(html2)
html3

# 텍스트파일로 저장
write.table(html3, file='html3.txt')

# 텍스트 마이닝 
install.packages('RcppMeCab')
library('RcppMeCab')
install.packages('dplyr')
library('dplyr')
install.packages('RmecabKo')
library(RmecabKo)
RmecabKo::install_mecab('c:/mecab')

# 1. txt파일로 저장
news <- readLines('html3.txt')
news
# 2.명사만 불러들이기 
news2 <- token_nouns(html3)
news2
# 3. unlist 작업
news3 <- unlist(news2)
news3
# 4. 빈도수확인
news4 <- table(news3)
news4
# 5. table()한 변수명으로 그래프 그리기
install.packages('wordcloud2')
library(wordcloud2)
wordcloud2(news4)

# 옵션 - unlist된 걸로 글자수 3자 이상
news5 <- news3[nchar(news3) >= 3]
news5
wordcloud2(table(news5))

# 여러건 크롤링
basic_url1 <- 'https://news.sbs.co.kr/news/endPage.do?news_id=N10078577'
basic_url1
urls <- NULL
html4 <- NULL
for(x in 1:99){
  urls[x] <- paste0(basic_url1, x)
}
urls

for (i in 1:99){
  html <- read_html(urls[i], 'UTF-8')
  html2 <- html_nodes(html, '.text_area')
  print(urls[i])
  html3 <- html_text(html2)
  html4 <- paste0(html4, html3)
}
html4
write.table(html4, file = 'html4.txt')
song <- readLines('html4.txt')
song2 <- token_nouns(html4)
song2
song3 <- unlist(song2)
song3
song4 <- table(song3)
View(song4)
library(wordcloud2)
wordcloud2(song4)
song5 <- song3[nchar(song3) >= 2]
song5
song6 <- table(song5)
song6
song7 <- song6[which(song6 >= 10)]
View(song7)
wordcloud2(song7)
barplot(song7)

######실습
url = 'https://www.khan.co.kr/article/202503071831001'
read_html(url)
html = read_html(url, 'UTF-8')
html
html2 <- html_nodes(html, '.content_text') 
html2
html3 <- html_text(html2)
html3

a <- token_nouns(html3) # 기사의 명사만 추출
a
b <- unlist(a) # unlist
b
c <- table(b) # 빈도수확인 
c
wordcloud2(c)

d <- c[which(c >= 2)] # 빈도수 2개 이상인 것만 보여주기
wordcloud2(d)


##

