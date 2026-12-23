// =====================================================================
// 图 4.76 —— 温度升高过程中 O/W 乳液体系的相态变化（5 个连续状态照片）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_76.png（704×482 px）
//
// 内容：
//   * 顶部“Temperature →”箭头与五个状态标签（带物相符号上划线）：
//       2̄ Region | 2/3̄ Transition | 3 ph Region | 3/2̄ Transition | 2̄ Region
//   * 五幅竖直毛细管照片（矢量示意近似）：右侧为与照片等高的相态色条
//       （黄=Oil phase，灰=Emulsion phase，白+层纹=Dense surf. layer，蓝=Water phase）；
//   * 底部图例：Oil phase / Emulsion phase / Dense surf. layer / Water phase。
// 照片为矢量渐变示意近似，位置、尺寸、色条分段与标注逐一对应原图。
// 坐标沿用原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 704
#set page(width: W * 1cm, height: 482 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#231F20")
#let c-yel = rgb("#FDB929")
#let c-grey = rgb("#BBBEC1")
#let c-grey-bd = rgb("#9A9C9F")
#let c-blue = rgb("#0EAEE5")
#let c-w = rgb("#FFFFFF")

// 面板几何常量：5 幅 126×261 的面板，y=146..407，右侧色条宽 39 px
#let px0 = (13, 150, 287, 424, 561)
#let py0 = 146
#let py1 = 407
#let sbw = 39
#let sw = 126 // 面板宽

// 色条分段：(顶端, 底端, 颜色/类型)
#let segs = (
  ((148, 151, "Y"), (152, 405, "G")),
  ((148, 241, "Y"), (243, 263, "W"), (264, 277, "D"), (278, 370, "G"), (372, 405, "B")),
  ((148, 239, "Y"), (240, 353, "G"), (355, 405, "B")),
  ((148, 234, "Y"), (236, 330, "G"), (331, 353, "D"), (354, 405, "B")),
  ((148, 398, "G"), (399, 405, "B")),
)

// 色条填充
#let bar(x0, x1, ya, yb, kind) = {
  let fill = if kind == "Y" { c-yel } else if kind == "G" { c-grey } else if kind == "B" { c-blue } else { c-w }
  draw.rect(P(x0, ya), P(x1, yb), fill: fill, stroke: none)
  if kind == "D" {
    // 密堆积表面活性剂层：白底 + 若干水平细线 + 两行短划虚线
    draw.rect(P(x0, ya), P(x1, yb), fill: c-w, stroke: none)
    let ym = (ya + yb) / 2
    for dy in (-2.5, 2.5) {
      draw.line(P(x0 + 2, ym + dy), P(x1 - 2, ym + dy), stroke: (paint: c-grey-bd, thickness: 0.5pt))
    }
    for row in (-6, 0, 6) {
      for i in range(7) {
        let xx = x0 + 4 + i * 5
        draw.line(P(xx, ym + row), P(xx + 2.5, ym + row), stroke: (paint: c-grey-bd, thickness: 0.8pt))
      }
    }
  }
}

