// 图 1.30 —— 树突状细胞吞噬细菌、加工抗原并经 MHC II 呈递（中文三栏重绘）
// ① 吞噬 → ② 消化与加工 → ③ 呈递与识别
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1050
#let H = 540
#let wcm = 15
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#263845")
#let slate = rgb("#6f8494")
#let line-c = rgb("#d7e4ea")
#let panel-bg = rgb("#f8fbfc")
#let accent = rgb("#c9702f")
#let cell = rgb("#f5df9f")
#let cell-d = rgb("#c59b45")
#let nuc = rgb("#efcf80")
#let bact = rgb("#c9a778")
#let bact-d = rgb("#80633d")
#let red = rgb("#d94a3a")
#let red-d = rgb("#91291f")
#let pink = rgb("#f2c4da")
#let pink-d = rgb("#ae7498")
#let green = rgb("#74b98a")
#let green-d = rgb("#37764f")
#let tcell = rgb("#eadcf1")
#let tcell-d = rgb("#9a7aad")
#let tnuc = rgb("#cbb0db")
#let blue = rgb("#3f7fa3")

#let smooth(pts, close: false, fill: none, stroke: none) = {
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), close: close, fill: fill, stroke: stroke)
}
#let lbl(x, y, s, anchor: "center", size: 9.6pt, fill: ink, weight: "bold") = {
  draw.content(P(x, y), anchor: anchor, text(size: size, weight: weight, fill: fill)[#s])
}
#let leader(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: slate.transparentize(20%), thickness: 0.9pt))
}
#let flow(x1, y1, x2, y2, col: rgb("#3a4d5a"), th: 3.2pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: th),
    mark: (end: "stealth", scale: 0.62, fill: col))
}

// 树突状细胞：柔和的分叶状胞体 + 细胞核
#let dendritic(cx, cy, r) = {
  let pts = range(56).map(i => {
    let a = i / 56 * 2 * calc.pi
    let rr = r * (1 + 0.075 * calc.sin(7 * a + 0.4) + 0.03 * calc.cos(11 * a))
    (cx + rr * calc.cos(a), cy + rr * 0.94 * calc.sin(a))
  })
  smooth(pts, close: true, fill: cell, stroke: (paint: cell-d, thickness: 2pt))
  let npts = range(36).map(i => {
    let a = i / 36 * 2 * calc.pi
    (cx - r * 0.08 + r * 0.52 * calc.cos(a), cy + r * 0.02 + r * 0.46 * calc.sin(a))
  })
  smooth(npts, close: true, fill: nuc, stroke: none)
}

// 细菌：棕色杆状，表面带红色抗原小球
#let bacterium(cx, cy, ang, len: 46, t: 3.4pt, dots: true) = {
  let dx = calc.cos(ang) * len / 2
  let dy = calc.sin(ang) * len / 2
  draw.line(P(cx - dx, cy - dy), P(cx + dx, cy + dy),
    stroke: (paint: bact-d, thickness: 1.6 * t, cap: "round"))
  draw.line(P(cx - dx, cy - dy), P(cx + dx, cy + dy),
    stroke: (paint: bact, thickness: t, cap: "round"))
  if dots {
    let px = -calc.sin(ang)
    let py = calc.cos(ang)
    for s in (-0.28, 0.02, 0.3) {
      let x = cx + calc.cos(ang) * len * s + px * len * 0.12
      let y = cy + calc.sin(ang) * len * s + py * len * 0.12
      draw.circle(P(x, y), radius: 2.5 * u, fill: red, stroke: (paint: red-d, thickness: 0.6pt))
    }
  }
}

