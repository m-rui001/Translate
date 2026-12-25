// ============================================================
// 图 21-2：六组 5 柱示例（柱高、编号标签与蓝色阈值线 y=4）
// 上排 3 组，下排 3 组；黑/白标签数字标出桶编号。坐标 849×469 像素。
// ============================================================
#set page(width: 849pt, height: 469pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 12.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray1 = rgb(225, 225, 225)
#let gray2 = rgb(150, 150, 150)
#let gray3 = rgb(100, 100, 100)
#let blue = rgb(35, 90, 200)

// 单组柱状图：heights 5 个柱高（0..8），labels 为标签数组，
// labels 元素为 (文本, 相对高度位置, 深底?) 或 none
#let bars(x0, y0, heights, labels) = {
  let ytop = y0 - 148
  draw.line(P(x0, y0), P(x0, ytop), stroke: 1.3pt + black)
  draw.line(P(x0, y0), P(x0 + 210, y0), stroke: 1.3pt + black)
  for k in range(5) {
    let y = y0 - 148 * k * 2 / 8
    draw.line(P(x0 - 4, y), P(x0, y), stroke: 1pt + black)
    draw.content(P(x0 - 6, y), anchor: "east", text(size: 12pt)[#(k * 2)])
  }
  for k in range(5) {
    let bx = x0 + 12 + k * 39
    let h = 148 * heights.at(k) / 8
    draw.rect(P(bx, y0 - h), P(bx + 32, y0), fill: gray2, stroke: 0.5pt + white)
  }
  // 蓝色阈值线 y=4
  draw.line(P(x0 + 2, y0 - 148 * 4 / 8), P(x0 + 205, y0 - 148 * 4 / 8), stroke: 2pt + blue)
  // 标签
  for lab in labels {
    if lab != none {
      let (txt, bx, by, dark) = lab
      if dark {
        draw.rect(P(bx - 9, by - 8), P(bx + 9, by + 8), fill: rgb(30, 30, 30), stroke: none)
        draw.content(P(bx, by), anchor: "center", text(size: 11pt, fill: white, weight: "bold")[#txt])
      } else {
        draw.content(P(bx, by), anchor: "center", text(size: 11pt, weight: "bold")[#txt])
      }
    }
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 469), fill: white, stroke: none)

  // 各柱 x 位置基准：面板起始 x 为 32 / 340 / 646（顶部）；底部 32 / 340 / 646
  // ---------- 上排左 ----------
  // heights 4,5,5,1.5,1.5 标签 0,1,2,3,4
  bars(32, 186, (4.0, 5.0, 5.0, 1.5, 1.5), (
    ("0", 78, 170, false), ("1", 117, 80, false), ("2", 156, 80, false),
    ("3", 195, 160, false), ("4", 234, 174, true),
  ))
  // ---------- 上排中 ----------
  bars(340, 186, (5.0, 5.0, 4.5, 1.5, 3.2), (
    ("1", 386, 90, false), ("2", 425, 94, false), ("0", 464, 100, false),
    ("3", 503, 164, false), ("4", 542, 160, true),
  ))
  // ---------- 上排右 ----------
  bars(646, 186, (5.0, 4.5, 2.5, 4.0, 4.2), (
    ("2", 692, 92, false), ("0", 731, 102, false), ("1", 770, 140, false),
    ("1", 809, 132, false), ("3", 826, 172, true),
  ))
  // 顶排右侧的 0 号黑块
  draw.content(P(836, 158), anchor: "center", text(size: 11pt, weight: "bold")[0])

  // ---------- 下排左 ----------
  bars(32, 428, (4.5, 3.3, 4.0, 4.0, 4.0), (
    ("0", 78, 392, false), ("2", 117, 400, false), ("1", 156, 380, false),
    ("3", 195, 380, false), ("4", 234, 374, true),
  ))
  // ---------- 下排中 ----------
  bars(340, 428, (3.5, 4.0, 4.0, 4.0, 4.0), (
    ("0", 386, 404, false), ("2", 425, 372, false), ("1", 464, 392, false),
    ("3", 503, 396, false), ("4", 542, 374, true),
  ))
  // ---------- 下排右 ----------
  bars(646, 428, (4.0, 3.8, 4.0, 4.0, 4.0), (
    ("0", 692, 390, false), ("2", 731, 384, false), ("1", 770, 380, false),
    ("3", 809, 394, false), ("4", 836, 376, true),
  ))

  draw.line(P(14, 448), P(836, 448), stroke: 4pt + rgb(0, 71, 49))
})
