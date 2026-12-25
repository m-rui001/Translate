// 图 3.4：lncRNA 在 FLC 位点诱导表观遗传切换的模型（纯 CeTZ 重绘）
// 原图 1510×1093 px，坐标沿用原图像素（左上原点、y 向下）。
#set page(width: 14cm, height: (14 * 1093 / 1510) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1510
#let H = 1093
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let fnt = ("Arial", "Noto Sans SC")
#let ink = rgb("#1a1a1a")
#let grn = rgb("#22a83c")
#let grn-d = rgb("#0d5a1e")
#let red = rgb("#c81e3a")
#let red-d = rgb("#6e0b1e")
#let blue = rgb("#4a8fd4")
#let blue-d = rgb("#245f9e")
#let lblue = rgb("#6cc4f2")
#let dgrn = rgb("#0f7a3c")
#let org = rgb("#f28a1a")
#let pink = rgb("#e8658a")
#let lgrn = rgb("#a8d47a")
#let navy = rgb("#1f4e9c")

// 居中文字
#let lbl(x, y, body, size: 9pt, fill: ink, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), text(font: fnt, size: size, fill: fill, weight: weight, body), anchor: anchor)
}
// 旋转文字（角度按屏幕顺时针为正）
#let rlbl(x, y, ang, body, size: 9pt, fill: ink, weight: "regular") = {
  draw.content(P(x, y), text(font: fnt, size: size, fill: fill, weight: weight, rotate(ang * 1deg, reflow: true, [#body])), anchor: "center")
}

// 旋转椭圆蛋白
#let ell(cx, cy, rx, ry, ang, col, label, size: 8.5pt, tcol: white, stroke: none) = {
  let a = ang * 1deg
  let pts = range(48).map(i => {
    let t = i * 360deg / 48
    let dx = rx * calc.cos(t) * calc.cos(a) - ry * calc.sin(t) * calc.sin(a)
    let dy = rx * calc.cos(t) * calc.sin(a) + ry * calc.sin(t) * calc.cos(a)
    P(cx + dx, cy + dy)
  })
  draw.line(..pts, fill: col, stroke: stroke, close: true)
  if ang == 0 {
    lbl(cx, cy, label, size: size, fill: tcol, weight: "bold")
  } else {
    rlbl(cx, cy, ang, label, size: size, fill: tcol, weight: "bold")
  }
}

// 核小体（圆柱 + 黑色 DNA 缠绕线）
#let nuc(cx, cy, col, dark) = {
  draw.rect(P(cx - 24, cy - 36), P(cx + 24, cy + 36), fill: col, stroke: 1pt + dark, radius: 8pt)
  // 顶部/底部阴影条
  draw.line(P(cx - 24, cy - 25), P(cx + 24, cy - 25), stroke: 2pt + dark)
  draw.line(P(cx - 24, cy + 25), P(cx + 24, cy + 25), stroke: 2pt + dark)
  // DNA 缠绕弧线
  draw.bezier(P(cx - 17, cy - 36), P(cx - 31, cy - 12), P(cx + 25, cy - 4), P(cx + 13, cy + 36), stroke: 3pt + ink)
  draw.bezier(P(cx - 2, cy - 36), P(cx - 16, cy - 12), P(cx + 41, cy - 4), P(cx + 29, cy + 36), stroke: 3pt + ink)
}

// 核小体阵列 + 连接 DNA
#let array(xs, y, cols) = {
  draw.line(P(xs.first() - 30, y), P(xs.last() + 40, y), stroke: 2pt + ink)
  for (i, x) in xs.enumerate() {
    let c = cols.at(i)
    nuc(x, y, if c == 0 { grn } else { red }, if c == 0 { grn-d } else { red-d })
  }
}

// 启动子（active: 橙色箭头；repressed: 橙色 T 形阻遏）
#let promoter(x, ybase, ytop, xend, active: true) = {
  draw.line(P(x, ybase), P(x, ytop), P(xend, ytop), stroke: 3.2pt + org)
  if active {
    draw.line(P(xend - 16, ytop - 15), P(xend + 6, ytop), P(xend - 16, ytop + 15), stroke: 3.2pt + org, close: true, fill: org)
  } else {
    draw.line(P(xend, ytop - 20), P(xend, ytop + 20), stroke: 3.2pt + org)
  }
}

