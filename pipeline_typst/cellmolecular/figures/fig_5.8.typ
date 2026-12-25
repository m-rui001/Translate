// =====================================================================
// 图 5.8 —— 不同底物浓度下产物 [P] 随时间的变化曲线
// 原图：figures/fig_5.8.png（820×588）
// 四条实验曲线：[S] = 8×10^-5, 4×10^-5, 2×10^-5, 10^-5 M。
// 坐标与数据点按原图像素逐点量取（蓝色圆点为实测点）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 820
#let H = 588
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, poly, txt, u) = (k.P, k.rect, k.circle, k.ln, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.49pt, lang: "zh", region: "cn")

#let dotc = rgb("#4a5ad8")
#let dotd = rgb("#1a2a7a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(410, 22, [酶催化反应速率图], size: 7.42pt, weight: "bold")
  txt(410, 55, [在不同的底物 (S) 浓度下], size: 7.42pt, weight: "bold")

  // ---------------- 坐标轴 ----------------
  ln((60, 82), (60, 482), stroke: st(ink, 1.2pt))
  ln((60, 482), (650, 482), stroke: st(ink, 1.2pt))
  txt(25, 312, [[P]], size: 10.48pt, weight: "bold")
  txt(360, 545, [时间（秒）], size: 10.48pt, weight: "bold")
  // 刻度
  ln((320, 482), (320, 492), stroke: st(ink, 1.2pt))
  txt(320, 512, [60], size: 9.61pt, weight: "bold")
  ln((570, 482), (570, 492), stroke: st(ink, 1.2pt))
  txt(570, 512, [120], size: 9.61pt, weight: "bold")

  // ---------------- 数据曲线 ----------------
  // 每条曲线：原点 + 逐点（px）
  let c1 = ((60, 482), (100, 470), (108, 430), (115, 395), (130, 355), (152, 330),
            (172, 300), (180, 262), (210, 240), (280, 220), (345, 208), (520, 168),
            (572, 160), (680, 146))
  let c2 = ((60, 482), (100, 470), (108, 435), (116, 402), (132, 372), (153, 343),
            (174, 312), (182, 288), (212, 268), (280, 242), (345, 226), (520, 182),
            (572, 172), (680, 158))
  let c3 = ((60, 482), (95, 452), (106, 435), (130, 425), (152, 420), (175, 414),
            (215, 400), (280, 382), (345, 358), (520, 333), (680, 305))
  let c4 = ((60, 482), (92, 460), (106, 452), (130, 445), (152, 442), (175, 438),
            (215, 435), (280, 432), (345, 428), (520, 425), (680, 420))

  for (i, pts) in (c1, c2, c3, c4).enumerate() {
    poly(pts, stroke: st(ink, 0.9pt))
    for p in pts.slice(1) {
      circle(p.at(0), p.at(1), 6, fill: dotc, stroke: st(dotd, 0.8pt))
    }
  }

  // ---------------- 右侧浓度标注 ----------------
  let lab(x, y, s) = draw.content(P(x, y), anchor: "west", text(size: 9.17pt, weight: "bold")[
    [S] = #box[#s]
  ])
  // 上标 -5 形式
  txt(600, 138, [[S] = 8 X 10#super[−5] M], size: 8.73pt, weight: "bold", anchor: "west")
  txt(600, 168, [[S] = 4 X 10#super[−5] M], size: 8.73pt, weight: "bold", anchor: "west")
  txt(600, 312, [[S] = 2 X 10#super[−5] M], size: 8.73pt, weight: "bold", anchor: "west")
  txt(600, 438, [[S] = 10#super[−5] M], size: 8.73pt, weight: "bold", anchor: "west")
})
