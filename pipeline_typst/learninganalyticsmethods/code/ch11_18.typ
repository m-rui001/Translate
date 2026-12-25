// 原图：code/ch11_18.png（876×111px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 315.36pt, height: 39.96pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.87pt, 1.08pt, 8.91pt, "sm <- seqsubm(clus_seq, method = \"CONSTANT\")"),
  (1.15pt, 11.16pt, 8.91pt, "mvad.lcss <- seqdist(clus_seq, method = \"LCS\", sm = sm, with.missing = T)"),
  (1.87pt, 21.24pt, 8.90pt, "clusterward2 <- agnes(mvad.lcss, diss = TRUE, method = \"ward\")"),
  (1.87pt, 31.32pt, 8.91pt, "seq_heatmap(clus_seq, clusterward2)"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（315.36×39.96pt）
  draw.rect((0, 0), (315.36, -39.96), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
