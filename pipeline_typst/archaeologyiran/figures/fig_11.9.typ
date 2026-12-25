// =====================================================================
// 图 11.9 —— Jafar Abad 与 Tu Ali Sofla：欧亚风格马嚼子与龟甲发声盒
// 原图：figures/fig_11.9.jpg（1093×282）
// 说明：三幅照片的矢量示意：
//   左、中：两副马嚼子（青铜衔环/连杆 + 骨制颊片，颊片上有穿孔与
//           刻划纹带），各从两个角度展示；下方各带小比例尺。
//   右：龟甲骨壳发声盒（带裂纹的褐色龟壳）与旁侧骨柄小件，
//       右下为 0–4 的比例尺。照片以平涂色块 + 线条示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1093
#let H = 282
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.0pt, lang: "zh", region: "cn")

#let ink = rgb("#2a2620")
#let bone = rgb("#e3d3ae")
#let bone-d = rgb("#c9b384")
#let bronze = rgb("#5c7a6b")
#let bronze-d = rgb("#3f5a4f")
#let shell = rgb("#b08a5f")
#let shell-d = rgb("#8a6a44")

// 骨制颊片：略带弧度的长条，带穿孔与刻划纹带
#let cheekpiece(cx, cy, w, h, tilt: 0deg, seed: 1) = {
  let a = tilt
  // 以 (cx,cy) 为中心、长轴竖直的圆角长条（用多边形近似）
  let pts = ()
  let n = 10
  // 左侧边（从下到上）
  for i in range(n + 1) {
    let t = i / n
    let yy = cy - h / 2 + h * t
    let xx = cx - w / 2 + 2 * calc.sin(t * 3.1 + seed)
    pts.push(P(xx, yy))
  }
  // 顶端圆角
  for i in range(1, 5) {
    let t = i / 4
    pts.push(P(cx - w / 2 + w * t, cy - h / 2 - 4 * calc.sin(t * calc.pi)))
  }
  // 右侧边（从上到下）
  for i in range(n + 1) {
    let t = 1 - i / n
    let yy = cy - h / 2 + h * t
    let xx = cx + w / 2 - 2 * calc.sin(t * 3.1 + seed)
    pts.push(P(xx, yy))
  }
  // 底端圆角
  for i in range(1, 4) {
    let t = i / 4
    pts.push(P(cx + w / 2 - w * t, cy + h / 2 + 4 * calc.sin(t * calc.pi)))
  }
  draw.line(..pts, close: true, fill: bone, stroke: (paint: ink, thickness: 0.6pt))
  // 侧缘阴影
  draw.line(P(cx + w / 2 - 1, cy - h / 2 + 8), P(cx + w / 2 - 1, cy + h / 2 - 8), stroke: (paint: bone-d, thickness: 1.6pt))
  // 穿孔（黑色椭圆）
  for (fy, fx) in ((0.18, 0.1), (0.52, -0.15), (0.82, 0.15)) {
    draw.circle(P(cx + fx * w, cy - h / 2 + h * fy), radius: 3.2 * u, fill: rgb("#3a3a3a"), stroke: (paint: ink, thickness: 0.4pt))
  }
  // 刻划纹带（人字/斜线）
  for (fy, kind) in ((0.30, 0), (0.64, 0), (0.90, 0)) {
    let y0 = cy - h / 2 + h * fy
    draw.line(P(cx - w / 2 + 3, y0 - 5), P(cx + w / 2 - 3, y0 - 5), stroke: (paint: ink, thickness: 0.5pt))
    draw.line(P(cx - w / 2 + 3, y0 + 5), P(cx + w / 2 - 3, y0 + 5), stroke: (paint: ink, thickness: 0.5pt))
    for k in range(5) {
      let xx = cx - w / 2 + 5 + k * (w - 10) / 4
      draw.line(P(xx - 4, y0 - 4), P(xx + 4, y0 + 4), stroke: (paint: ink, thickness: 0.45pt))
      draw.line(P(xx - 4, y0 + 4), P(xx + 4, y0 - 4), stroke: (paint: ink, thickness: 0.45pt))
    }
  }
}

// 青铜环
#let ring(cx, cy, r, thick: 5.5pt) = {
  draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: (paint: bronze-d, thickness: thick))
  draw.circle(P(cx, cy), radius: (r - 1.4 * thick / 1pt) * u, fill: none, stroke: (paint: bronze, thickness: thick * 0.55))
}

// 青铜连杆（带弯钩）
#let link(x0, y0, x1, y1, x2: none, y2: none) = {
  if x2 == none {
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: bronze-d, thickness: 4.2pt))
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: bronze, thickness: 1.8pt))
  } else {
    draw.line(P(x0, y0), P((x0 + x1) / 2, (y0 + y1) / 2 + 6), P(x1, y1), stroke: (paint: bronze-d, thickness: 4.2pt))
    draw.line(P(x0, y0), P((x0 + x1) / 2, (y0 + y1) / 2 + 6), P(x1, y1), stroke: (paint: bronze, thickness: 1.8pt))
  }
}

