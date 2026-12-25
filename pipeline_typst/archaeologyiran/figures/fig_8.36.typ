// =====================================================================
// 图 8.36 —— 青铜工具与器饰照片（灰阶矢量示意）
// 原图：figures/fig_8.36.jpg（565×495）
// 说明：上排自左向右：宽扁石/铜斧、细长凿、长柄勺形器、两件带柄柳叶形
//       刀/矛头（共 5 件长形器）；左下为叠置的环形铜箍（多圈螺旋带），
//       中下为带环的细针/钩；右下附 0–5 cm 比例尺。以灰阶金属质感、
//       斑点锈蚀与高光/阴影线表现，无其他文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 565
#let H = 495
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let ink = rgb("#1e1e1e")
#let mt = rgb("#8e8e8c")
#let mtd = rgb("#5a5a58")
#let mtl = rgb("#c2c2c0")
#let ln = (paint: rgb("#3a3a38"), thickness: 0.6pt)

// 金属表面：灰底 + 高光 + 暗边 + 锈蚀斑（点）
#let metal(pts, n: 40) = {
  let xs = pts.map(p => p.at(0))
  let ys = pts.map(p => p.at(1))
  let x0 = calc.min(..xs)
  let x1 = calc.max(..xs)
  let y0 = calc.min(..ys)
  let y1 = calc.max(..ys)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: mt, stroke: ln)
  // 左上高光（细长条）
  let hi = ()
  for k in range(pts.len()) {
    if k < pts.len() / 2 {
      hi.push((x0 + (pts.at(k).at(0) - x0) * 0.75 + 4, y0 + (pts.at(k).at(1) - y0) * 0.8 + 2))
    }
  }
  // 右暗边
  draw.line(P(x1 - 4, y0 + 4), P(x1 - 2, y1 - 4), stroke: (paint: mtd, thickness: 2.4pt))
  // 斑点（锈蚀/坑）
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + 0.13)
    let fy = calc.fract(i * 0.7548776 + 0.37)
    draw.circle(P(x0 + (x1 - x0) * fx, y0 + (y1 - y0) * fy), radius: (0.8 + 1.3 * calc.fract(i * 0.41)) * u,
      fill: if calc.even(i) { mtd } else { mtl }, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 1：宽扁斧（左上） =================
  metal(((18, 24), (52, 16), (100, 14), (116, 20), (120, 120), (108, 168), (80, 194),
    (44, 190), (22, 158), (14, 96)), n: 50)
  // 斜边高光
  draw.line(P(24, 30), P(56, 22), P(100, 20), P(112, 28), stroke: (paint: mtl, thickness: 3pt))
  draw.line(P(22, 60), P(24, 140), stroke: (paint: mtd, thickness: 2pt))
  draw.line(P(108, 30), P(114, 140), P(100, 176), stroke: (paint: mtd, thickness: 2pt))

  // ================= 2：细长凿（窄条，倾斜） =================
  metal(((146, 30), (160, 26), (174, 34), (186, 190), (182, 300), (170, 310), (156, 300),
    (152, 190)), n: 16)
  draw.line(P(154, 40), P(170, 294), stroke: (paint: mtd, thickness: 2.6pt))

  // ================= 3：长柄勺形器（中央，长柄+宽叶） =================
  let sp = ((230, 20), (250, 18), (268, 26), (270, 60), (266, 130), (264, 220), (272, 300),
    (290, 380), (296, 430), (284, 452), (266, 440), (256, 380), (244, 300), (236, 220),
    (236, 140), (230, 70))
  metal(sp, n: 40)
  // 柄端圆头（上）
  draw.line(P(234, 20), P(250, 14), P(268, 20), P(270, 34), P(250, 40), P(232, 34), close: true,
    fill: rgb("#9a9a98"), stroke: ln)
  // 窄叶 + 宽叶渐变
  draw.line(P(248, 26), P(250, 200), stroke: (paint: mtl, thickness: 2.4pt))
  draw.line(P(262, 230), P(280, 400), stroke: (paint: mtd, thickness: 2pt))
  // 表面腐蚀斑
  for k in range(10) { draw.circle(P(246 + calc.rem(k * 7, 30), 250 + k * 18), radius: 3 * u, fill: rgb("#4a4a48"), stroke: none) }

  // ================= 4：带柄柳叶形刀/矛头（第 3 件右侧） =================
  let d1 = ((320, 28), (336, 22), (346, 40), (354, 100), (362, 150), (376, 222), (382, 280),
    (370, 292), (356, 276), (346, 242), (338, 190), (330, 140), (328, 80), (318, 48))
  metal(d1, n: 34)
  draw.line(P(334, 40), P(348, 250), stroke: (paint: mtd, thickness: 2.4pt))
  draw.line(P(336, 30), P(340, 120), stroke: (paint: mtl, thickness: 2pt))

  // ================= 5：带柄柳叶形刀（右下） =================
  let d2 = ((396, 24), (414, 22), (426, 40), (430, 100), (438, 200), (444, 280), (436, 350),
    (426, 420), (436, 460), (430, 476), (416, 470), (410, 430), (404, 350), (398, 270),
    (396, 190), (390, 100), (388, 40))
  metal(d2, n: 50)
  draw.line(P(404, 34), P(422, 460), stroke: (paint: mtd, thickness: 2.6pt))
  draw.line(P(400, 40), P(406, 180), stroke: (paint: mtl, thickness: 2.4pt))
  // 底部断口
  draw.line(P(436, 458), P(444, 478), P(428, 486), P(412, 474), stroke: (paint: mtd, thickness: 2pt))

  // ================= 6：环形铜箍堆（左下，多圈螺旋带） =================
  // 叠置的扁圆环（5–6 层）
  for k in range(6) {
    let y = 396 - k * 9
    draw.line(P(28, y), P(44, y - 9), P(92, y - 9), P(110, y), P(96, y + 10), P(42, y + 10), close: true,
      fill: rgb("#a8a8a6"), stroke: ln)
    draw.line(P(34, y + 2), P(60, y - 4), P(100, y - 2), stroke: (paint: mtl, thickness: 2pt))
    draw.line(P(40, y + 6), P(80, y + 7), P(104, y + 2), stroke: (paint: mtd, thickness: 2pt))
  }
  // 顶面开口（内圈）
  draw.line(P(44, 352), P(66, 340), P(92, 348), P(96, 366), P(66, 376), P(44, 366), close: true,
    fill: rgb("#4a4a48"), stroke: ln)
  draw.line(P(52, 356), P(70, 348), P(88, 354), stroke: (paint: mtl, thickness: 1.6pt))
  // 左侧暗影
  draw.line(P(20, 388), P(36, 380), P(48, 396), P(36, 408), close: true, fill: rgb("#1e1e1c"), stroke: none)

  // ================= 7：带环细针（中下） =================
  // 细钩/针（S 形）
  draw.hobby(P(322, 400), P(334, 384), P(350, 380), P(362, 394), P(356, 420), P(342, 446),
    stroke: (paint: rgb("#4a4a48"), thickness: 2.4pt))
  draw.hobby(P(330, 404), P(340, 390), P(352, 388), stroke: (paint: mtl, thickness: 1.2pt))
  // 环（椭圆铜环，底部）
  draw.line(P(336, 438), P(352, 424), P(374, 428), P(384, 448), P(370, 466), P(348, 462), close: true,
    fill: rgb("#9a9a98"), stroke: ln)
  draw.line(P(346, 440), P(360, 434), P(374, 438), stroke: (paint: mtl, thickness: 2pt))
  draw.line(P(350, 456), P(366, 458), stroke: (paint: mtd, thickness: 2pt))

  // ================= 比例尺 0–5 cm =================
  let sx0 = 456
  let sy = 452
  let seg = 17
  for k in range(5) {
    draw.rect(P(sx0 + k * seg, sy), P(sx0 + (k + 1) * seg, sy + 5),
      fill: if calc.even(k) { rgb("#1a1a1a") } else { rgb("#f0f0f0") }, stroke: (paint: rgb("#1a1a1a"), thickness: 0.4pt))
  }
  draw.content(P(sx0 - 6, sy - 9), text(size: 9pt)[0], anchor: "center")
  draw.content(P(sx0 + 5 * seg + 22, sy - 9), text(size: 9pt)[5 cm], anchor: "center")
})
