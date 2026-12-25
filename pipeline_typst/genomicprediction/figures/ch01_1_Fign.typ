// 图（ch01_1_Fign）：R 控制台矩阵加法 M = J + L
#import "../fig_common.typ": *
#rconsole(1375, 400, (
  (18, 34, "J <- matrix(data= c(15,15,25,35), ncol = 2, byrow = TRUE)"),
  (18, 68, "L <- matrix(data= c(55,65,75,85), ncol = 2, byrow = TRUE)"),
  (18, 128, "M<- J+L"),
  (18, 162, "M"),
  (50, 216, "[,1] [,2]"),
  (18, 252, "[1,]   70   80"),
  (18, 286, "[2,]  100  120"),
))
