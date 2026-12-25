// =====================================================================
// 图 9.64 —— 铁矛头/箭镞四件（a–d，灰阶实物照片矢量示意）
// 原图：figures/fig_9.64.jpg（522×542）
// 说明：a 长叶形矛头（宽刃带中脊、下接曲柄）；b 窄叶形矛头（长锋、
//   短护手、长直柄）；c 宽叶形矛头（长柄微弯）；d 圆锥/筒形镞（顶端
//   外撇口、下接短柄）。表面为粗糙铁质颗粒与锈斑，灰阶表现。
//   底部标 a、b、c、d。无其他文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 522
#let H = 542
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let m0 = rgb("#6e6e6c")
#let m1 = rgb("#8e8e8c")
#let m2 = rgb("#3e3e3c")
#let m3 = rgb("#c2c2be")
#let ln = (paint: rgb("#2a2a28"), thickness: 0.7pt)

// 铁质表面：基色 + 明暗纵条 + 颗粒
#let iron(pts, shade: 0) = {
  let xs = pts.map(p => p.at(0))
  let ys = pts.map(p => p.at(1))
  let x0 = calc.min(..xs)
  let x1 = calc.max(..xs)
  let y0 = calc.min(..ys)
  let y1 = calc.max(..ys)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: m0, stroke: ln)
  // 颗粒/锈斑
  for i in range(int((x1 - x0) * (y1 - y0) / 90)) {
    let fx = calc.fract(i * 0.6180339 + 0.13 + shade * 0.07)
    let fy = calc.fract(i * 0.7548776 + 0.31 + shade * 0.05)
    let r = 1.2 + 2.4 * calc.fract(i * 0.37)
    draw.circle(P(x0 + (x1 - x0) * fx, y0 + (y1 - y0) * fy), radius: r * u,
      fill: if calc.even(i) { m2 } else { m1 }, stroke: none)
  }
  // 高光点（左缘）
  for i in range(8) {
    let t = (i + 0.5) / 8
    draw.circle(P(x0 + (x1 - x0) * 0.28 + 3 * calc.sin(i * 2), y0 + (y1 - y0) * t), radius: 2.2 * u,
      fill: m3, stroke: none)
  }
  // 右边暗影
  draw.line(P(x1 - 2, y0 + 4), P(x1 - 2, y1 - 4), stroke: (paint: m2, thickness: 3.5pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a：长叶形矛头（左） =================
  // 刃部（上宽叶形，下收为柄）
  let a_blade = ((72, 10), (88, 34), (98, 100), (102, 200), (106, 270), (104, 312),
    (98, 350), (88, 384), (74, 400), (62, 384), (54, 350), (50, 312), (48, 270),
    (52, 200), (56, 100), (64, 34))
  iron(a_blade, shade: 1)
  // 中脊
  draw.line(P(74, 12), P(74, 380), stroke: (paint: m2, thickness: 2.4pt))
  draw.line(P(70, 20), P(70, 300), stroke: (paint: m3, thickness: 1.2pt))
  // 下柄（收窄，底部弯钩）
  iron(((62, 398), (86, 398), (84, 440), (80, 486), (70, 512), (60, 522), (50, 514), (60, 500), (64, 486), (66, 440)), shade: 2)
  draw.line(P(74, 402), P(74, 480), stroke: (paint: m2, thickness: 3pt))
  draw.line(P(74, 404), P(74, 470), stroke: (paint: m3, thickness: 1.4pt))

  // ================= b：窄叶矛头（中左） =================
  let b_blade = ((210, 82), (222, 104), (230, 150), (234, 200), (236, 240), (232, 270),
    (224, 300), (212, 320), (200, 300), (188, 270), (182, 240), (184, 200), (188, 150),
    (196, 104))
  iron(b_blade, shade: 2)
  // 中脊 + 高光
  draw.line(P(210, 84), P(210, 298), stroke: (paint: m2, thickness: 2.6pt))
  draw.line(P(206, 96), P(206, 260), stroke: (paint: m3, thickness: 1.4pt))
  // 柄上小盘状护手
  draw.line(P(190, 320), P(210, 314), P(230, 320), P(228, 336), P(210, 340), P(192, 336), close: true, fill: m1, stroke: ln)
  // 细长直柄
  iron(((204, 338), (216, 338), (214, 400), (212, 470), (208, 500), (202, 510), (198, 498),
    (200, 470), (200, 400)), shade: 3)
  draw.line(P(210, 342), P(207, 494), stroke: (paint: m2, thickness: 2pt))

  // ================= c：宽叶矛头（中右） =================
  let c_blade = ((346, 74), (360, 96), (376, 140), (392, 210), (402, 290), (404, 350),
    (396, 392), (376, 420), (350, 430), (326, 416), (308, 386), (302, 340), (304, 280),
    (312, 210), (322, 150), (334, 100))
  iron(c_blade, shade: 4)
  // 中脊（粗暗、左侧高光）
  draw.line(P(350, 78), P(344, 240), P(350, 420), stroke: (paint: m2, thickness: 3.2pt))
  draw.line(P(340, 100), P(334, 250), P(342, 400), stroke: (paint: m3, thickness: 1.6pt))
  // 下柄（细长、底端微弯）
  iron(((342, 420), (360, 420), (356, 470), (354, 504), (344, 520), (334, 510), (342, 496),
    (344, 470)), shade: 5)
  draw.line(P(350, 424), P(348, 500), stroke: (paint: m2, thickness: 2.6pt))

  // ================= d：圆锥/筒形镞（右） =================
  // 上口外撇（钟形）
  let d_head = ((474, 242), (486, 236), (500, 242), (512, 258), (516, 286), (512, 320),
    (500, 340), (486, 346), (472, 340), (462, 320), (458, 286), (462, 258))
  iron(d_head, shade: 6)
  // 口沿暗边与内圈
  draw.line(P(474, 242), P(488, 252), P(500, 242), stroke: (paint: m2, thickness: 2.4pt))
  draw.line(P(470, 300), P(486, 292), P(504, 300), stroke: (paint: m2, thickness: 2pt))
  // 短柄（略宽，底部平）
  iron(((474, 344), (502, 344), (498, 420), (494, 496), (480, 520), (468, 512), (474, 480),
    (476, 420)), shade: 7)
  draw.line(P(488, 348), P(484, 508), stroke: (paint: m2, thickness: 2.6pt))
  draw.line(P(482, 352), P(480, 490), stroke: (paint: m3, thickness: 1.4pt))

  // ================= 标号 a–d =================
  draw.content(P(74, 532), text(size: 12pt)[a], anchor: "center")
  draw.content(P(210, 532), text(size: 12pt)[b], anchor: "center")
  draw.content(P(350, 532), text(size: 12pt)[c], anchor: "center")
  draw.content(P(486, 532), text(size: 12pt)[d], anchor: "center")
})
