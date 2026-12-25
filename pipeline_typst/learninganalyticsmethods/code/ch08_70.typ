// 原图：code/ch08_70.png（813×200px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 292.68pt, height: 72.00pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.26pt, 8.26pt, "clusplot(final_pam,                                    # the pam() output"),
  (36.72pt, 9.90pt, 8.52pt, "main=\"\", sub=NA,          # remove the main title and subtitle"),
  (37.08pt, 18.18pt, 8.23pt, "lines=0,                     # do not draw any lines on the plot"),
  (37.08pt, 26.10pt, 8.23pt, "labels=4,                              # only label the ellipses"),
  (37.08pt, 34.02pt, 8.52pt, "col.clus=\"black\",             # colour for ellipses and labels"),
  (37.08pt, 41.22pt, 8.26pt, "col.p=as.numeric(final_pam$clustering) + 1, # colours for points"),
  (37.08pt, 49.86pt, 8.26pt, "cex.txt=0.75,                      # control size of text labels"),
  (37.08pt, 57.06pt, 8.26pt, "xlim=c(-4, 17)          # expand x-axis to avoid trimming labels"),
  (37.44pt, 64.98pt, 8.26pt, ")"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（292.68×72.00pt）
  draw.rect((0, 0), (292.68, -72.00), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
