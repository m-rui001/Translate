// 原图：figures/ch16_03.png（936×696px）。Infomap 社区在简化 Replies 数据集上的完整可视化。
// 中心节点 55 为枢纽，红色带箭头边放射至各社区；每个社区由半透明彩色圆角框与一颗（或两颗）
// 彩色圆形节点组成，节点内部重叠显示多个成员编号。底部保留原图脚注文字与分隔横线。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 936
#let H = 696
#let u = 15.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 15cm, height: 15 * 696 / 936 * 1cm, margin: 0pt, fill: white)

// 社区外壳与内部节点：
// (外壳 x0,y0,x1,y1, 壳色, 节点 cx,cy, 半径, 节点色, 标签)
#let clusters = (
  (330, 18, 432, 100, "#b8e6c0", 385, 50, 28, "#dd7a2b", "75\n101\n174\n75 127"),
  (820, 4, 913, 90, "#c8e6c0", 870, 47, 30, "#9a9a9a", "200\n1\n1\n168 10"),
  (445, 205, 545, 280, "#c9c6e8", 484, 243, 27, "#dd7a2b", "72\n112\n75\n82"),
  (500, 205, 590, 282, "#b9d7e6", 543, 241, 28, "#0d5c9e", "79\n106\n113\n54"),
  (575, 180, 622, 252, "#b3e6cf", 600, 222, 24, "#e6b800", "100\n70\n66"),
  (635, 175, 690, 242, "#d6c9e8", 664, 210, 25, "#9a9a9a", "105\n101\n174\n68"),
  (698, 178, 767, 247, "#f7ec9a", 735, 212, 26, "#e6d61a", "106\n97\n113"),
  (518, 268, 620, 345, "#b8e6e6", 565, 305, 30, "#16a0b8", "103\n113\n174\n214"),
  (413, 275, 510, 355, "#f7c6d0", 462, 316, 25, "#2fa84f", "142\n85\n168"),
  (454, 305, 528, 390, "#c9e6a8", 490, 351, 24, "#1b9e4b", "80\n66\n113"),
  (535, 300, 600, 370, "#f7d9e6", 560, 332, 25, "#e6b800", "55"),
  (600, 300, 665, 372, "#e0d0e8", 632, 333, 25, "#a84fb0", "143\n178\n124"),
  (638, 330, 710, 400, "#c9d6f2", 668, 363, 26, "#1b5cbf", "136\n126"),
  (633, 388, 708, 458, "#b8e6d8", 668, 421, 25, "#14a0c8", "138\n178"),
  (575, 382, 648, 455, "#f7ec9a", 612, 416, 26, "#e6d61a", "99\n67\n101"),
  (505, 392, 578, 475, "#b8e6c0", 540, 432, 25, "#b04fb0", "136\n178"),
  (555, 455, 660, 535, "#e9c6e8", 606, 491, 27, "#e6b800", "130\n182\n101"),
  (420, 430, 505, 520, "#f7d6a8", 460, 464, 26, "#1b9e8f", "17\n35\n192\n164"),
  (710, 478, 825, 575, "#f7c6b0", 765, 520, 27, "#16a0c8", "117\n147\n112"),
  (770, 505, 820, 560, "#f7c6b0", 793, 532, 22, "#16a0c8", "85"),
  (540, 285, 625, 372, "#b8e6e6", 580, 330, 0, "#ffffff", ""),
)

// 从中心 55 指向各社区的红色箭头
#let hub = (560, 332)
#let targets = (
  (385, 50), (870, 47), (484, 243), (543, 241), (600, 222), (664, 210), (735, 212),
  (565, 305), (462, 316), (490, 351), (632, 333), (668, 363), (668, 421), (612, 416),
  (540, 432), (606, 491), (460, 464), (765, 520), (793, 532),
)

#context canvas({
  BG(P, W, H)
  // 社区外壳
  for c in clusters {
    let (x0, y0, x1, y1, col, cx, cy, r, ncol, lab) = c
    if r > 0 {
      draw.rect(P(x0, y1), P(x1, y0), fill: rgb(col).transparentize(25%), stroke: 0.7pt + rgb(col).darken(20%), radius: 8 * u * 1cm)
    }
  }
  // 红色带箭头边
  for t in targets {
    draw.line(P(hub.at(0), hub.at(1)), P(t.at(0), t.at(1)), stroke: 0.75pt + rgb("#d62728"),
      mark: (end: "stealth", fill: rgb("#d62728"), scale: 0.55))
  }
  // 社区内部节点圆片与重叠标签
  for c in clusters {
    let (x0, y0, x1, y1, col, cx, cy, r, ncol, lab) = c
    if r > 0 {
      draw.circle(P(cx, cy), radius: r * u * 1cm, fill: rgb(ncol), stroke: 0.7pt + rgb("#333333"))
      if lab != "" {
        draw.content(P(cx, cy), text(font: "Arial", size: 4.4pt, fill: rgb("#151515"), align(center, lab)), padding: 0pt)
      }
    }
  }
  // 底部脚注：分隔横线与两行英文说明（原图内容）
  draw.line(P(8, 620), P(288, 620), stroke: 0.8pt + rgb("#333333"))
  draw.content(P(8, 630), text(font: "Times New Roman", size: 8.6pt)[2], anchor: "north-west", padding: 0pt)
  draw.content(P(16, 628), text(font: "Times New Roman", size: 8.6pt)[Customization is available through other igraph plotting parameters, such as filtering out the], anchor: "north-west", padding: 0pt)
  draw.content(P(16, 646), text(font: "Times New Roman", size: 8.6pt)[colored bubbles around isolates:], anchor: "north-west", padding: 0pt)
})
