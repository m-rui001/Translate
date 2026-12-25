// =====================================================================
// 图 6.74 —— 马赫图塔巴德遗址地表陶片分布与探沟位置图
// 原图：figures/fig_6.74.jpg（386×516）
// 说明：灰色面为地表陶片分布区，虚线框为第四千纪分布区，黑色块为探沟；
//       右侧为标题、图例、指北针与 0–250 m 比例尺；中部为哈利勒河古河道。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 386
#let H = 516
#let u = 11.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#b5b5b5")
#let rgray = rgb("#c8c8c8")

// 不规则灰色区块（按像素点连成闭合多边形）
#let blob(pts, fill: gray, stroke: none) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  draw.rect(P(2, 2), P(383, 513), stroke: (paint: rgb("#444444"), thickness: 0.5pt))

  // ---------------- 河道（两条平行曲线） ----------------
  let riverL = ()
  let riverR = ()
  for k in range(0, 31) {
    let t = k / 30
    let y = 6 + t * 506
    let xl = 105 - 55 * t + 8 * calc.sin(t * 7)
    let xr = 152 - 58 * t + 6 * calc.sin(t * 6 + 1)
    riverL.push(P(xl, y))
    riverR.push(P(xr, y))
  }
  draw.line(..riverL, stroke: (paint: rgb("#333333"), thickness: 0.7pt))
  draw.line(..riverR, stroke: (paint: rgb("#333333"), thickness: 0.7pt))
  // 河道名称（竖排）
  let rn = ("H", "A", "L", "I", "L", " ", "R", "O", "U", "D", " ", "B", "E", "D")
  for (i, ch) in rn.enumerate() {
    draw.content(P(150, 290 + i * 12), text(size: 8pt)[#ch], anchor: "center")
  }

  // ---------------- 地表陶片分布区（灰色） ----------------
  // 西侧主区（第四千纪分布区，北段）
  blob(((48, 318), (52, 290), (66, 270), (82, 258), (88, 244), (92, 222), (104, 208),
    (112, 232), (116, 262), (112, 292), (106, 320), (110, 350), (108, 380), (112, 410),
    (106, 440), (96, 458), (86, 450), (78, 420), (74, 388), (68, 358), (56, 336)))
  // 河对岸小斑块
  blob(((160, 150), (166, 142), (170, 170), (174, 205), (168, 212), (163, 190)))
  blob(((154, 460), (170, 448), (182, 462), (186, 485), (176, 502), (160, 506), (150, 490)))
  // 零散小点
  for c in ((74, 40, 5), (178, 138, 4), (72, 450, 7), (170, 430, 4)) {
    draw.circle(P(c.at(0), c.at(1)), radius: c.at(2) * u, fill: gray, stroke: none)
  }
  // 虚线：第四千纪分布区（西北角）
  draw.line(P(52, 318), P(68, 296), P(82, 278), P(88, 258), stroke: (paint: ink, thickness: 0.7pt, dash: (4pt, 3pt)))
  draw.line(P(104, 292), P(102, 314), P(112, 340), P(104, 352), stroke: (paint: ink, thickness: 0.7pt, dash: (4pt, 3pt)))

  // ---------------- 探沟（黑色小块） ----------------
  let trench(x, y, w, h) = draw.rect(P(x, y), P(x + w, y + h), fill: ink, stroke: none)
  trench(80, 222, 8, 20)
  trench(100, 284, 6, 8)
  trench(48, 300, 8, 8)
  trench(74, 350, 8, 8)
  draw.circle(P(118, 292), radius: 5 * u, stroke: (paint: ink, thickness: 0.9pt))
  // 探沟编号
  for t in ((52, 208, "Tr. III"), (76, 210, "Tr. I/IV"), (104, 276, "Tr. II"), (116, 280, "Tr. V"),
            (40, 296, "Tr. II"), (92, 344, "Tr. VII")) {
    draw.content(P(t.at(0), t.at(1)), text(size: 6.2pt)[#t.at(2)], anchor: "center")
  }

  // ---------------- 标题 ----------------
  draw.content(P(306, 66), text(size: 13pt)[马赫图塔巴德], anchor: "center")
  draw.content(P(306, 104), text(size: 7.4pt)[表面 陶系 REPARTITION], anchor: "center")
  draw.content(P(306, 120), text(size: 7.4pt)[与探沟], anchor: "center")

  // ---------------- 图例 ----------------
  let lx = 188
  let ly = 192
  draw.line(P(lx, ly), P(lx + 26, ly), P(lx + 26, ly + 22), P(lx, ly + 22), close: true,
    stroke: (paint: ink, thickness: 0.7pt, dash: (4pt, 3pt)))
  draw.content(P(lx + 38, ly + 2), text(size: 6.8pt)[上  表面 马赫图塔巴德 1], anchor: "west")
  draw.content(P(lx + 38, ly + 15), text(size: 6.8pt)[陶系 区 (fourth millennium)], anchor: "west")
  draw.rect(P(lx + 2, ly + 36), P(lx + 24, ly + 54), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(lx + 38, ly + 38), text(size: 6.8pt)[上  表面 马赫图塔巴德 3], anchor: "west")
  draw.content(P(lx + 38, ly + 51), text(size: 6.8pt)[陶系 区 (乌鲁克 时期)], anchor: "west")
  draw.rect(P(lx + 2, ly + 66), P(lx + 24, ly + 84), fill: gray, stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(lx + 38, ly + 68), text(size: 6.8pt)[上  表面 马赫图塔巴德 4], anchor: "west")
  draw.content(P(lx + 38, ly + 81), text(size: 6.8pt)[陶系 区 (mid-third millennium 墓地)], anchor: "west")
  draw.rect(P(lx + 2, ly + 96), P(lx + 24, ly + 112), fill: ink, stroke: none)
  draw.content(P(lx + 38, ly + 100), text(size: 7.2pt)[探沟], anchor: "west")

  // ---------------- 指北针 ----------------
  draw.circle(P(308, 290), radius: 17 * u, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(308, 272), P(318, 302), P(300, 300), close: true, fill: ink, stroke: none)
  draw.content(P(308, 304), text(size: 8pt)[N], anchor: "center")

  // ---------------- 比例尺 ----------------
  let sx = 212
  let sy = 330
  for k in range(0, 4) {
    let fillc = if calc.rem(k, 2) == 0 { ink } else { white }
    draw.rect(P(sx + k * 25, sy), P(sx + (k + 1) * 25, sy + 5), fill: fillc, stroke: (paint: ink, thickness: 0.5pt))
  }
  // 第四段较长（100–250 m）
  draw.rect(P(sx + 100, sy), P(sx + 138, sy + 5), fill: ink, stroke: (paint: ink, thickness: 0.5pt))
  draw.content(P(sx, sy + 16), text(size: 6.6pt)[0], anchor: "center")
  draw.content(P(sx + 25, sy + 16), text(size: 6.6pt)[50], anchor: "center")
  draw.content(P(sx + 50, sy + 16), text(size: 6.6pt)[100], anchor: "center")
  draw.content(P(sx + 142, sy + 16), text(size: 6.6pt)[250 m], anchor: "center")
  draw.content(P(306, 360), text(size: 6.8pt)[Battistella / Desset / Vidale 2008–2009], anchor: "center")
})