// ---------------------------------------------------------------------
// 五幅毛细管照片的矢量示意近似
// ---------------------------------------------------------------------
#let photo(idx, x0, y0, y1, w) = {
  // 照片矩形区域：x0..x0+w
  let g = if idx == 0 {
    gradient.linear(rgb("#9A5B4A"), rgb("#7C4034"), rgb("#8A4A3C"), angle: -90deg)
  } else if idx == 1 {
    gradient.linear(rgb("#C9C8BE"), rgb("#2B1E19"), rgb("#6B3A1E"), angle: -90deg)
  } else if idx == 2 {
    gradient.linear(rgb("#C4C6BA"), rgb("#231713"), rgb("#9A6424"), angle: -90deg)
  } else if idx == 3 {
    gradient.linear(rgb("#6E5C3A"), rgb("#4A1F13"), rgb("#8A4A2A"), angle: -90deg)
  } else {
    gradient.linear(rgb("#B65B4E"), rgb("#EBC9B4"), rgb("#FFF6EC"), angle: -90deg)
  }
  draw.rect(P(x0, y0), P(x0 + w, y1), fill: g, stroke: none)

  // 各照片的典型明暗带/界面（位置按原图取样）
  if idx == 1 {
    // 上：玻璃塞/空气（灰绿），中：白乳状层，下：深色乳液、底部橙色
    draw.rect(P(x0 + 4, y0 + 2), P(x0 + w - 4, 212), fill: gradient.linear(rgb("#CFD2CC"), rgb("#7F8A86"), rgb("#B8B8AC"), angle: -90deg), stroke: none)
    draw.rect(P(x0 + 4, 214), P(x0 + w - 4, 238), fill: rgb("#EFE9DC").transparentize(20%), stroke: none)
    draw.rect(P(x0 + 4, 250), P(x0 + w - 4, 372), fill: rgb("#221612").transparentize(15%), stroke: none)
    draw.rect(P(x0 + 4, 376), P(x0 + w - 4, y1 - 4), fill: rgb("#B56B22").transparentize(20%), stroke: none)
  } else if idx == 2 {
    draw.rect(P(x0 + 4, y0 + 2), P(x0 + w - 4, 198), fill: gradient.linear(rgb("#D5D8D2"), rgb("#8A948C"), rgb("#C9C9BC"), angle: -90deg), stroke: none)
    draw.rect(P(x0 + 4, 202), P(x0 + w - 4, 352), fill: rgb("#1C1310").transparentize(15%), stroke: none)
    draw.rect(P(x0 + 4, 356), P(x0 + w - 4, y1 - 4), fill: rgb("#B27B2C").transparentize(25%), stroke: none)
  } else if idx == 3 {
    draw.rect(P(x0 + 8, 212), P(x0 + w - 6, 340), fill: rgb("#4A1B10").transparentize(25%), stroke: none)
    draw.rect(P(x0 + 8, 342), P(x0 + w - 6, y1 - 6), fill: rgb("#C08A54").transparentize(35%), stroke: none)
  } else if idx == 4 {
    draw.rect(P(x0 + 6, y0 + 4), P(x0 + w - 6, 196), fill: rgb("#B24E46").transparentize(30%), stroke: none)
    draw.rect(P(x0 + 6, 200), P(x0 + w - 6, y1 - 6), fill: gradient.linear(rgb("#F2D6C2"), rgb("#FFF4E7"), rgb("#FFFFFF"), angle: -90deg), stroke: none)
  } else {
    // p1：整管红棕色乳液，几条纵向流纹
    for i in range(5) {
      let xx = x0 + 16 + i * 14
      draw.line(P(xx, y0 + 8), P(xx + 2, y1 - 8), stroke: (paint: rgb("#B07462").transparentize(60%), thickness: 4pt))
    }
  }
  // 竖直细纹（模拟玻璃管反光）
  draw.line(P(x0 + 10, y0 + 6), P(x0 + 10, y1 - 6), stroke: (paint: rgb("#FFFFFF").transparentize(82%), thickness: 1.4pt))
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(704, 482), fill: white, stroke: none)

  // ------------------- 顶部：温度箭头 -------------------
  draw.content(P(349, 20), anchor: "center", text(size: 13.5pt, fill: c-ink)[Temperature])
  draw.line(P(253, 43), P(435, 43), stroke: 1pt + c-ink)
  draw.line(P(442, 43), P(430, 36), stroke: 1pt + c-ink)
  draw.line(P(442, 43), P(430, 50), stroke: 1pt + c-ink)

  // ------------------- 状态标签（两行 + 2 的上/下划线） -------------------
  // 第一行：物相符号；原图中前两个的“2”为下划线（2̲、2̲/3），
  // 后两个的“2”为上划线（3/2̄、2̄），均只画在数字 2 上。
  let sym = (
    (75, "2", (69, 81), "under"),
    (214.5, "2/3", (196, 210), "under"),
    (358, "3 ph", none, none),
    (491, "3/2", (497, 509), "over"),
    (613.5, "2", (608, 619), "over"),
  )
  for (cx, s, bar, pos) in sym {
    draw.content(P(cx, 78), anchor: "center", text(size: 13.5pt, fill: c-ink, s))
    if bar != none {
      let ly = if pos == "under" { 91 } else { 66 }
      draw.line(P(bar.at(0), ly), P(bar.at(1), ly), stroke: (paint: c-ink, thickness: 1.3pt))
    }
  }
  // 第二行：区域/过渡
  let names = ((73, "Region"), (206, "Transition"), (345.5, "Region"), (485, "Transition"), (611, "Region"))
  for (cx, s) in names {
    draw.content(P(cx, 108), anchor: "center", text(size: 13.5pt, fill: c-ink, s))
  }
  // 标签下方横线
  draw.line(P(14, 127), P(684, 127), stroke: 0.9pt + c-ink)

  // ------------------- 五幅照片 + 右侧相态色条 -------------------
  for i in range(5) {
    let x0 = px0.at(i)
    let photo-x1 = x0 + sw - sbw // 照片占右侧色条以左
    photo(i, x0, py0, py1, sw - sbw)
    // 色条（宽 39 px：x0+86 .. x0+125）
    for seg in segs.at(i) {
      bar(x0 + sw - sbw, x0 + sw - 1, seg.at(0), seg.at(1), seg.at(2))
    }
    // 面板外框
    draw.rect(P(x0, py0), P(x0 + sw, py1), fill: none, stroke: 0.9pt + rgb("#6B6B6B"))
  }

  // ------------------- 底部图例 -------------------
  // Oil phase（黄）
  draw.rect(P(14, 423), P(50, 460), fill: c-yel, stroke: none)
  draw.content(P(65, 431), anchor: "west", text(size: 13.5pt, fill: c-ink)[Oil])
  draw.content(P(65, 458), anchor: "west", text(size: 13.5pt, fill: c-ink)[phase])
  // Emulsion phase（灰）
  draw.rect(P(173, 423), P(209, 460), fill: c-grey, stroke: none)
  draw.content(P(224, 431), anchor: "west", text(size: 13.5pt, fill: c-ink)[Emulsion])
  draw.content(P(224, 458), anchor: "west", text(size: 13.5pt, fill: c-ink)[phase])
  // Dense surf. layer（层纹图标）
  draw.rect(P(355, 432), P(391, 452), fill: c-w, stroke: 0.5pt + rgb("#9A9C9F"))
  for row in (437, 442, 447) {
    for i in range(6) {
      let xx = 357 + i * 5.5
      draw.line(P(xx, row), P(xx + 3, row), stroke: (paint: rgb("#9A9C9F"), thickness: 0.6pt))
    }
  }
  draw.content(P(400, 431), anchor: "west", text(size: 13.5pt, fill: c-ink)[Dense surf.])
  draw.content(P(400, 458), anchor: "west", text(size: 13.5pt, fill: c-ink)[layer])
  // Water phase（蓝）
  draw.rect(P(576, 423), P(612, 460), fill: c-blue, stroke: none)
  draw.content(P(627, 431), anchor: "west", text(size: 13.5pt, fill: c-ink)[Water])
  draw.content(P(627, 458), anchor: "west", text(size: 13.5pt, fill: c-ink)[phase])
})
