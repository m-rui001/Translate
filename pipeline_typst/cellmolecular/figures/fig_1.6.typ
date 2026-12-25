// =====================================================================
// 图 1.6 —— 蓝细菌的羧酶体（Cyanobacterial Carboxysomes）
// 原图：figures/fig_1.6.jpeg（838×506）
// A：透射电镜照片，细长蓝细菌胞内沿长轴排列的深色多面体羧酶体（约 4 个）；
// B：高倍视野，胞内密集堆积的浅色多面体羧酶体。
// 说明：电镜照片用灰阶纹理 + 多面体示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 838
#let H = 506
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.52pt, lang: "zh", region: "cn")

#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1) * 43758.5453
  v - calc.floor(v)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(410, 38, [蓝细菌羧酶体], size: 5.86pt, weight: "bold")

  // ================= A：细长细胞，少量深色羧酶体 =================
  rect(12, 66, 334, 500, fill: rgb("#8f8f8f"), stroke: st(rgb("#333333"), 0.8pt))
  // 细胞轮廓：左下到右上的细长杆
  let cellA = ((52, 470), (70, 420), (210, 110), (250, 86), (290, 92), (305, 125),
               (190, 420), (130, 470), (80, 492))
  poly(cellA, close: true, fill: rgb("#5a5a5a"), stroke: st(rgb("#e8e8e8"), 2pt))
  // 胞内颗粒
  for i in range(240) {
    let x = 65 + rnd(i + 10) * 235
    let y = 90 + rnd(i + 50) * 395
    circle(x, y, 1 + rnd(i + 7) * 1.3, fill: rgb("#3c3c3c"))
  }
  // 深色多面体羧酶体（沿细胞长轴）
  for (cx, cy, r) in ((118, 384, 22), (158, 312, 22), (205, 246, 20), (246, 178, 19)) {
    let hex = ()
    for i in range(6) {
      let a = (i * 60 + 15) * 1deg
      hex.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    poly(hex, close: true, fill: rgb("#1a1a1a"), stroke: st(rgb("#0a0a0a"), 1.6pt))
    circle(cx - 3, cy - 3, r * 0.45, fill: rgb("#3a3a3a"))
  }
  // 四支指示箭头
  for (x0, y0, x1, y1) in ((32, 118, 232, 180), (32, 186, 190, 252),
                            (32, 252, 142, 318), (32, 320, 102, 390)) {
    arr((x0, y0), (x1, y1), col: rgb("#111111"), t: 1.8pt, scale: 0.42)
  }
  // A 标签（白底黑字）
  rect(14, 68, 94, 148, fill: white, stroke: none)
  txt(54, 108, [A], size: 7.81pt, weight: "bold")

  // ================= B：密集的羧酶体 =================
  rect(350, 66, 826, 500, fill: rgb("#b6b6b6"), stroke: st(rgb("#333333"), 0.8pt))
  // 背景胞质
  for i in range(300) {
    let x = 354 + rnd(i + 300) * 468
    let y = 70 + rnd(i + 400) * 426
    circle(x, y, 1.1 + rnd(i + 11) * 1.4, fill: rgb("#8a8a8a"))
  }
  // 密集多面体（六边形，浅灰内部 + 深边）
  let poly-pts = ()
  for j in range(8) {
    for i in range(7) {
      let cx = 392 + i * 62 + calc.rem(j, 2) * 30 + 8 * calc.sin(i * 1.3 + j)
      let cy = 122 + j * 50 + 8 * calc.cos(i * 0.9 + j * 1.4)
      let r = 20 + 5 * rnd(i * 10 + j + 50)
      let q = ()
      for t in range(6) {
        let a = (t * 60 + 18 * rnd(i + j * 3)) * 1deg
        q.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
      }
      poly(q, close: true, fill: rgb("#e4e4e4"), stroke: st(rgb("#5a5a5a"), 1.4pt))
      circle(cx - 2, cy - 2, r * 0.30, fill: rgb("#c8c8c8"))
    }
  }
  // B 标签
  rect(352, 68, 432, 148, fill: white, stroke: none)
  txt(392, 108, [B], size: 7.81pt, weight: "bold")
  // 比例尺
  ln((660, 477), (760, 477), stroke: st(rgb("#111111"), 4pt))
})
