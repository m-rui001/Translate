// =====================================================================
// 图 2.5 —— 带电粒子与原子相互作用：激发、电离及与核相互作用
// 原图：fig_2.5.png（932×324 px）
// 纯 CeTZ 手绘：电子壳层（同心圆 + 核 + 红点电子）、入射粒子与出射箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 932
#let H = 324
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#d6275c")
#let blue = rgb("#2b3f8c")
#let nuc = rgb("#9fd8d8")

// 原子模型：中心 (cx,cy)，半径 r，电子层半径序列与电子角位置
#let atom(cx, cy, r, shells, angles, nuc-radius: 11) = {
  for sh in shells {
    draw.circle(P(cx, cy), radius: sh * r * u, stroke: (paint: rgb("#444444"), thickness: 1.1pt), fill: none)
  }
  draw.circle(P(cx, cy), radius: nuc-radius * u, fill: nuc, stroke: (paint: rgb("#444444"), thickness: 1pt))
  for (ri, angs) in shells.zip(angles) {
    for a in angs {
      let x = cx + ri * r * calc.cos(a * 1deg)
      let y = cy + ri * r * calc.sin(a * 1deg)
      draw.circle(P(x, y), radius: 5 * u, fill: red, stroke: none)
    }
  }
}
// 带箭头的直线
#let arrow(x1, y1, x2, y2, color: blue, th: 1.2pt, hs: 7) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: th))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - ux * hs - uy * hs * 0.5, y2 - uy * hs + ux * hs * 0.5), stroke: (paint: color, thickness: th))
  draw.line(P(x2, y2), P(x2 - ux * hs + uy * hs * 0.5, y2 - uy * hs - ux * hs * 0.5), stroke: (paint: color, thickness: th))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：与电子相互作用 =================
  draw.content(P(15, 24), text(weight: "bold", size: 11pt)[与电子相互作用], anchor: "west")

  // 入射粒子（左上）及箭头
  draw.circle(P(65, 140), radius: 6 * u, fill: rgb("#3a5bab"), stroke: none)
  draw.content(P(14, 140), text(size: 10pt)[z, m, E], anchor: "west")
  arrow(48, 140, 100, 140)
  draw.content(P(14, 140), text(size: 10pt)[z, m, E], anchor: "west")

  // 靶原子 A
  atom(180, 200, 100, (0.50, 0.80, 1.0), ((-60, 30, 100, 170, 230), (-30, 20, 80, 140, 195, 255, 310), (-70, -10, 55, 120, 180, 240, 300)))
  draw.content(P(170, 302), text(size: 10pt)[Z, A, ρ], anchor: "center")

  // 激发分支箭头
  arrow(300, 160, 390, 125)
  // 激发后原子（右上）
  atom(505, 120, 82, (0.55, 0.82, 1.0), ((90, 150, 210, 270, 330), (0, 60, 120, 180, 240, 300), (30, 90, 150, 210, 270, 330)), nuc-radius: 9)
  // 被激发的电子（外层顶部红点）及出射箭头
  draw.circle(P(505, 38), radius: 3.5 * u, fill: white, stroke: rgb("#444444"))
  arrow(505, 38, 560, 8, color: rgb("#444444"))
  arrow(490, 115, 555, 105, color: rgb("#444444"))
  draw.circle(P(562, 102), radius: 6 * u, fill: rgb("#3a5bab"), stroke: none)
  draw.content(P(618, 108), text(size: 11pt)[激发], anchor: "west")

  // 电离分支箭头
  arrow(300, 245, 390, 280)
  // 电离后原子（右下）
  atom(505, 280, 82, (0.55, 0.82, 1.0), ((90, 150, 210, 270, 330), (0, 60, 120, 180, 240, 300), (30, 90, 150, 210, 270, 330)), nuc-radius: 9)
  // 逃逸电子与外层空位
  arrow(490, 232, 555, 215, color: rgb("#444444"))
  draw.circle(P(562, 212), radius: 6 * u, fill: rgb("#3a5bab"), stroke: none)
  arrow(520, 258, 545, 288, color: rgb("#444444"))
  draw.circle(P(548, 291), radius: 5 * u, fill: red, stroke: none)
  draw.content(P(618, 280), text(size: 11pt)[电离], anchor: "west")

  // ================= 右侧：与核相互作用 =================
  draw.content(P(720, 24), text(weight: "bold", size: 11pt)[与原子核相互作用], anchor: "west")
  // 靶核原子：中心 (845, 160)，半径 78
  // 注意原图 "with nuclei" 文字位于左上，右侧原子被粒子散射
  atom(870, 160, 80, (0.50, 0.78, 1.0), ((70, 130, 190, 250, 310), (0, 60, 120, 180, 240, 300), (15, 80, 145, 210, 275, 340)), nuc-radius: 9)
  // 入射粒子（左上，紫蓝色）与箭头
  draw.circle(P(640, 135), radius: 6 * u, fill: rgb("#3a3f9c"), stroke: none)
  arrow(650, 135, 760, 145, color: rgb("#3a3f9c"))
  // 散射粒子（右下）
  arrow(880, 210, 915, 268, color: rgb("#3a3f9c"))
  draw.circle(P(920, 278), radius: 6 * u, fill: rgb("#3a3f9c"), stroke: none)
})
