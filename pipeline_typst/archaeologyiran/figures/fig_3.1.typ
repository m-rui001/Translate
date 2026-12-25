// =====================================================================
// 图 3.1 —— 1851 年 Loftus 绘制的苏萨（Shush）遗址土丘平面图
// 原图：figures/fig_3.1.jpg（509×382）
// 说明：古版画风格平面图：左侧为河流（粗黑线 + 点状河岸），中部与右侧
//       为用晕滃线表现的众多土丘。文字保留英文标题、比例尺、图例 1–4、
//       发掘者题记与制印者署名。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 509
#let H = 382
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.4pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let gray = rgb("#9a9a9a")

// 晕滃土丘：外轮廓 + 若干向内收缩的同心环 + 沿环的短晕滃线
#let mound(cx, cy, rx, ry, lines: 4, seed: 3, dense: 1.0) = {
  // 外轮廓（不规则闭合）
  let outline = ()
  let n = 18
  for i in range(n) {
    let a = 2 * calc.pi * i / n
    let k = 0.86 + 0.20 * calc.sin(i * 2.1 + seed) + 0.08 * calc.cos(i * 3.7 + seed * 2)
    outline.push(P(cx + rx * k * calc.cos(a), cy + ry * k * calc.sin(a)))
  }
  draw.line(..outline, close: true, fill: rgb("#f4f4f2"), stroke: (paint: ink, thickness: 0.45pt))
  // 等高环与晕滃短线
  for r in range(1, lines + 1) {
    let f = 1 - r * 0.18
    let ring = ()
    for i in range(n) {
      let a = 2 * calc.pi * i / n
      let k = f * (0.86 + 0.20 * calc.sin(i * 2.1 + seed) + 0.08 * calc.cos(i * 3.7 + seed * 2))
      ring.push(P(cx + rx * k * calc.cos(a), cy + ry * k * calc.sin(a)))
    }
    draw.line(..ring, close: true, stroke: (paint: gray, thickness: 0.3pt))
    // 晕滃短线（从该环向外斜出，模拟坡面阴影）
    let cnt = int(22 * dense)
    for j in range(cnt) {
      let a = 2 * calc.pi * (j + 0.3 * r) / cnt
      let k0 = f
      let k1 = f * (1.10 + 0.04 * calc.sin(j * 1.9 + r))
      draw.line(
        P(cx + rx * k0 * calc.cos(a), cy + ry * k0 * calc.sin(a)),
        P(cx + rx * k1 * calc.cos(a), cy + ry * k1 * calc.sin(a)),
        stroke: (paint: gray, thickness: 0.22pt),
      )
    }
  }
  // 顶部留白（台顶）
  let top = ()
  for i in range(n) {
    let a = 2 * calc.pi * i / n
    let k = 0.30 * (0.9 + 0.15 * calc.sin(i * 2.1 + seed))
    top.push(P(cx + rx * k * calc.cos(a), cy + ry * k * calc.sin(a)))
  }
  draw.line(..top, close: true, fill: rgb("#fafaf8"), stroke: (paint: gray, thickness: 0.3pt))
}

