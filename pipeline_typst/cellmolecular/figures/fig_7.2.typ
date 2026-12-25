// =====================================================================
// 图 7.2 —— 类囊体膜上的 ATP 合成酶（ATP synthase）
// 原图：figures/fig_7.2.png（410×588）
// 磷脂双分子层（绿色头部+尾部）中嵌入红色 ATP 合成酶，H+ 顺梯度穿过
// 驱动 ADP + Pi → ATP（基质 matrix 一侧）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 410
#let H = 588
#let k = kit(W, H, wcm: 9.0)
#let (P, rect, ellipse, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ellipse, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 9.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.98pt, lang: "zh", region: "cn")

#let ghead = rgb("#1a6a1a")
#let gtail = rgb("#3a8a3a")
#let redc = rgb("#e02020")
#let redd = rgb("#8a1010")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 磷脂双分子层（竖向、略有弯曲） ----------------
  for i in range(30) {
    let y = 8 + i * 19.5
    let dx = 7 * calc.sin(y / 40)
    let lx = 205 + dx
    let rx = 250 + dx
    // 尾部（向内两条短线）
    ln((lx + 8, y), (lx + 18, y - 3), stroke: st(gtail, 1.2pt))
    ln((lx + 8, y + 3), (lx + 18, y + 5), stroke: st(gtail, 1.2pt))
    ln((rx - 8, y), (rx - 18, y - 3), stroke: st(gtail, 1.2pt))
    ln((rx - 8, y + 3), (rx - 18, y + 5), stroke: st(gtail, 1.2pt))
    // 头部
    circle(lx, y, 8.5, fill: ghead, stroke: st(rgb("#0a4a0a"), 1pt))
    circle(rx, y, 8.5, fill: ghead, stroke: st(rgb("#0a4a0a"), 1pt))
    // 高光
    circle(lx - 2.5, y - 2.5, 2.2, fill: rgb("#5ab85a"))
    circle(rx - 2.5, y - 2.5, 2.2, fill: rgb("#5ab85a"))
  }

  // ---------------- ATP 合成酶（红色复合体） ----------------
  ellipse(178, 338, 22, 20, fill: redc, stroke: st(redd, 1pt))
  ellipse(205, 338, 20, 19, fill: redc, stroke: st(redd, 1pt))
  ellipse(230, 336, 18, 18, fill: redc, stroke: st(redd, 1pt))
  // 穿过膜的柄部
  rect(240, 326, 300, 350, fill: redc, stroke: st(redd, 1pt))
  // 右侧蓝色小段
  rect(300, 334, 312, 344, fill: rgb("#4a6ad8"), stroke: st(ink, 0.8pt))

  // ---------------- 标签 ----------------
  txt(105, 245, [ADP + Pi], size: 8.45pt, weight: "bold")
  txt(95, 360, [ATP], size: 8.45pt, weight: "bold")
  txt(55, 302, [H#super[+]], size: 8.45pt, weight: "bold")
  txt(120, 512, [基质], size: 9.94pt, weight: "bold")

  // H+（右侧）
  for (x, y) in ((340, 212), (385, 212), (340, 258), (332, 305), (390, 305)) {
    txt(x, y, [H#super[+]], size: 7.95pt, weight: "bold")
  }

  // ATP 合成酶红字与红箭头
  txt(165, 430, [ATP \合酶], size: 8.95pt, weight: "bold", fill: redc)
  arr((185, 410), (200, 365), col: redc, t: 3pt, scale: 0.6)

  // ---------------- 反应与 H+ 流向箭头 ----------------
  // ADP+Pi → 合成酶
  poly(((112, 258), (140, 285), (160, 312)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))
  // 合成酶 → ATP
  poly(((160, 345), (140, 355), (118, 358)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))
  // H+ 从左侧进入
  ln((70, 322), (150, 322), stroke: st(ink, 2.2pt),
     mark: (end: "stealth", scale: 0.5, fill: ink))
  // H+ 从右侧流出（向上弯）
  poly(((262, 318), (300, 300), (320, 280)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))
})
