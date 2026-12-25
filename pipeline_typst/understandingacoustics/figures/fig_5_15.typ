// =====================================================================
// 图 5.15 —— 磁致伸缩应变测量装置示意（示波器 + 双线圈 + 试件）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_15.png（529×313 px）
// 上方示波器有 Ch2、Ch1、Source 三个接口；下方为左、右两段圆筒与中间试件，
// 标注 O、Δl、E,χ,S、L-Δl，两侧磁场方向 B。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 529
#let Hp = 313
#let Wc = 11.5
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(15)
#let st = 1.6pt + ink
#let thin = 1.1pt + ink
#let dash = (paint: ink, thickness: 1.5pt, dash: (5pt, 3pt))

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ---------- 示波器 ----------
  draw.rect(P(176, 4), P(318, 106), stroke: 2.0pt + ink, fill: white)
  draw.rect(P(190, 16), P(297, 81), stroke: 1.5pt + ink, fill: white)
  for kx in (203, 232, 296) {
    draw.circle(P(kx, 101), radius: 5 * u * 1cm, stroke: thin, fill: white)
  }
  draw.content(P(204, 122), anchor: "west", text(size: 10pt)[通道 2])
  draw.content(P(242, 122), anchor: "west", text(size: 10pt)[通道 1])
  draw.content(P(304, 122), anchor: "west", text(size: 10pt)[信号源])

  // ---------- 连接导线 ----------
  // Ch2 → 左线圈
  draw.line(P(196, 106), P(196, 136), P(128, 136), P(128, 204), stroke: thin)
  // Ch1 → Source 线
  draw.line(P(232, 106), P(232, 136), P(296, 136), stroke: thin)
  // Source → 右线圈
  draw.line(P(296, 106), P(296, 136), P(420, 136), P(420, 204), stroke: thin)

  // ---------- 试件（左右两段圆筒 + 中间细杆） ----------
  // 中间细杆外轮廓
  draw.line(P(128, 204), P(422, 204), stroke: st)
  draw.line(P(128, 290), P(422, 290), stroke: st)
  // 左段圆筒
  draw.line(P(28, 210), P(128, 204), stroke: st)
  draw.line(P(28, 286), P(128, 290), stroke: st)
  // 左端面椭圆（近似弧）
  let arcpts(cx, cy, rx, ry, a0, a1, n) = {
    let arr = ()
    for i in range(0, n + 1) {
      let a = a0 + (a1 - a0) * i / n
      arr.push(P(cx - rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    arr
  }
  draw.line(..arcpts(34, 248, 16, 38, -calc.pi / 2, calc.pi / 2, 16), stroke: st)
  draw.line(..arcpts(34, 248, 16, 38, calc.pi / 2, 3 * calc.pi / 2, 16), stroke: st)
  // 左段右肩部
  draw.line(..arcpts(128, 247, 12, 43, -calc.pi / 2, calc.pi / 2, 12), stroke: st)
  // 右段圆筒
  draw.line(P(422, 204), P(508, 210), stroke: st)
  draw.line(P(422, 290), P(508, 286), stroke: st)
  draw.line(..arcpts(422, 247, 12, 43, calc.pi / 2, 3 * calc.pi / 2, 12), stroke: st)
  draw.line(..arcpts(508, 248, 16, 38, -calc.pi / 2, calc.pi / 2, 16), stroke: st)
  draw.line(..arcpts(508, 248, 16, 38, calc.pi / 2, 3 * calc.pi / 2, 16), stroke: st)

  // ---------- 线圈（虚线） ----------
  // 左段内部虚线绕组
  draw.line(P(34, 214), P(90, 214), P(126, 204), stroke: dash)
  // 右段内部虚线绕组
  draw.line(P(426, 204), P(468, 214), P(500, 230), stroke: dash)
  draw.line(P(500, 266), P(468, 272), P(426, 276), stroke: dash)

  // ---------- 磁场方向 B 及箭头 ----------
  draw.content(P(30, 157), anchor: "center", text(size: 11pt, weight: "bold")[B])
  draw.line(P(55, 192), P(7, 164), stroke: thin, mark: (end: "stealth", scale: 0.55))
  draw.line(P(88, 198), P(48, 168), stroke: thin, mark: (end: "stealth", scale: 0.55))
  draw.content(P(430, 157), anchor: "center", text(size: 11pt, weight: "bold")[B])
  draw.line(P(445, 196), P(393, 166), stroke: thin, mark: (end: "stealth", scale: 0.55))
  draw.line(P(478, 192), P(432, 164), stroke: thin, mark: (end: "stealth", scale: 0.55))

  // ---------- 杆内标注 ----------
  draw.content(P(101, 278), anchor: "center", text(size: 11pt, style: "italic")[O])
  draw.content(P(142, 278), anchor: "center", text(size: 10.5pt)[Δl])
  draw.content(P(280, 252), anchor: "center", text(size: 12pt)[E, χ, S])
  draw.content(P(419, 279), anchor: "center", text(size: 10.5pt)[L − Δl])

  // 底部斜线（剖面/引线痕迹）
  draw.line(P(58, 290), P(72, 310), stroke: 0.9pt + ink)
  draw.line(P(100, 290), P(116, 312), stroke: 0.9pt + ink)
  draw.line(P(128, 290), P(140, 312), stroke: 0.9pt + ink)
  draw.line(P(440, 290), P(432, 312), stroke: 0.9pt + ink)
  draw.line(P(478, 290), P(492, 312), stroke: 0.9pt + ink)
  draw.line(P(500, 290), P(512, 312), stroke: 0.9pt + ink)
})
