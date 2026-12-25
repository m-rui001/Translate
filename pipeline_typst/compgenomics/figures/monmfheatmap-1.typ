// monmfheatmap-1：NMF 系数热图 + 组学注释条 + 左侧聚类树（CeTZ 重绘）
// 原图 960×960 px；各面板边界、注释条分段、色标与图例位置均按原图像素量取。
// 热图本体按 26 行 × 2 列采样重建（左半/右半各为一均匀色带，与原图一致）。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 960
#let H = 960
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 热图行数据：(左半 RGB, 右半 RGB)
#let rows = (
  (230,82,55,54,96,165), (242,114,69,63,106,170), (246,144,91,77,120,178),
  (201,229,239,197,226,238), (194,225,236,203,230,240), (191,222,235,206,232,241),
  (189,220,235,210,234,243), (188,220,234,213,236,244), (185,218,233,213,236,244),
  (187,219,234,214,237,244), (179,214,230,218,240,241), (181,215,231,217,240,243),
  (178,213,230,219,240,239), (171,207,226,222,242,234), (175,211,229,220,241,237),
  (177,212,230,219,240,239), (172,208,223,208,232,232), (154,184,210,128,166,204),
  (54,96,165,54,96,165), (54,96,165,54,96,165), (73,117,177,146,174,189),
  (76,120,178,240,250,201), (65,107,171,247,253,189), (55,97,165,252,247,168),
  (54,96,165,253,254,177), (54,96,165,254,246,163),
)
// 注释条分段：(y0, y1, 颜色)
#let ann = (
  (50, 140, rgb(27, 210, 74)),    // cnv（绿）
  (141, 571, rgb(252, 124, 118)), // expression（鲑红）
  (572, 583, rgb(112, 166, 255)), // mut（蓝，细条）
  (584, 599, rgb(252, 124, 118)), // expression 尾部
  (600, 689, rgb(27, 210, 74)),   // cnv
  (690, 863, rgb(112, 166, 255)), // mut
)
// 色标竖直渐变采样（红→白→蓝）
#let cb = (
  (52, rgb(203, 26, 30)), (100, rgb(235, 92, 59)), (140, rgb(249, 151, 88)),
  (180, rgb(252, 211, 122)), (220, rgb(253, 238, 153)), (260, rgb(249, 255, 187)),
  (300, rgb(226, 243, 229)), (340, rgb(183, 217, 232)), (380, rgb(130, 178, 210)),
  (420, rgb(83, 128, 183)), (450, rgb(54, 96, 165)),
)

#context canvas({
  // 白色底板，固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部标题
  draw.content(P(500, 22), anchor: "center", text(size: 11pt, weight: "bold", fill: ink, "NMF 系数"))

  // ── 左侧聚类树（主干按原图量取 + 叶端密集小枝示意）──
  let dk = 1.1pt + ink
  // 主干连线（x, y0, y1）
  for (x, y0, y1) in ((7, 79, 581), (68, 480, 681), (105, 378, 582), (127, 225, 531), (108, 54, 104), (121, 90, 118), (93, 624, 739), (116, 702, 775), (125, 578, 587)) {
    draw.line(P(x, y0), P(x, y1), stroke: dk)
  }
  // 横向连接
  for (x0, x1, y) in ((7, 68, 79), (7, 105, 581), (68, 127, 480), (68, 116, 681), (105, 127, 378), (105, 127, 582), (108, 121, 54), (121, 133, 90), (93, 133, 624), (116, 133, 702), (125, 133, 578), (108, 133, 104), (127, 133, 225), (127, 133, 531)) {
    draw.line(P(x0, y), P(x1, y), stroke: dk)
  }
  // 叶端密集短枝（按行均匀示意，模拟原图高密度簇）
  for i in range(120) {
    let yy = 50 + i * 6.8
    let x0 = if i < 8 { 110 + calc.rem(i * 7, 18) } else if i < 80 { 118 + calc.rem(i * 5, 12) } else { 104 + calc.rem(i * 7, 24) }
    draw.line(P(x0, yy), P(133, yy), stroke: 0.45pt + ink)
  }

  // ── 组学注释条 ──
  for (y0, y1, col) in ann {
    draw.rect(P(134, y0), P(175, y1 + 1), fill: col, stroke: none)
  }
  // 竖排 "组学" 标签（旋转 90°，位于注释条下方）
  draw.content(P(154, 872), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true, text(weight: "bold", "组学"))))

  // ── 热图本体：26 行 × 2 列 ──
  let y0 = 50
  let y1 = 863
  let dy = (y1 - y0) / rows.len()
  for (j, r) in rows.enumerate() {
    let ya = y0 + j * dy
    draw.rect(P(184, ya), P(414.5, ya + dy + 0.3), fill: rgb(r.at(0), r.at(1), r.at(2)), stroke: none)
    draw.rect(P(414.5, ya), P(645, ya + dy + 0.3), fill: rgb(r.at(3), r.at(4), r.at(5)), stroke: none)
  }

  // 热图右侧细密的行名（原图为极小的行标签，按密度用短刻度线示意）
  for i in range(90) {
    let yy = 51 + i * 9.0
    draw.line(P(648, yy), P(668, yy), stroke: 0.4pt + luma(110))
  }

  // ── 色标（线性插值成 40 段，逼近连续渐变）──
  let nseg = 40
  for k in range(nseg) {
    let yy0 = 52 + k * (450 - 52) / nseg
    let yy1 = 52 + (k + 1) * (450 - 52) / nseg
    let t = yy0
    // 找到 t 所在采样段并线性插值颜色
    let col = cb.at(0).at(1)
    for j in range(cb.len() - 1) {
      let (ya, ca) = cb.at(j)
      let (yb, cbb) = cb.at(j + 1)
      if t >= ya and t <= yb {
        let f = (t - ya) / (yb - ya)
        col = rgb(
          ca.components().at(0) * (1 - f) + cbb.components().at(0) * f,
          ca.components().at(1) * (1 - f) + cbb.components().at(1) * f,
          ca.components().at(2) * (1 - f) + cbb.components().at(2) * f,
        )
      }
    }
    draw.rect(P(692, yy0), P(718, yy1 + 0.4), fill: col, stroke: none)
  }
  draw.rect(P(692, 52), P(718, 450), fill: none, stroke: 0.5pt + ink)
  // 色标刻度值
  for (txt, yy) in (("0.7", 65), ("0.6", 120), ("0.5", 176), ("0.4", 232), ("0.3", 287), ("0.2", 344), ("0.1", 397)) {
    draw.content(P(727, yy), anchor: "west", text(size: 7.6pt, fill: ink, txt))
  }

  // ── 右上角 omics 图例 ──
  draw.content(P(790, 62), anchor: "west", text(size: 8pt, weight: "bold", fill: ink, "组学"))
  for (i, (lbl, col)) in (("拷贝数", rgb(27, 210, 74)), ("表达", rgb(252, 124, 118)), ("突变", rgb(112, 166, 255))).enumerate() {
    let yt = 80 + i * 40
    draw.rect(P(790, yt), P(822, yt + 36), fill: col, stroke: none)
    draw.content(P(830, yt + 18), anchor: "west", text(size: 7.4pt, fill: ink, lbl))
  }
})