// 小比例尺（黑白段，无字）
#let sbar(x, y, w: 30, seg: 6) = {
  let n = int(w / seg)
  for i in range(n) {
    draw.rect(P(x + i * seg, y), P(x + (i + 1) * seg, y + 3), fill: if calc.rem(i, 2) == 0 { ink } else { white }, stroke: (paint: ink, thickness: 0.35pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三个照片分区的浅灰背景
  draw.rect(P(0, 0), P(388, 282), fill: rgb("#fafaf8"), stroke: none)
  draw.rect(P(392, 0), P(662, 282), fill: rgb("#fafaf8"), stroke: none)
  draw.rect(P(666, 0), P(1093, 282), fill: rgb("#f1efe9"), stroke: none)

  // ================= 左图：马嚼子视角 1 =================
  cheekpiece(112, 140, 26, 230, tilt: 2deg, seed: 1)
  cheekpiece(268, 138, 26, 230, tilt: -2deg, seed: 3)
  // 青铜环与连杆
  ring(46, 172, 26)
  ring(338, 158, 26)
  ring(150, 196, 12, thick: 3.6pt)
  ring(208, 198, 11, thick: 3.4pt)
  link(72, 176, 130, 190)
  link(166, 196, 190, 198)
  link(218, 196, 315, 168)
  // 小比例尺
  sbar(186, 262, w: 32, seg: 6)

  // ================= 中图：马嚼子视角 2 =================
  cheekpiece(470, 140, 24, 226, tilt: -1deg, seed: 5)
  cheekpiece(606, 138, 24, 226, tilt: 1deg, seed: 7)
  ring(414, 170, 25)
  ring(656, 172, 25)
  ring(572, 162, 12, thick: 3.6pt)
  link(440, 168, 455, 175, x2: 545, y2: 186)
  // 中间的弯折连杆
  draw.line(P(545, 184), P(575, 150), P(600, 190), P(632, 176), stroke: (paint: bronze-d, thickness: 4.0pt))
  draw.line(P(545, 184), P(575, 150), P(600, 190), P(632, 176), stroke: (paint: bronze, thickness: 1.6pt))
  sbar(480, 264, w: 32, seg: 6)

  // ================= 右图：龟甲发声盒 =================
  // 龟壳主体（不规则多边形，褐色）
  let shard = (
    (880, 52), (920, 40), (960, 46), (1000, 42), (1034, 60), (1056, 88),
    (1070, 120), (1068, 160), (1050, 190), (1014, 208), (970, 212),
    (922, 204), (886, 190), (866, 168), (858, 140), (866, 108), (870, 78),
  )
  draw.line(..shard.map(p => P(p.at(0), p.at(1))), close: true, fill: shell, stroke: (paint: shell-d, thickness: 0.9pt))
  // 壳面分区裂纹（多条折线）
  let cracks = (
    ((900, 60), (916, 96), (900, 130), (918, 170), (912, 198)),
    ((944, 52), (936, 90), (954, 124), (942, 166), (956, 204)),
    ((990, 48), (980, 88), (996, 118), (986, 150), (1000, 192)),
    ((1022, 58), (1016, 92), (1036, 124), (1028, 158), (1046, 182)),
    ((878, 92), (910, 100), (944, 92), (980, 102), (1014, 96), (1050, 108)),
    ((870, 136), (900, 132), (934, 140), (972, 134), (1010, 142), (1052, 138)),
    ((884, 180), (920, 174), (958, 182), (996, 176), (1032, 182)),
  )
  for c in cracks {
    draw.line(..c.map(p => P(p.at(0), p.at(1))), stroke: (paint: shell-d, thickness: 0.9pt))
  }
  // 深色小缺口（孔洞）
  draw.line(P(978, 142), P(990, 144), P(992, 152), P(980, 152), close: true, fill: rgb("#3a2a1a"), stroke: none)
  draw.line(P(1018, 150), P(1028, 148), P(1030, 158), P(1020, 160), close: true, fill: rgb("#3a2a1a"), stroke: none)
  // 壳面浅色高光块
  draw.line(P(930, 70), P(968, 62), P(976, 92), P(938, 100), close: true, fill: rgb("#c9a578"), stroke: none)
  draw.line(P(920, 166), P(958, 160), P(962, 196), P(924, 192), close: true, fill: rgb("#c9a578"), stroke: none)
  // 旁侧骨柄小件（带弯折的骨片）
  draw.line(P(824, 112), P(840, 108), P(846, 130), P(852, 152), P(844, 166), P(832, 160), P(836, 140), P(826, 132), close: true, fill: bone, stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(834, 124), P(840, 150), stroke: (paint: ink, thickness: 0.45pt))
  draw.rect(P(840, 156), P(866, 168), fill: bone, stroke: (paint: ink, thickness: 0.6pt))

  // 比例尺 0–4（黑白段）
  let sx = 874
  let sy = 248
  let seg = 33
  for i in range(4) {
    draw.rect(P(sx + i * seg, sy), P(sx + (i + 1) * seg, sy + 5), fill: if calc.rem(i, 2) == 0 { ink } else { white }, stroke: (paint: ink, thickness: 0.5pt))
  }
  for i in range(5) {
    draw.content(P(sx + i * seg, sy + 16), text(size: 7.0pt)[#i], anchor: "center")
  }
})
