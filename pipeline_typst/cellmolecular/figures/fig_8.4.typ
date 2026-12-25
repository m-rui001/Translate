// =====================================================================
// 图 8.4 —— Hershey & Chase 噬菌体侵染实验（32P 标记 DNA，35S 标记蛋白）
// 原图：figures/fig_8.4.png（1348×855）
// 两行平行实验：标记→感染→高速搅拌→离心→电镜观察放射性位置；
// 结论：DNA 含病毒基因（进入细胞沉淀），蛋白质留在上清。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1348
#let H = 855
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ellipse, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ellipse, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.4pt, lang: "zh", region: "cn")

#let oliv = rgb("#8a8a18")
#let redc = rgb("#e01010")

// 锥形瓶
#let flask(cx, y0) = {
  ellipse(cx, y0 + 8, 42, 11, fill: white, stroke: st(ink, 1.4pt))
  ln((cx - 25, y0 + 18), (cx - 32, y0 + 82), stroke: st(ink, 1.4pt))
  ln((cx + 25, y0 + 18), (cx + 32, y0 + 82), stroke: st(ink, 1.4pt))
  poly(((cx - 32, y0 + 82), (cx - 78, y0 + 200), (cx - 78, y0 + 210),
        (cx - 60, y0 + 225), (cx + 60, y0 + 225), (cx + 78, y0 + 210),
        (cx + 78, y0 + 200), (cx + 32, y0 + 82)), stroke: st(ink, 1.4pt), close: true)
  ellipse(cx, y0 + 202, 68, 15, fill: oliv, stroke: st(rgb("#5a5a10"), 1pt))
  ln((cx - 64, y0 + 200), (cx + 64, y0 + 200), stroke: st(rgb("#5a5a10"), 1.2pt))
  // 内部均匀橄榄色液体
  poly(((cx - 68, y0 + 202), (cx - 55, y0 + 225), (cx + 55, y0 + 225), (cx + 68, y0 + 202)),
       fill: oliv, stroke: none, close: true)
}

// 高速搅拌器（圆柱 + 底座）
#let blender(cx, y0) = {
  ellipse(cx, y0, 38, 10, fill: white, stroke: st(ink, 1.4pt))
  ln((cx - 38, y0), (cx - 38, y0 + 110), stroke: st(ink, 1.4pt))
  ln((cx + 38, y0), (cx + 38, y0 + 110), stroke: st(ink, 1.4pt))
  ellipse(cx, y0 + 110, 38, 10, fill: white, stroke: st(ink, 1.4pt))
  // 液体
  poly(((cx - 37, y0 + 55), (cx + 37, y0 + 55), (cx + 37, y0 + 108), (cx - 37, y0 + 108)),
       fill: oliv, stroke: none, close: true)
  ellipse(cx, y0 + 55, 37, 9, fill: oliv, stroke: st(rgb("#5a5a10"), 1pt))
  ellipse(cx, y0 + 108, 37, 9, fill: oliv, stroke: st(rgb("#5a5a10"), 1pt))
  // 底座
  poly(((cx - 48, y0 + 128), (cx + 48, y0 + 128), (cx + 68, y0 + 185), (cx - 68, y0 + 185)),
       stroke: st(ink, 1.4pt), close: true)
}

// 离心管
#let tube(cx, y0) = {
  ellipse(cx, y0, 11, 4, fill: white, stroke: st(ink, 1.2pt))
  ln((cx - 11, y0), (cx - 11, y0 + 100), stroke: st(ink, 1.2pt))
  ln((cx + 11, y0), (cx + 11, y0 + 100), stroke: st(ink, 1.2pt))
  ellipse(cx, y0 + 100, 11, 4, fill: white, stroke: st(ink, 1.2pt))
  poly(((cx - 10, y0 + 65), (cx + 10, y0 + 65), (cx + 10, y0 + 99), (cx - 10, y0 + 99)),
       fill: oliv, stroke: none, close: true)
  ellipse(cx, y0 + 65, 10, 3.5, fill: oliv, stroke: st(rgb("#5a5a10"), 0.8pt))
}

// 小噬菌体（简化）
#let miniphage(cx, cy, col: ink) = {
  ellipse(cx, cy - 8, 8, 10, fill: white, stroke: st(col, 1.4pt))
  ln((cx - 3, cy + 2), (cx - 6, cy + 14), stroke: st(col, 1.3pt))
  ln((cx + 3, cy + 2), (cx + 6, cy + 14), stroke: st(col, 1.3pt))
  ln((cx - 1, cy + 2), (cx - 2, cy + 12), stroke: st(col, 1.1pt))
}

