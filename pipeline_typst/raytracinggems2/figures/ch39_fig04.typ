// ============================================================
// 图 39-4：条件概率分布表、边缘分布与逆边缘分布示意（853×390 像素）
// 左侧 3×6 条件概率表（每格对角线分隔分子/分母）、中间边缘分布列、
// 右侧 3D 条件分布薄片与逆边缘采样箭头；上方为采样图例。
// ============================================================
#set page(width: 853pt, height: 390pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 11pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(31, 159, 72)
#let lgray = rgb(238, 238, 238)

// 单格：底色 + 对角线 + 左上/右下概率文字
#let prob-cell(x, y, w, h, fill, num, den) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: rgb(fill, fill, fill), stroke: 2pt + black)
  draw.line(P(x, y + h), P(x + w, y), stroke: (paint: black, thickness: 1.1pt, dash: (4pt, 3.5pt)))
  draw.content(P(x + 5, y + 5), anchor: "north-west", text(size: 11pt)[#num])
  draw.content(P(x + w - 4, y + h - 3), anchor: "south-east", text(size: 11pt)[#den])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(853, 390), fill: white, stroke: none)

  // ---------- 顶部图例 ----------
  draw.line(P(16, 17), P(72, 17), stroke: 3.5pt + green, mark: (end: "stealth", scale: 0.7, fill: green))
  draw.content(P(80, 20), anchor: "west", text(size: 11pt)[反转样本])
  draw.line(P(16, 43), P(72, 43), stroke: (paint: green, thickness: 3.5pt, dash: (7pt, 5pt)))
  draw.content(P(80, 46), anchor: "west", text(size: 11pt)[随机样本])
  // PDF/CDF 小图例
  draw.rect(P(180, 16), P(206, 48), fill: white, stroke: 1.2pt + black)
  draw.line(P(180, 48), P(206, 16), stroke: (paint: black, thickness: 1pt, dash: (3pt, 3pt)))
  draw.line(P(180, 32), P(206, 32), stroke: 1.2pt + black)
  draw.content(P(212, 26), anchor: "west", text(size: 12pt)[PDF])
  draw.content(P(212, 44), anchor: "west", text(size: 12pt)[CDF])
  // 上方长黑箭头
  draw.line(P(55, 61), P(400, 61), stroke: 3pt + black, mark: (end: "triangle", scale: 0.8, fill: black))
  // 左侧向下的黑箭头
  draw.line(P(30, 75), P(30, 262), stroke: 3pt + black, mark: (end: "triangle", scale: 0.8, fill: black))

  // ---------- 左侧条件概率表 ----------
  let xs = (54, 112, 170, 228, 286, 344, 401)
  let ys = (79, 137, 195, 253)
  let fills = (
    (103, 105, 95, 234, 237, 112),
    (113, 112, 255, 202, 111, 112),
    (112, 112, 112, 112, 112, 112),
  )
  let nums = (
    ("1/8", "1/8", "1/8", "2/8", "2/8", "1/8"),
    ("1/9", "1/9", "3/9", "2/9", "1/9", "1/9"),
    ("1/6", "1/6", "1/6", "1/6", "1/6", "1/6"),
  )
  let dens = (
    ("1/8", "2/8", "3/8", "5/8", "7/8", "8/8"),
    ("1/9", "2/9", "5/9", "7/9", "8/9", "9/9"),
    ("1/6", "2/6", "3/6", "4/6", "5/6", "6/6"),
  )
  for r in range(3) {
    for c in range(6) {
      prob-cell(xs.at(c), ys.at(r), 58, 58, fills.at(r).at(c), nums.at(r).at(c), dens.at(r).at(c))
    }
  }
  // 中间边缘分布列
  let mnums = ("8/23", "9/23", "6/23")
  let mdens = ("8/23", "17/23", "23/23")
  let mfills = (182, 253, 112)
  for r in range(3) {
    prob-cell(413, ys.at(r), 58, 58, mfills.at(r), mnums.at(r), mdens.at(r))
  }

  // ---------- 绿色采样路径（表上） ----------
  // 横贯表中部的绿色虚线（随机采样）
  draw.line(P(54, 114), P(470, 114), stroke: (paint: green, thickness: 2.2pt, dash: (7pt, 6pt)))
  // 两段绿色实线弧形箭头（逆变换采样）
  draw.bezier(P(54, 104), P(200, 104), P(108, 70), P(152, 70), stroke: 3pt + green,
    mark: (end: "stealth", scale: 0.7, fill: green))
  draw.bezier(P(200, 104), P(305, 104), P(236, 70), P(276, 70), stroke: 3pt + green,
    mark: (end: "stealth", scale: 0.7, fill: green))
  // 边缘列旁的绿色弧形箭头
  draw.bezier(P(468, 250), P(487, 98), P(512, 205), P(510, 130), stroke: 3.5pt + green,
    mark: (end: "stealth", scale: 0.75, fill: green))

  // ---------- 右侧 3D 条件分布薄片 ----------
  // 外框（灰色）
  let tl = (547, 46)
  let tr = (690, 46)
  let br = (745, 252)
  let bl = (562, 252)
  draw.line(..(P(tl.at(0), tl.at(1)), P(tr.at(0), tr.at(1)), P(br.at(0), br.at(1)), P(bl.at(0), bl.at(1))),
    close: true, fill: rgb(150, 150, 150), stroke: 1.6pt + black)
  // 内部两个白色可采样区域（条件分布中的白格）
  draw.line(..(P(575, 68), P(640, 68), P(668, 232), P(590, 232)), close: true, fill: white, stroke: none)
  draw.line(..(P(651, 68), P(680, 68), P(704, 232), P(668, 232)), close: true, fill: white, stroke: none)
  // 行分界与内部结构线
  draw.line(P(556, 79), P(712, 79), stroke: 1.3pt + black)
  draw.line(P(568, 155), P(726, 155), stroke: 1.3pt + black)
  draw.line(P(560, 224), P(737, 224), stroke: 1.3pt + black)
  draw.line(P(646, 68), P(670, 232), stroke: 1.3pt + black)
  draw.line(P(575, 68), P(590, 232), stroke: 1.3pt + black)
  draw.line(P(680, 68), P(704, 232), stroke: 1.3pt + black)

  // 薄片左右标签
  draw.content(P(498, 72), anchor: "east", text(size: 12pt)[7/8 ...])
  draw.content(P(500, 128), anchor: "east", text(size: 12pt)[5/8 ...])
  draw.content(P(500, 198), anchor: "east", text(size: 12pt)[3/8 ...])
  draw.content(P(505, 246), anchor: "east", text(size: 12pt)[0/8 ...])
  draw.content(P(700, 62), anchor: "west", text(size: 12pt)[... 7/9])
  draw.content(P(708, 128), anchor: "west", text(size: 12pt)[... 5/9])
  draw.content(P(712, 208), anchor: "west", text(size: 12pt)[... 2/9])
  draw.content(P(742, 248), anchor: "west", text(size: 12pt)[... 0/6])

  // 表与薄片之间的黑色指向箭头
  draw.line(P(540, 248), P(571, 188), stroke: 2.6pt + black, mark: (end: "triangle", scale: 0.8, fill: black))
  // 3D 薄片上的绿色虚线 + 实线箭头
  draw.line(P(575, 266), P(575, 170), stroke: (paint: green, thickness: 2.6pt, dash: (7pt, 6pt)))
  draw.line(P(575, 170), P(598, 170), stroke: (paint: green, thickness: 2.6pt, dash: (7pt, 6pt)))
  draw.line(P(598, 170), P(562, 103), stroke: 3pt + green, mark: (end: "stealth", scale: 0.75, fill: green))

  // 底部横向轴与刻度
  draw.line(P(560, 270), P(760, 270), stroke: 2.4pt + black, mark: (end: "triangle", scale: 0.8, fill: black))
  for (x, lab) in ((585, "0/23"), (648, "8/23"), (708, "17/23"), (755, "23/23")) {
    draw.line(P(x, 256), P(x, 268), stroke: (paint: black, thickness: 1.4pt, dash: (2pt, 2pt)))
    draw.content(P(x, 282), anchor: "north", text(size: 11pt)[#lab])
  }

  // 标题
  draw.content(P(190, 305), anchor: "center", text(size: 15pt)[条件概率分布])
  draw.content(P(442, 292), anchor: "center", text(size: 14pt)[边缘概率分布])
  draw.content(P(640, 342), anchor: "center", text(size: 15pt)[逆边缘分布])
  draw.content(P(795, 150), anchor: "center", text(size: 15pt)[条件概率分布])

  // 底部绿色分隔线
  draw.line(P(14, 374), P(836, 374), stroke: 5pt + rgb(0, 71, 49))
})
