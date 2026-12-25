// =====================================================================
// 图 6.x —— 区间抽象域的格结构（原图 ch6_interval_lattice.png，1026×558 px）
// 展示区间域 {[-∞,k], [k,+∞], [l,u]} 按区间包含关系构成的格的一部分；
// 上边界与无穷区间链用实线/虚线向下延伸，原图底部在 [-2,-1] 一层的下方被裁切。
// 为保持与原图一致，这里只绘制原图可见的节点与连线（底部连线延伸到画布下缘）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 17.0
#let PW = 1026
#let PH = 558
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let nd(x, y, hw, body) = {
  draw.rect(P(x - hw - 4, y - 14), P(x + hw + 4, y + 14), fill: white, stroke: none)
  draw.content(P(x, y), text(size: 12pt, body), anchor: "center")
}

#let solid(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1pt)
#let dashed(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
  stroke: (thickness: 1pt, dash: "dashed"))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 各节点中心
  let T = (565, 40)
  let L0 = (245, 270); let C0 = (572, 252); let R0 = (905, 280)
  let L1 = (155, 365); let M1 = (485, 325); let M2 = (640, 325); let R1 = (968, 365)
  let L2 = (68, 445)
  let N1 = (408, 410); let N2 = (572, 410); let N3 = (742, 410)
  let B1 = (330, 492); let B2 = (490, 492); let B3 = (650, 492); let B4 = (810, 492)

  // ---- 先画可见连线 ----
  // 顶层到无穷区间
  solid(T, L0); solid(T, R0)
  // 第二层到第三层
  solid(L0, L1); dashed(L0, M1); dashed(L0, N1)
  solid(C0, M1); solid(C0, M2)
  solid(R0, R1); dashed(R0, M2); dashed(R0, N3)
  // 第三层到第四层
  solid(L1, L2); solid(L1, B1)
  solid(M1, N1); solid(M1, N2)
  solid(M2, N2); solid(M2, N3)
  solid(R1, B4); solid(R1, N3)
  // 第四层到第五层
  solid(N1, B1); solid(N1, B2)
  solid(N2, B2); solid(N2, B3)
  solid(N3, B3); solid(N3, B4)
  // 底部向下延伸的连线（被画布下缘截断）
  for p in (L2, B1, B2, B3, B4) {
    draw.line(P(p.at(0), p.at(1) + 14), P(p.at(0), 558), stroke: 1pt)
  }

  // ---- 节点标签（白底，覆盖穿过的连线）----
  nd(565, 40, 34, $[-oo, oo]$)

  nd(245, 270, 34, $[-oo, 0]$)
  nd(572, 252, 30, $[-2, 2]$)
  nd(905, 280, 34, $[0, oo]$)

  nd(155, 365, 34, $[-oo, -1]$)
  nd(485, 325, 30, $[-2, 1]$)
  nd(640, 325, 30, $[-1, 2]$)
  nd(968, 365, 34, $[1, oo]$)

  nd(68, 445, 34, $[-oo, -2]$)
  nd(408, 410, 30, $[-2, 0]$)
  nd(572, 410, 30, $[-1, 1]$)
  nd(742, 410, 30, $[0, 2]$)

  nd(330, 492, 30, $[-2, -1]$)
  nd(490, 492, 30, $[-1, 0]$)
  nd(650, 492, 30, $[0, 1]$)
  nd(810, 492, 30, $[1, 2]$)
})
