// 图 17.1  研究者进行数据共享时最常见的问题（n = 7,719，按学科分组）
#set page(width: 15cm, height: 8.46cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let PXW = 1397
#let PXH = 788
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let base-y = 679.0
#let scale = 0.40
#let yv(v) = base-y - v * scale

#let c-teal = rgb(22, 172, 176)
#let c-yellow = rgb(210, 212, 18)
#let c-orange = rgb(232, 126, 34)
#let c-purple = rgb(150, 120, 186)
#let c-gray = rgb(75, 75, 75)
#let c-cols = (c-teal, c-yellow, c-orange, c-purple, c-gray)

// 六类问题：标签（分行）、数据（医/生/理/地/其他）、上方百分比
#let cats = (
  (lab: ("缺乏时间", "存储数据"), vals: (671, 782, 130, 92, 420), pct: "26%", px: 180),
  (lab: ("以清晰有用", "的方式整理", "数据"), vals: (1085, 1330, 250, 180, 679), pct: "46%", px: 470),
  (lab: ("不清楚该用", "哪个仓库"), vals: (985, 751, 172, 132, 432), pct: "33%", px: 655),
  (lab: ("不确定版权", "与许可", "问题"), vals: (1125, 878, 173, 146, 538), pct: "37%", px: 870),
  (lab: ("数据共享", "成本"), vals: (573, 515, 84, 79, 287), pct: "19%", px: 1120),
  (lab: ("其他",), vals: (183, 157, 21, 13, 105), pct: "6%", px: 1260),
)
// 每组 5 根柱的起始 x
#let gx = (88, 302, 519, 736, 953, 1167)

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 浅蓝背景区域
  rect(P(45, 128), P(1348, 688), fill: rgb(237, 243, 250), stroke: none)

  // 数据共享挑战蓝色横幅
  line(P(40, 42), P(310, 42), P(280, 112), P(40, 112), close: true, fill: rgb(34, 130, 190), stroke: none)
  content(P(170, 62), text(size: fs(36), fill: white, weight: "bold")[数据共享])
  content(P(150, 96), text(size: fs(36), fill: white, weight: "bold")[面临的挑战])

  // 图例（两行）
  let leg = (("医学科学", 0, 445, 60), ("生物科学", 1, 690, 60), ("物理科学", 2, 930, 60),
             ("地球科学", 3, 445, 94), ("其他科学", 4, 690, 94))
  for (s, ci, lx, ly) in leg {
    rect(P(lx, ly), P(lx + 22, ly + 22), fill: c-cols.at(ci), stroke: none)
    content(P(lx + 32, ly + 11), anchor: "west", text(size: fs(24))[#s])
  }

  // 六组柱与竖排数值
  for (ci, c) in cats.enumerate() {
    for (k, v) in c.vals.enumerate() {
      let x = gx.at(ci) + k * 38
      let top = yv(v)
      rect(P(x, top), P(x + 25, base-y), fill: c-cols.at(k), stroke: none)
      // 竖排数字标签
      content(P(x + 12, top - 10), anchor: "south", angle: -90deg,
        text(size: fs(22), weight: "bold")[#v])
    }
    // 百分比标注
    content(P(c.px, 160), text(size: fs(26), fill: rgb(52, 130, 190), weight: "bold")[#("(" + c.pct + "*)" )])
    // 横轴分类标签
    for (li, s) in c.lab.enumerate() {
      content(P(gx.at(ci) + 75, 706 + li * 23), text(size: fs(22), fill: rgb(110, 110, 110))[#s])
    }
  }

  // 右侧说明文字
  let note = ("*数据共享的主要挑战是", "将数据整理得清晰", "且有用。")
  for (i, s) in note.enumerate() {
    content(P(1020, 200 + i * 34), anchor: "west", text(size: fs(26), fill: rgb(52, 130, 190), weight: "bold")[#s])
  }
})