#let heading(cx, n, title) = {
  let y = 44
  draw.circle(P(cx - 64, y), radius: 14 * u, fill: accent, stroke: none)
  draw.content(P(cx - 64, y), anchor: "center", text(size: 10pt, weight: "bold", fill: white)[#n])
  draw.content(P(cx - 42, y), anchor: "west", text(size: 12pt, weight: "bold", fill: ink)[#title])
}

#let panel(x1, x2) = {
  draw.rect(P(x1, 14), P(x2, 526), radius: 0.34, fill: panel-bg, stroke: (paint: line-c, thickness: 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= ① 吞噬 =================
  panel(10, 345)
  heading(177.5, "1", [吞噬])
  dendritic(180, 225, 95)

  // 胞外细菌与入胞箭头
  bacterium(290, 145, 3.55rad, len: 50, t: 3.7pt)
  flow(268, 168, 236, 202)
  // 吞噬体
  draw.circle(P(218, 225), radius: 37 * u, fill: rgb("#f0e4cf"), stroke: (paint: rgb("#a58e6c"), thickness: 1.9pt))
  bacterium(207, 218, 0.5rad, len: 26, t: 2.4pt)
  bacterium(231, 233, -0.25rad, len: 26, t: 2.4pt)
  draw.circle(P(214, 240), radius: 2.8 * u, fill: red, stroke: none)
  draw.circle(P(229, 212), radius: 2.6 * u, fill: red, stroke: none)

  lbl(142, 100, [树突状细胞])
  leader(152, 112, 160, 132)
  lbl(304, 94, [细菌])
  leader(302, 106, 296, 124)
  lbl(282, 350, [吞噬体])
  leader(266, 338, 238, 262)

  draw.content(P(177.5, 445), anchor: "center", text(size: 9.4pt, fill: ink)[细菌被树突状细胞吞噬，])
  draw.content(P(177.5, 473), anchor: "center", text(size: 9.4pt, fill: ink)[包裹在吞噬体中。])

  // ================= ② 消化与加工 =================
  panel(360, 690)
  heading(525, "2", [消化与加工])
  dendritic(525, 220, 95)

  // 吞噬溶酶体（含细菌碎片与酶）
  draw.circle(P(535, 220), radius: 55 * u, fill: rgb("#f0e4cf"), stroke: (paint: rgb("#a58e6c"), thickness: 2pt))
  // 细菌碎片
  for (x, y, a, ln) in ((515, 205, 0.4rad, 20), (550, 210, -0.5rad, 18), (530, 240, 0.2rad, 16),
                        (553, 238, 0.9rad, 14), (512, 232, -0.2rad, 15)) {
    draw.line(P(x - calc.cos(a) * ln / 2, y - calc.sin(a) * ln / 2),
      P(x + calc.cos(a) * ln / 2, y + calc.sin(a) * ln / 2),
      stroke: (paint: bact-d, thickness: 4.4pt, cap: "round"))
    draw.line(P(x - calc.cos(a) * ln / 2, y - calc.sin(a) * ln / 2),
      P(x + calc.cos(a) * ln / 2, y + calc.sin(a) * ln / 2),
      stroke: (paint: bact, thickness: 2.6pt, cap: "round"))
  }
  // 释放的抗原表位（红色小点）与酶（粉色小点）
  for (x, y) in ((502, 212), (524, 222), (540, 200), (542, 250), (508, 245), (528, 260)) {
    draw.circle(P(x, y), radius: 2.8 * u, fill: red, stroke: none)
  }
  for (x, y) in ((520, 216), (538, 230), (548, 218), (522, 236)) {
    draw.circle(P(x, y), radius: 2.2 * u, fill: pink-d.transparentize(20%), stroke: none)
  }

  // 溶酶体与融合箭头
  draw.circle(P(452, 172), radius: 21 * u, fill: pink, stroke: (paint: pink-d, thickness: 1.8pt))
  for (x, y) in ((444, 164), (459, 166), (446, 180), (460, 180), (452, 172)) {
    draw.circle(P(x, y), radius: 3.2 * u, fill: pink-d.transparentize(10%), stroke: none)
  }
  flow(468, 184, 500, 204, th: 2.8pt)
  draw.circle(P(458, 276), radius: 17 * u, fill: pink, stroke: (paint: pink-d, thickness: 1.8pt))
  for (x, y) in ((452, 270), (463, 274), (455, 283)) {
    draw.circle(P(x, y), radius: 3 * u, fill: pink-d.transparentize(10%), stroke: none)
  }
  flow(472, 265, 500, 240, th: 2.8pt)

  lbl(412, 112, [溶酶体])
  leader(422, 123, 446, 154)
  lbl(628, 118, [抗原表位])
  leader(610, 130, 560, 196)
  lbl(540, 352, [吞噬溶酶体])
  leader(540, 340, 535, 278)

  draw.content(P(525, 445), anchor: "center", text(size: 9.4pt, fill: ink)[溶酶体与吞噬体融合，形成])
  draw.content(P(525, 473), anchor: "center", text(size: 9.4pt, fill: ink)[吞噬溶酶体，酶降解细菌])
  draw.content(P(525, 501), anchor: "center", text(size: 9.4pt, fill: ink)[并加工抗原。])

  // ================= ③ 呈递与识别 =================
  panel(705, 1035)
  heading(870, "3", [呈递与识别])
  dendritic(800, 240, 88)

  // 树突状细胞表面的 MHC II 与抗原表位
  draw.rect(P(873, 243), P(891, 271), radius: 0.12, fill: green, stroke: (paint: green-d, thickness: 1.6pt))
  draw.line(P(882, 271), P(878, 283), stroke: (paint: green-d, thickness: 3.4pt))
  draw.circle(P(898, 257), radius: 6.8 * u, fill: red, stroke: (paint: red-d, thickness: 1.1pt))

  // T 细胞与 TCR
  draw.circle(P(970, 240), radius: 55 * u, fill: tcell, stroke: (paint: tcell-d, thickness: 2pt))
  draw.circle(P(975, 246), radius: 30 * u, fill: tnuc, stroke: none)
  draw.line(P(920, 257), P(910, 257), stroke: (paint: blue, thickness: 4.2pt, cap: "round"))
  draw.line(P(910, 257), P(903, 249), stroke: (paint: blue, thickness: 4.2pt, cap: "round"))
  draw.line(P(910, 257), P(903, 265), stroke: (paint: blue, thickness: 4.2pt, cap: "round"))

  lbl(970, 135, [T 细胞])
  leader(970, 148, 970, 185)
  lbl(830, 150, [抗原表位])
  leader(850, 163, 893, 247)
  lbl(770, 372, [树突状细胞])
  leader(805, 359, 805, 332)
  lbl(910, 372, [MHC II])
  leader(904, 359, 887, 275)
  lbl(1000, 342, [TCR], anchor: "east")
  leader(955, 330, 920, 273)

  draw.content(P(870, 445), anchor: "center", text(size: 9.2pt, fill: ink)[抗原表位与 MHC II 结合，])
  draw.content(P(870, 473), anchor: "center", text(size: 9.2pt, fill: ink)[呈递到细胞表面；T 细胞])
  draw.content(P(870, 501), anchor: "center", text(size: 9.2pt, fill: ink)[通过 TCR 识别并被激活。])
})