// 矩形台形土丘（大平台）
#let platform(x0, y0, x1, y1, seed: 5) = {
  // 外框略带不规则
  let pts = (
    (x0, y0 + 4), (x0 + 8, y0 - 2), (x1 - 10, y0), (x1, y0 + 8),
    (x1 - 2, y1 - 12), (x1 - 12, y1), (x0 + 10, y1 - 2), (x0 - 2, y1 - 14),
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#f4f4f2"), stroke: (paint: ink, thickness: 0.5pt))
  // 内框（台顶）
  draw.line(
    P(x0 + 12, y0 + 12), P(x1 - 18, y0 + 10), P(x1 - 14, y1 - 18), P(x0 + 10, y1 - 16),
    close: true, fill: rgb("#fbfbf9"), stroke: (paint: gray, thickness: 0.35pt),
  )
  // 四周晕滃短线
  for i in range(9) {
    let t = i / 8
    // 上边
    draw.line(P(x0 + 8 + t * (x1 - x0 - 18), y0), P(x0 + 8 + t * (x1 - x0 - 18), y0 + 6), stroke: (paint: gray, thickness: 0.22pt))
    // 下边
    draw.line(P(x0 + 8 + t * (x1 - x0 - 18), y1), P(x0 + 8 + t * (x1 - x0 - 18), y1 - 6), stroke: (paint: gray, thickness: 0.22pt))
  }
  for i in range(7) {
    let t = i / 6
    draw.line(P(x0, y0 + 8 + t * (y1 - y0 - 18)), P(x0 + 6, y0 + 8 + t * (y1 - y0 - 18)), stroke: (paint: gray, thickness: 0.22pt))
    draw.line(P(x1, y0 + 8 + t * (y1 - y0 - 18)), P(x1 - 6, y0 + 8 + t * (y1 - y0 - 18)), stroke: (paint: gray, thickness: 0.22pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#fcfcfa"), stroke: none)
  // 外框与内框
  draw.rect(P(4, 4), P(505, 378), fill: none, stroke: (paint: ink, thickness: 0.9pt))
  draw.rect(P(9, 9), P(500, 373), fill: none, stroke: (paint: ink, thickness: 0.45pt))

  // ---------- 左侧河流 ----------
  let river = (
    (44, 12), (60, 42), (72, 78), (62, 102), (72, 134), (66, 170),
    (50, 205), (46, 250), (56, 292), (42, 326), (50, 360), (58, 372),
  )
  // 河岸点纹带（左侧）
  for i in range(70) {
    let y = 14 + i * 5.1
    let x0 = 30 - 4 * calc.sin(i * 0.8)
    for j in range(4) {
      let x = x0 + j * 6 + 3 * calc.sin(i * 2.3 + j)
      draw.circle(P(x, y + 2 * calc.cos(i * 1.7 + j)), radius: 0.75 * u, fill: ink, stroke: none)
    }
  }
  draw.line(..river.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 3.6pt))
  // 河道内细线
  draw.line(..river.map(p => P(p.at(0) + 2, p.at(1) + 3)), stroke: (paint: rgb("#efefef"), thickness: 0.4pt))

  // 河岸两条细边线
  draw.line(P(78, 12), P(84, 50), P(78, 82), P(90, 118), P(78, 160), P(66, 196), P(80, 240), P(92, 280), P(84, 320), P(96, 360), P(104, 372), stroke: (paint: gray, thickness: 0.35pt))
  draw.line(P(48, 120), P(34, 150), P(30, 200), P(36, 260), P(24, 320), P(30, 372), stroke: (paint: gray, thickness: 0.35pt))

  // ---------- 中部左侧大土丘群 ----------
  platform(112, 52, 190, 148, seed: 5)
  draw.content(P(150, 92), text(size: 5.4pt, fill: rgb("#555555"))[发掘], anchor: "center")
  draw.content(P(150, 104), text(size: 5.4pt, fill: rgb("#555555"))[由 Mr Loftus], anchor: "center")
  // 平台内部斜向发掘沟
  for k in range(4) {
    draw.line(P(128 + k * 10, 74), P(146 + k * 10, 104), stroke: (paint: rgb("#777777"), thickness: 0.35pt))
  }
  // 左侧中部土丘
  mound(92, 196, 34, 44, lines: 4, seed: 7, dense: 1.1)
  // 主土丘（中部偏右）
  mound(196, 192, 46, 62, lines: 4, seed: 11, dense: 1.2)
  // 主土丘南延伸的小丘
  mound(180, 278, 26, 34, lines: 3, seed: 13, dense: 0.9)
  // 平台与主丘之间的小丘脊
  mound(135, 160, 26, 22, lines: 3, seed: 17, dense: 0.8)
  mound(160, 255, 22, 20, lines: 3, seed: 19, dense: 0.8)

  // 顶部中央小土丘群
  mound(234, 54, 30, 22, lines: 3, seed: 23, dense: 0.9)
  mound(250, 72, 22, 16, lines: 3, seed: 29, dense: 0.8)
  // 右侧小土丘
  mound(414, 86, 14, 11, lines: 2, seed: 31, dense: 0.8)
  mound(452, 76, 12, 9, lines: 2, seed: 37, dense: 0.8)
  mound(432, 130, 13, 10, lines: 2, seed: 41, dense: 0.8)
  mound(480, 146, 17, 14, lines: 3, seed: 43, dense: 0.8)
  mound(418, 100, 8, 6, lines: 2, seed: 47, dense: 0.8)
  // 右侧大丘链（下方）
  mound(330, 182, 30, 28, lines: 3, seed: 53, dense: 1.0)
  mound(360, 240, 34, 30, lines: 3, seed: 59, dense: 1.0)
  mound(425, 295, 42, 34, lines: 3, seed: 61, dense: 1.1)
  mound(300, 290, 26, 30, lines: 3, seed: 67, dense: 0.9)

  // ---------- 右侧大环状土丘（中间留白） ----------
  // 外环
  draw.circle(P(395, 200), radius: 62 * u, fill: rgb("#f4f4f2"), stroke: (paint: ink, thickness: 0.5pt))
  // 内白
  draw.circle(P(398, 204), radius: 38 * u, fill: rgb("#fbfbf9"), stroke: (paint: gray, thickness: 0.4pt))
  // 环形晕滃短线
  for i in range(72) {
    let a = 2 * calc.pi * i / 72
    let k0 = 38 + 3 * calc.sin(i * 1.7)
    let k1 = 60 + 3 * calc.sin(i * 1.7 + 1)
    draw.line(
      P(396 + k0 * calc.cos(a), 202 + k0 * calc.sin(a)),
      P(396 + k1 * calc.cos(a), 202 + k1 * calc.sin(a)),
      stroke: (paint: gray, thickness: 0.28pt),
    )
  }
  // 环上挖沟（直条）
  draw.line(P(340, 100), P(340, 208), stroke: (paint: rgb("#444444"), thickness: 0.7pt))
  draw.line(P(342, 100), P(342, 208), stroke: (paint: rgb("#444444"), thickness: 0.35pt))
  draw.line(P(398, 140), P(398, 200), stroke: (paint: rgb("#444444"), thickness: 0.55pt))
  draw.line(P(410, 250), P(410, 292), stroke: (paint: rgb("#444444"), thickness: 0.55pt))

  // ---------- 左下虚线发掘区 ----------
  draw.line(P(82, 262), P(120, 338), stroke: (paint: ink, thickness: 0.5pt, dash: (2pt, 1.5pt)))
  // 周围短斜线
  for i in range(8) {
    let t = i / 7
    draw.line(P(80 - 10 * t, 262 + 62 * t), P(88 - 10 * t, 260 + 62 * t), stroke: (paint: gray, thickness: 0.3pt))
    draw.line(P(112 + 8 * t, 340 + 0), P(120 + 8 * t, 334 + 2 * t), stroke: (paint: gray, thickness: 0.3pt))
  }
  // 左下河岸边的低丘
  mound(82, 348, 22, 18, lines: 3, seed: 71, dense: 0.8)

  // ---------- 标题（右上） ----------
  draw.content(P(392, 34), text(size: 6.2pt, style: "italic")[平面图：], anchor: "center")
  draw.content(P(392, 43), text(size: 4.2pt)[MOST REMARKABLE], anchor: "center")
  draw.content(P(392, 52), text(size: 6.4pt)[MOUNDS 的 SHUSH.], anchor: "center")
  draw.content(P(392, 61), text(size: 4.6pt)[(古苏萨)], anchor: "center")
  draw.content(P(392, 71), text(size: 6.0pt, style: "italic")[含  浮雕 的  表面 Ground], anchor: "center")
  draw.line(P(312, 81), P(472, 81), stroke: (paint: gray, thickness: 0.3pt))
  draw.content(P(392, 88), text(size: 3.6pt)[由 Mr. Churchill & Mr. W. Kennett Loftus], anchor: "center")
  draw.content(P(392, 94), text(size: 3.6pt)[为  Association 的 ], anchor: "center")
  draw.content(P(392, 100), text(size: 3.6pt)[British Museum.], anchor: "center")

  // ---------- 比例尺 ----------
  draw.content(P(362, 114), text(size: 4.2pt)[比例尺 的 英尺], anchor: "center")
  draw.line(P(326, 118), P(398, 118), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(326, 116), P(326, 120), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(398, 116), P(398, 120), stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(362, 124), text(size: 3.6pt)[100], anchor: "center")

  // ---------- 图例（右下） ----------
  let leg = (
    ("1", "卫城"),
    ("2", "Mounds 的  宫殿"),
    ("3", "Great 平台"),
    ("4", "Ruin 的  ?"),
  )
  for (i, item) in leg.enumerate() {
    draw.content(P(300, 332 + i * 8), text(size: 4.6pt)[#item.at(0). #item.at(1)], anchor: "west")
  }
  // 线型说明
  draw.line(P(272, 362), P(292, 362), stroke: (paint: ink, thickness: 0.5pt))
  draw.content(P(296, 362), text(size: 3.8pt)[发掘 made 由 General Williams], anchor: "west")
  draw.line(P(272, 369), P(292, 369), stroke: (paint: ink, thickness: 0.5pt))
  draw.content(P(296, 369), text(size: 3.8pt)[M^r Loftus], anchor: "west")

  // ---------- 右下角署名 ----------
  draw.content(P(480, 368), text(size: 3.8pt)[W. J. & A. K. Johnston, Edin^r], anchor: "east")
})
