// 原图：code/ch08_54.png（846×413px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 304.56pt, height: 148.68pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.08pt, 1.62pt, 9.19pt, "K <- 10"),
  (1.08pt, 10.98pt, 9.19pt, "ASW <- function(x) mean(x[,3])"),
  (1.44pt, 21.06pt, 9.25pt, "silhouettes <- data.frame(K=2:K,"),
  (10.08pt, 30.78pt, 9.25pt, "kmeans=sapply(2:K, function(k) ASW(silhouette(KM[[k]]$"),
  (165.96pt, 40.86pt, 9.24pt, "cluster, dist_euclidean))),"),
  (10.08pt, 50.94pt, 9.25pt, "kmedoids_euclidean=sapply(2:K, function(k) ASW(silhouette"),
  (122.40pt, 60.66pt, 9.26pt, "(pam_euclidean[[k]]))),"),
  (10.08pt, 70.74pt, 9.25pt, "kmedoids_manhattan=sapply(2:K, function(k) ASW(silhouette"),
  (122.40pt, 80.82pt, 9.26pt, "(pam_manhattan[[k]]))),"),
  (10.08pt, 90.54pt, 9.25pt, "kmedoids_minkowski3=sapply(2:K, function(k) ASW(silhouette"),
  (126.72pt, 100.62pt, 9.25pt, "(pam_minkowski3[[k]]))),"),
  (10.08pt, 110.70pt, 9.26pt, "kmedoids_gower=sapply(2:K, function(k) ASW(silhouette"),
  (104.76pt, 120.42pt, 9.23pt, "(pam_gower[[k]]))),"),
  (9.72pt, 130.50pt, 9.25pt, "hc_euclidean_ward=sapply(2:K, function(k) ASW(silhouette(cutree"),
  (118.08pt, 140.58pt, 9.24pt, "(hc_euclidean_ward, k), dist_euclidean))))"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（304.56×148.68pt）
  draw.rect((0, 0), (304.56, -148.68), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
