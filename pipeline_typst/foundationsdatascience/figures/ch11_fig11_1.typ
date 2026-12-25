// 图 11.1：Haar 小波基函数 φ_jk(x) = φ(2^j x - k) 的 12 个平移/缩放版本
#set page(width: 17cm, height: 9.66cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1812.0
#let PH = 986.0
#let u = 17cm / PW
#let P(x, y) = (x * u, -y * u)

// 画一个小子图：坐标轴 + 矩形脉冲（起始 x1、宽度 w、高度 h）
#let mini(x0, y0, x1, x2, ticks, label) = {
  let H = 100
  // 坐标轴
  draw.line(P(x0, y0 - H - 25), P(x0, y0 + 25), stroke: 1.0pt)
  draw.line(P(x0, y0), P(x0 + 360, y0), stroke: 1.0pt)
  // 脉冲矩形
  draw.line(P(x1, y0), P(x1, y0 - H), P(x2, y0 - H), P(x2, y0), stroke: 1.2pt)
  // y 轴上的 1 与刻度
  draw.line(P(x0 - 8, y0 - H), P(x0 + 8, y0 - H), stroke: 1.0pt)
  draw.content(P(x0 - 30, y0 - H), anchor: "center", text(size: 13pt)[$1$])
  // x 轴刻度
  for (tx, lab) in ticks {
    draw.line(P(x0 + tx, y0 - 6), P(x0 + tx, y0 + 6), stroke: 1.0pt)
    draw.content(P(x0 + tx, y0 + 35), anchor: "center", text(size: 13pt)[#lab])
  }
  // 公式标签
  draw.content(P(x0 + 175, y0 + 75), anchor: "center", text(size: 13pt, label))
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let cols = (45, 440, 825, 1210)
  let rows = (165, 500, 835)

  // 第 1 行（j=0）：宽度 1，位置 k=0..3
  for k in range(4) {
    let x0 = cols.at(k)
    let x1 = x0 + 70 * k
    let ticks = if k == 3 { ((70, [$1$]), (140, [$2$]), (210, [$3$]), (280, [$4$])) } else { ((70, [$1$]), (140, [$2$]), (210, [$3$])) }
    mini(x0, rows.at(0), x1, x1 + 70, ticks, [$phi_(0 #k)(x) = phi(x - #k)$])
  }
  // 第 2 行（j=1）：宽度 0.5
  for k in range(4) {
    let x0 = cols.at(k)
    let x1 = x0 + 35 * k
    mini(x0, rows.at(1), x1, x1 + 35, ((70, [$1$]), (140, [$2$]), (210, [$3$])), [$phi_(1 #k)(x) = phi(2 x - #k)$])
  }
  // 第 3 行（j=2）：宽度 0.25
  for k in range(4) {
    let x0 = cols.at(k)
    let x1 = x0 + 17.5 * k
    mini(x0, rows.at(2), x1, x1 + 17.5, ((70, [$1$]), (140, [$2$]), (210, [$3$])), [$phi_(2 #k)(x) = phi(4 x - #k)$])
  }
})
