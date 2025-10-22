# MySQL에서 export한 데이터들을 R과 연결
install.packages("RMySQL")
library(RMySQL)

install.packages("RODBC")
library(RODBC)

con <- dbConnect(
  MySQL(),
  user = 'root',
  password = 'root', # 비밀번호확인 : root
  host = '127.0.0.1', # localhost
  dbname = 'testdb' # DB명 확인
)

a <- dbGetQuery(con, "SELECT * FROM one a LEFT JOIN two b ON a.id = b.id;")
class(a) # data.frame

# 실습
# 대구 엑셀파일을 SQL에서 읽어들인 후 R에서 읽어들이기
con <- dbConnect(MySQL(), user='root', password='root', host='127.0.0.1', dbname='testdb')
daegu <- dbGetQuery(con, 'SELECT * FROM daegu;')
daegu
class(daegu)
library(ggplot2)
ggplot(daegu, aes(x=local, y=val)) + geom_col(fill='beige')
barplot(val ~ local, data = daegu)
