// 图 7.3：通道内气液分层分布与抛物线速度型（上：基准；下：标出通道宽 l 与平均流量截面 ⟨w⟩）
// 浅蓝为液相，上层深蓝、下层橙色为不同相区；黑色抛物线为速度分布 u(z)，竖直向上箭头为电流 i。原图 1117 × 607 px
#set page(width: 15cm, height: 15 * 607 / 1117 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 20pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1117
#let H = 607
#let CW = 15
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-l1 = rgb("#bcd6ed")
#let c-l2 = rgb("#ddebf6")
#let c-or = rgb("#f4b68c")

#let _arrow(a, b, thickness: 2.2pt, scale: 1.25) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}
#let _darrow(a, b, thickness: 2.6pt, scale: 1.35) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: scale),
           end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

// 单个通道面板（y0 为通道顶边，高度 230）
#let panel(y0, lower-marks: false) = {
  let yb = y0 + 230
  draw.rect(P(110, y0), P(1000, yb), fill: c-l2, stroke: none)
  // 上层深蓝楔形（左侧竖直、向右变薄）
  draw.line(P(226, y0 + 62), P(1000, y0), P(1000, y0 + 76), close: true, fill: c-l1, stroke: none)
  // 下层橙色楔形（左侧厚、向右薄）
  draw.line(P(110, y0 + 115), P(1000, y0 + 168), P(1000, y0 + 230), P(110, yb), close: true,
    fill: c-or, stroke: none)
  // 外框
  draw.rect(P(110, y0), P(1000, yb), stroke: 2.4pt + c-ink)

  // 抛物线速度分布：最大速度在通道中部
  let prof = range(0, 41).map(i => {
    let t = i / 40
    let yy = y0 + 230 * t
    let xx = 110 + 250 * 4 * t * (1 - t)
    (xx, yy)
  })
  draw.line(..prof.map(((a, b)) => P(a, b)), stroke: 3.0pt + c-ink)

  // 速度箭头（自左壁指向分布曲线，取 6 个高度）
  for i in range(0, 6) {
    let t = (i + 0.5) / 6
    let yy = y0 + 230 * t
    let xx = 110 + 250 * 4 * t * (1 - t) - 4
    _arrow(P(112, yy), P(xx, yy), thickness: 2.0pt, scale: 1.05)
  }

  // 电流箭头 i（竖直向上，位于通道右侧）
  _arrow(P(610, y0 + 190), P(610, y0 - 16), thickness: 3.0pt, scale: 1.5)
  draw.content(P(654, y0 + 48), text(size: 26pt, style: "italic")[i], anchor: "center")

  if lower-marks {
    // 通道宽 l：竖直双向箭头
    _darrow(P(88, y0), P(88, yb), thickness: 2.8pt, scale: 1.4)
    draw.content(P(52, y0 + 115), text(size: 26pt, style: "italic")[l], anchor: "center")
    // 两条竖直虚线（⟨w⟩ 截面与楔形尖端）
    let dash = (paint: c-ink, thickness: 2.4pt, dash: (10pt, 8pt))
    draw.line(P(196, y0), P(196, yb), stroke: dash)
    draw.line(P(244, y0), P(244, yb), stroke: dash)
    draw.content(P(220, yb + 42), text(size: 24pt)[$〈w〉$], anchor: "center")
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 上面板：仅标出速度型 w(x)
  panel(24)
  draw.content(P(485, 140), text(size: 24pt, style: "italic")[w(x)], anchor: "center")

  // 下面板：标出 l、⟨w⟩
  panel(304, lower-marks: true)
})