// 波浪形 lncRNA 转录本（带箭头）
#let wave(x0, x1, y, amp: 12, waves: 9, col: navy, arrow: "start", th: 3pt) = {
  let pts = range(121).map(i => {
    let t = i / 120
    let x = x0 + (x1 - x0) * t
    let yy = y - amp * calc.sin(t * waves * 2 * calc.pi)
    P(x, yy)
  })
  draw.line(..pts, stroke: (paint: col, thickness: th),
    mark: if arrow == "start" { (start: "stealth", scale: 0.75, fill: col) } else { (end: "stealth", scale: 0.75, fill: col) })
}

// 粗体斜向蛋白
#let VIN3(cx, cy, ang: -25) = ell(cx, cy, 66, 28, ang, blue-d, "VIN3", size: 8.5pt)
#let VRN5(cx, cy, ang: -70) = ell(cx, cy, 70, 28, ang, dgrn, "VRN5", size: 8.5pt)
#let PRC1(cx, cy) = ell(cx, cy, 86, 42, 15, blue, "PRC1", size: 9pt)
#let PRC2SWN(cx, cy, ang: 18) = ell(cx, cy, 105, 46, ang, blue, "PRC2-SWN", size: 8.6pt)
#let LHP1(cx, cy, ang: -18) = ell(cx, cy, 55, 26, ang, lblue, "LHP1", size: 8.5pt)
#let ASAP(cx, cy) = ell(cx, cy, 58, 32, -22, lgrn, "ASAP", size: 8.5pt)
#let VAL1(cx, cy) = ell(cx, cy, 72, 28, 90, org, "VAL1", size: 8.5pt)
#let VAL2(cx, cy) = ell(cx, cy, 72, 28, 90, org, "VAL2", size: 8.5pt)
#let HDA19(cx, cy) = ell(cx, cy, 68, 36, 0, pink, "HDA19", size: 8.5pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧时间轴 =================
  // 冷暴露时间渐增的竖向楔形（浅蓝→深蓝）
  let wedge = ((190, 35), (238, 35), (252, 678), (180, 678))
  draw.line(..wedge.map(p => P(p.at(0), p.at(1))), fill: rgb("#9ecae8"), stroke: none, close: true)
  // 叠加自上而下由浅到深的色块，模拟渐变
  let grads = ("#bfe0f2", "#add4ec", "#9bc8e6", "#89bce0", "#77b0da", "#65a4d4", "#5398ce", "#418cc8", "#2f80c2", "#2377bd", "#176ab0", "#0e5da2")
  for i in range(12) {
    let t = i / 11
    let xl = 190 - 10 * t
    let xr = 238 + 14 * t
    let y0 = 35 + 643 * t
    let y1 = 35 + 643 * (t + 1 / 12)
    draw.line(P(xl, y0), P(xr, y0), P(xr + 1.1, y1), P(xl - 0.8, y1), close: true,
      fill: rgb(grads.at(i)), stroke: none)
  }
  rlbl(160, 360, -90, "寒冷暴露时间延长", size: 11pt, fill: rgb("#1f6fb5"), weight: "bold")

  // 温暖温度的绿色竖条
  draw.rect(P(185, 700), P(242, 1042), fill: rgb("#0f8a3c"), stroke: none)
  rlbl(164, 870, -90, "温暖温度", size: 11pt, fill: rgb("#0f7a35"), weight: "bold")

  // 三个阶段的竖向标签
  rlbl(300, 195, -90, "FLC 下调", size: 10pt, weight: "bold")
  rlbl(300, 530, -90, "成核", size: 10pt, weight: "bold")
  rlbl(300, 845, -90, "扩散", size: 10pt, weight: "bold")

  // ================= 面板 a =================
  draw.rect(P(328, 18), P(1482, 362), fill: none, stroke: 1.2pt + ink)
  lbl(368, 46, "a", size: 11pt, weight: "bold")

  promoter(392, 286, 168, 476, active: true)
  lbl(420, 122, "FLC", size: 11pt, fill: org, weight: "bold")

  array((440, 520, 600, 680, 760, 840, 920, 1000, 1080, 1160, 1240, 1320, 1400), 240,
    (0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0))

  // 反义 lncRNA COOLAIR（下方，向左转录）
  wave(790, 1448, 316, amp: 10, waves: 10, arrow: "start")
  draw.line(P(1456, 220), P(1456, 316), P(1448, 316), stroke: 3pt + navy)
  lbl(520, 318, "COOLAIR", size: 10.5pt, fill: navy, weight: "bold")

  // 正义 lncRNA COLDAIR（上方，向右转录）
  draw.line(P(760, 300), P(760, 176), P(820, 176), stroke: 3pt + navy)
  wave(820, 1000, 150, amp: 6, waves: 7, arrow: "end", th: 3pt)
  lbl(845, 190, "COLDAIR", size: 10pt, fill: navy, weight: "bold")

  VIN3(520, 78)
  VRN5(622, 100, ang: -68)
  PRC1(905, 92)
  ASAP(1078, 78)
  VAL1(1038, 162)
  VAL2(1102, 162)
  HDA19(1182, 112)

  // ================= 面板 b =================
  draw.rect(P(328, 384), P(1482, 704), fill: none, stroke: 1.2pt + ink)
  lbl(368, 412, "b", size: 11pt, weight: "bold")

  promoter(396, 602, 512, 480, active: false)
  lbl(415, 470, "FLC", size: 11pt, fill: org, weight: "bold")

  array((440, 520, 600, 680, 760, 840, 920, 1000, 1080, 1160, 1240, 1320, 1400), 598,
    (0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0))
  lbl(840, 650, "成核区域", size: 10pt, weight: "bold")

  wave(790, 1448, 678, amp: 6, waves: 10, arrow: "start")
  draw.line(P(1456, 590), P(1456, 678), P(1448, 678), stroke: 3pt + navy)
  lbl(1210, 692, "COOLAIR", size: 10pt, fill: navy, weight: "bold")

  LHP1(730, 430, ang: -22)
  PRC2SWN(728, 526, ang: -16)
  VIN3(800, 452, ang: -28)
  VRN5(855, 502, ang: -68)
  PRC1(928, 436)
  ASAP(1080, 420)
  VAL1(1036, 506)
  VAL2(1102, 506)
  HDA19(1182, 456)

  // ================= 面板 c =================
  draw.rect(P(328, 724), P(1482, 1026), fill: none, stroke: 1.2pt + ink)
  lbl(368, 756, "c", size: 11pt, weight: "bold")

  promoter(400, 962, 862, 486, active: false)
  lbl(420, 818, "FLC", size: 11pt, fill: org, weight: "bold")

  array((440, 520, 600, 680, 760, 840, 920, 1000, 1080, 1160, 1240, 1320, 1400), 918,
    (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1))

  // 三组 PRC2-SWN + LHP1 + VRN5
  for (px, lx, vx) in ((655, 665, 802), (915, 925, 1068), (1188, 1200, 1328)) {
    PRC2SWN(px, 818, ang: 18)
    LHP1(lx, 760, ang: 18)
    VRN5(vx, 812, ang: 82)
  }
  // 扩散双向箭头
  draw.line(P(490, 978), P(1060, 978), stroke: (paint: ink, thickness: 2pt),
    mark: (start: "stealth", end: "stealth", scale: 0.85, fill: ink))
  draw.rect(P(680, 958), P(850, 996), fill: white, stroke: none)
  lbl(765, 978, "扩散", size: 11pt, weight: "bold")

  wave(790, 1448, 1014, amp: 5, waves: 10, arrow: "start")
  draw.line(P(1456, 925), P(1456, 1014), P(1448, 1014), stroke: 3pt + navy)
  lbl(1220, 990, "COOLAIR", size: 10pt, fill: navy, weight: "bold")

  // ================= 底部图例 =================
  nuc(420, 1048, grn, grn-d)
  lbl(462, 1048, "H3K4me2/3、H3K36me3 与乙酰化", size: 9pt, weight: "bold", anchor: "west")
  nuc(1050, 1048, red, red-d)
  lbl(1092, 1048, "H3K27me3", size: 9pt, weight: "bold", anchor: "west")
})