// 小细菌（胶囊）
#let minicell(cx, cy, w, h, red) = {
  rect(cx - w / 2, cy - h / 2, cx + w / 2, cy + h / 2, fill: white, stroke: st(ink, 1.4pt), radius: 12pt)
  if red {
    curve(((cx - 10, cy - 4), (cx - 4, cy - 12), (cx + 8, cy - 6), (cx + 6, cy + 8),
           (cx - 6, cy + 8)), stroke: st(redc, 2pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(670, 28, [赫尔希-蔡斯实验], size: 9.92pt, weight: "bold")

  // ================= 上排：32P（DNA） =================
  draw.content(P(8, 128), anchor: "north-west", text(size: 7.81pt, weight: "bold")[
    #text(fill: redc)[#super[32]P]-labeled T2 \ bacteriophage \ + #text(style: "italic")[大肠杆菌] cells
  ])
  flask(285, 62)
  txt(285, 398, [培养\烧瓶], size: 8.42pt, weight: "bold")

  ln((385, 188), (615, 188), stroke: st(ink, 3.4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  // 孵育：细菌 + 噬菌体
  minicell(535, 245, 100, 42, true)
  miniphage(508, 208, col: redc)
  miniphage(535, 282, col: redc)
  txt(530, 385, [最短\培养\时间\（感染\所需）], size: 7.81pt, weight: "bold")

  blender(740, 100)
  txt(740, 330, [高速\搅拌器\（将噬菌体从\细胞上洗脱）], size: 7.81pt, weight: "bold")
  ln((790, 188), (860, 188), stroke: st(ink, 3.4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  tube(922, 170)
  txt(925, 335, [离心\分离\噬菌体外壳与\细胞], size: 7.81pt, weight: "bold")

  // 分支：上清（噬菌体衣壳） vs 沉淀（细胞）
  ln((945, 240), (1005, 135), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.65, fill: ink))
  ln((945, 265), (1005, 310), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.65, fill: ink))
  // 上清：噬菌体外壳
  miniphage(1055, 110, col: ink)
  miniphage(1125, 100, col: ink)
  miniphage(1185, 105, col: ink)
  miniphage(1210, 155, col: ink)
  minicell(1160, 285, 90, 40, true)
  minicell(1105, 330, 90, 40, true)
  draw.content(P(1000, 165), anchor: "north-west", text(size: 8.12pt, weight: "bold")[
    #text(fill: redc)[放射性DNA] is \ in pelleted cells
  ])
  txt(1070, 420, [在电子显微镜下观察], size: 8.42pt, weight: "bold")

  // ================= 下排：35S（蛋白） =================
  draw.content(P(8, 560), anchor: "north-west", text(size: 7.81pt, weight: "bold")[
    #text(fill: redc)[#super[35]S]-labeled T2 \ bacteriophage \ + #text(style: "italic")[大肠杆菌] cells
  ])
  flask(285, 495)
  ln((385, 635), (615, 635), stroke: st(ink, 3.4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  minicell(535, 692, 100, 42, false)
  miniphage(508, 655, col: ink)
  miniphage(535, 728, col: ink)

  blender(720, 545)
  ln((790, 635), (860, 635), stroke: st(ink, 3.4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  tube(922, 615)

  // 分支
  ln((945, 685), (1005, 590), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.65, fill: ink))
  ln((945, 710), (1005, 760), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.65, fill: ink))
  // 上清：红色蛋白衣壳
  miniphage(1055, 555, col: redc)
  miniphage(1120, 545, col: redc)
  miniphage(1170, 560, col: redc)
  miniphage(1075, 605, col: redc)
  // 沉淀：细胞（无放射）
  minicell(1160, 715, 90, 40, false)
  minicell(1100, 765, 90, 40, false)
  draw.content(P(1000, 630), anchor: "north-west", text(size: 8.12pt, weight: "bold")[
    #text(fill: redc)[放射性蛋白质] \ are in pelleted cells
  ])

  // ---------------- 底部结论 ----------------
  draw.content(P(674, 795), anchor: "center", text(size: 8.42pt, weight: "bold")[
    Pelleted cells were indeed infected; when cultured for more time, they \ lyse, releasing new phage. Conclusion: DNA contains viral genes.
  ])
})
