vector1 <- c(-1, 0, 1, 4, 100)
print(vector1)
vector1
View(vector1)
vector1[6]
vector1[-5] ##제외
vector1[c(1,2)]
vector1[1]
vector1[-c(1,3)]
length(vector1)

x <- seq(1, 10, by = 2)
x
y <- rep(x, times = 2)
y

vector2 <- c("R", "Hello", 'java', 'python')
vector2
vector2[-c(2, 3)]
vector2[c(1:4)]

length(vector2)
str(vector1)
str(vector2)
vector3 <- c("R", "hello", 10)
vector3
str(vector3)

vector4 <- c(T, F, TRUE, FALSE)
vector4
vector4[-2]
str(vector4)
#false : 0, ture : 0이외의 값, 단 NA는 제외
#값의 대체
vector1
vector1[3] <- 99
vector1
vector1[6] <- -10
vector1

##
d <- c(101:200) ## d <- seq(101, 200)
d
d[10]
d[c(91:100)] 
d[-c(1:90)]
d[seq(2, 100, by=2)] ## 짝수만 출력 
#이미 생선된 행렬안에 seq 쓸때는 번호로 생각
d.20 <- d[c(1:20)]
d.20 <- d[1:20] 
d.20
d.20[-5]
d.20[-c(5,7,9)]
seq(2, 100, by=2)

x <- 1:6
m1 <- matrix(x, nrow=3)
m1
m2 <- matrix(x, nrow=2, ncol=3)
m2

matrix(x, nrow=3, ncol=2, byrow =T)

m1[2,2]
m1[1,2]
m1[1,]
m1[,2]
m1[c(1:2),]
m1[2,2] <- 99
m1
x <- 1:6
matrix(x, nrow=3, ncol=3)
m1[3,] <- c(10,11)
m1
m1[3,] <- c(20,30)

##array(벡터,dim=c(행, 열, 페이지), dimnames=NULL)
x <- 1:27
x
a <- array(x, dim=c(3,3,3))
a
a[2,3,2]
a[3,3,3] <- 99
a[,,3]

v1 <- c(1:100)
v1
m1 <- matrix(v1,nrow=10,ncol=10)
a1 <- array(v1, dim=c(5,5,4))
v1[99]
m1[9,10]
a1[4,5,4]
a1
a1[,,2]
a1[,,c(1,3)]
a1[1,,]
a1[,2,]
