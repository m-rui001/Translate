// 图 10.7 声学二端口网络：左为声源 S 与传声器/负载 M 耦合，右为四端参数矩阵方框
#set page(width: 14cm, height: 2.36cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 796
#let H = 134
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 箭头辅助：从 A 到 B 画带实心箭头的线段
#let arr(a, b, s: 1.1pt + ink, sz: 9) = {
  draw.line(a, b, stroke: s, mark: (end: "stealth", fill: ink, scale: 0.7))
}
// 端口小圆圈
#let port(x, y) = draw.circle(P(x, y), radius: 5 * u, fill: white, stroke: 1pt + ink)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左侧：S 与 M 方框 =====
  draw.rect(P(140, 20), P(190, 125), fill: white, stroke: 1pt + ink)
  draw.content(P(165, 72), anchor: "center", text(size: 10.5pt, style: "italic")[S])
  draw.rect(P(340, 20), P(390, 125), fill: white, stroke: 1pt + ink)
  draw.content(P(365, 72), anchor: "center", text(size: 10.5pt, style: "italic")[M])
  // 左端口
  port(22, 35)
  port(22, 105)
  arr(P(27, 35), P(140, 35))
  arr(P(140, 105), P(27, 105))
  draw.content(P(80, 22), anchor: "center", text(size: 8.5pt)[$hat(i)_1$])
  draw.content(P(80, 120), anchor: "center", text(size: 8.5pt)[$hat(V)_1$])
  // S–M 连线（上下两条）
  draw.line(P(190, 35), P(340, 35), stroke: 1.1pt + ink)
  draw.line(P(190, 105), P(340, 105), stroke: 1.1pt + ink)
  draw.content(P(265, 122), anchor: "center", text(size: 8.5pt)[$hat(p)_1$])
  // M 输出侧
  draw.line(P(390, 35), P(465, 35), stroke: 1.1pt + ink)
  arr(P(465, 35), P(390, 35))
  port(470, 35)
  draw.line(P(390, 105), P(465, 105), stroke: 1.1pt + ink)
  arr(P(390, 105), P(465, 105))
  port(470, 105)
  draw.content(P(430, 22), anchor: "center", text(size: 8.5pt)[$hat(i)_2$])
  draw.content(P(430, 120), anchor: "center", text(size: 8.5pt)[$hat(V)_2$])
  // ===== 右侧：四端参数方框 =====
  draw.rect(P(610, 20), P(690, 125), fill: white, stroke: 1pt + ink)
  draw.line(P(690, 20), P(690, 125), stroke: 1pt + ink)
  draw.line(P(610, 20), P(690, 125), stroke: 1pt + ink)
  draw.content(P(630, 45), anchor: "center", text(size: 9pt)[a])
  draw.content(P(672, 45), anchor: "center", text(size: 9pt)[b])
  draw.content(P(630, 105), anchor: "center", text(size: 9pt)[c])
  draw.content(P(672, 105), anchor: "center", text(size: 9pt)[d])
  port(565, 35)
  port(565, 105)
  arr(P(570, 35), P(610, 35))
  arr(P(610, 105), P(570, 105))
  port(735, 35)
  port(735, 105)
  arr(P(780, 35), P(740, 35))
  arr(P(740, 105), P(780, 105))
})
