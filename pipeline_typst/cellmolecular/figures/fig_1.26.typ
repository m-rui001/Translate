// =====================================================================
// 图 1.26 —— 分离亚细胞组分的电镜与光镜照片（Electron and Light Micrographs of Isolated Subcellular Fractions）
// 原图：figures/fig_1.26.jpeg（1228×526）
// 1–7 为编号的七幅照片：1 细胞核/染色质，2 线粒体，3 溶酶体/过氧化物酶体，
// 4 质膜/内质网囊泡，5 叶绿体（唯一光镜下可见的绿色大颗粒），6 核糖体组分，
// 7 细胞骨架纤丝。照片均以灰阶纹理/色块示意近似，编号与底部说明文字保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1228
#let H = 526
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.39pt, lang: "zh", region: "cn")

#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1) * 43758.5453
  v - calc.floor(v)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 标题两行
  txt(614, 32, [……的电子显微照片和光学显微照片], size: 9.24pt, weight: "bold")
  txt(614, 62, [分离的亚细胞级分], size: 9.24pt, weight: "bold")

  // 七个子图区
  let xs = (10, 180, 350, 520, 690, 860, 1030)
  let pw = 165
  let y0 = 92
  let y1 = 398
  for i in range(7) {
    let x0 = xs.at(i)
    rect(x0, y0, x0 + pw, y1, fill: rgb("#8d8d8d"), stroke: st(rgb("#444444"), 0.8pt))
    txt(x0 + 15, y0 + 18, str(i + 1), size: 7.81pt, weight: "bold")
  }

  // ---- 1：细胞核/染色质（大圆轮廓 + 细颗粒） ----
  let x = xs.at(0)
  circle(x + 82, 250, 68, fill: rgb("#6a6a6a"), stroke: st(rgb("#3a3a3a"), 2pt))
  for j in range(6) {
    let q = ()
    for t in range(12) {
      q.push((x + 26 + t * 9, 200 + j * 16 + 10 * calc.sin(t * 0.8 + j)))
    }
    poly(q, stroke: st(rgb("#c8c8c8"), 1.1pt))
  }
  for i in range(90) {
    circle(x + 15 + rnd(i + 11) * 135, y0 + 10 + rnd(i + 91) * 285, 1.3, fill: rgb("#1e1e1e"))
  }

  // ---- 2：线粒体（多个深色短杆/椭圆，带内嵴横纹） ----
  x = xs.at(1)
  for (cx, cy, ang) in ((55, 70, 20), (105, 95, -30), (60, 135, 60), (112, 160, -10),
                        (45, 205, -40), (95, 232, 25), (56, 272, 10)) {
    let a = ang * 1deg
    let ca = calc.cos(a); let sa = calc.sin(a)
    let pts = ()
    for (dx, dy) in ((-22, -9), (22, -9), (28, 0), (22, 9), (-22, 9), (-28, 0)) {
      pts.push((x + cx + dx * ca - dy * sa, cy + y0 + dx * sa + dy * ca))
    }
    poly(pts, close: true, fill: rgb("#3c3c3c"), stroke: st(rgb("#1a1a1a"), 1pt))
    // 内嵴（横纹）
    for t in range(5) {
      ln((x + cx - 18 + t * 9, cy + y0 - 6), (x + cx - 14 + t * 9, cy + y0 + 6),
        stroke: st(rgb("#8a8a8a"), 1pt))
    }
  }
  for i in range(120) {
    circle(x + 8 + rnd(i + 20) * 150, y0 + 8 + rnd(i + 120) * 290, 1.2, fill: rgb("#d0d0d0"))
  }

  // ---- 3：溶酶体/过氧化物酶体（密集小圆泡，部分深染） ----
  x = xs.at(2)
  for i in range(70) {
    let cx = x + 18 + rnd(i + 40) * 130
    let cy = y0 + 25 + rnd(i + 140) * 250
    let r = 4 + rnd(i + 7) * 5
    circle(cx, cy, r, fill: if rnd(i + 3) > 0.55 { rgb("#2a2a2a") } else { rgb("#bdbdbd") },
      stroke: st(rgb("#4a4a4a"), 0.8pt))
  }

  // ---- 4：质膜/内质网囊泡（大空泡 + 细膜线） ----
  x = xs.at(3)
  for i in range(28) {
    let cx = x + 24 + rnd(i + 60) * 120
    let cy = y0 + 30 + rnd(i + 160) * 240
    let r = 8 + rnd(i + 9) * 12
    circle(cx, cy, r, fill: rgb("#c9c9c9"), stroke: st(rgb("#3a3a3a"), 1.6pt))
  }
  for i in range(50) {
    circle(x + 10 + rnd(i + 70) * 145, y0 + 10 + rnd(i + 170) * 290, 1.4, fill: rgb("#333333"))
  }

  // ---- 5：叶绿体（光镜下绿色/黄绿色大颗粒） ----
  x = xs.at(4)
  rect(x + 1, y0 + 1, x + pw - 1, y1 - 1, fill: rgb("#a8c26a"), stroke: none)
  for i in range(26) {
    let cx = x + 26 + rnd(i + 90) * 112
    let cy = y0 + 30 + rnd(i + 190) * 245
    let r = 7 + rnd(i + 12) * 7
    circle(cx, cy, r, fill: if rnd(i + 6) > 0.5 { rgb("#2f6a2a") } else { rgb("#d7d36a") },
      stroke: st(rgb("#3f5a20"), 1pt))
  }

  // ---- 6：核糖体组分（均匀细颗粒） ----
  x = xs.at(5)
  for i in range(360) {
    let cx = x + 8 + rnd(i + 100) * 150
    let cy = y0 + 10 + rnd(i + 200) * 290
    circle(cx, cy, 1.4 + rnd(i + 5) * 1.2, fill: rgb("#2c2c2c"))
  }

  // ---- 7：细胞骨架纤丝 ----
  x = xs.at(6)
  for j in range(18) {
    let q = ()
    for t in range(8) {
      q.push((x + 8 + t * 20, y0 + 30 + j * 15 + 14 * calc.sin(t * 0.7 + j * 0.5)))
    }
    poly(q, stroke: st(rgb("#e2e2e2"), 1.8pt))
  }

  // 底部说明（原图原文，含 "卖" 拼写）
  txt(614, 438, [与大多数其他细胞亚结构不同，叶绿体（\#5）很大（>5 mm）], size: 7.46pt, weight: "bold")
  txt(614, 480, [并且通过光学显微镜很容易看到。], size: 7.46pt, weight: "bold")
})
