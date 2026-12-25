// ─────────────────────────────────────────────────────────────────────────────
// 图 22.4  富营养化相关事件链及其对自由生活生物与寄生虫效应的概念模型
//   三列流程：左列为营养输入引发的初级生产、底栖无脊椎动物与营养级传递；
//   中列为有害藻华（HABs）—毒性—宿主免疫/寄生虫的混合效应；
//   右列为过量营养输入导致的进一步初级生产、分层缺氧、底栖无脊椎动物减少与寄生虫传播方式改变。
//   青绿色块箭头表示事件链方向；文字位置与箭头坐标均按原图像素量取。
// ─────────────────────────────────────────────────────────────────────────────
#set page(width: 13.0cm, height: 8.32cm, margin: 0pt)
#set text(font: "Arial", size: 6.8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1069
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))

#let cTeal = rgb("#56c9c4")

// 实心块箭头：tail → tip，杆宽 w、头宽 hw、头长 hl
#let blockArrow(tx, ty, px, py, w: 13.0, hw: 17.0, hl: 30.0) = {
  let dx = px - tx
  let dy = py - ty
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let nx = -uy
  let ny = ux
  let bx = px - ux * hl
  let by = py - uy * hl
  let q = w / 2
  let h = hw
  let pts = (
    (tx + nx * q, ty + ny * q),
    (bx + nx * q, by + ny * q),
    (bx + nx * h, by + ny * h),
    (px, py),
    (bx - nx * h, by - ny * h),
    (bx - nx * q, by - ny * q),
    (tx - nx * q, ty - ny * q),
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: cTeal, stroke: none)
}

#let lab(x, y, s, size: 6.8pt, weight: "regular", anchor: "west") = draw.content(
  P(x, y), text(size: size, weight: weight, s), anchor: anchor)

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -8.32cm), fill: white, stroke: none)

  // 标题
  lab(835, 42, [富营养化], size: 16pt, weight: "bold", anchor: "center")

  // ── 块箭头 ──
  blockArrow(266, 154.5, 1106, 154.5, w: 16, hw: 23, hl: 46)     // Nutrient input → Excess nutrient input
  blockArrow(1115, 192, 862, 330, w: 15, hw: 23, hl: 48)         // Excess nutrient input → HABs
  // 左列竖直箭头
  for y in (198, 407, 615, 825) { blockArrow(124.5, y, 124.5, y + 72) }
  // 中列竖直箭头
  for y in (372, 547, 756) { blockArrow(741.5, y, 741.5, y + 72) }
  // 右列竖直箭头
  for y in (198, 407, 615, 825) { blockArrow(1284.5, y, 1284.5, y + 72) }

  // ── 左列文字 ──
  lab(12, 150, [营养盐输入])
  lab(12, 312, [初级生产力])
  lab(12, 345, [增加])
  lab(12, 518, [底栖无脊椎动物])
  lab(12, 552, [（含软体动物）增殖])
  lab(12, 722, [吸引脊椎动物捕食者])
  lab(12, 756, [（鸟类、哺乳类）])
  lab(12, 935, [促进经食物链传播的])
  lab(12, 968, [寄生虫，尤其异源寄生虫])

  // ── 中列文字 ──
  lab(680, 310, [有害藻华])
  lab(680, 478, [毒性])
  lab(680, 650, [对宿主免疫的])
  lab(680, 684, [混合效应])
  lab(680, 855, [对寄生虫的])
  lab(680, 890, [混合效应])

  // ── 右列文字 ──
  lab(1133, 150, [营养盐过量输入])
  lab(1133, 312, [初级生产力进一步])
  lab(1133, 345, [增加])
  lab(1133, 510, [水体分层与])
  lab(1133, 543, [底层缺氧])
  lab(1133, 740, [底栖无脊椎动物减少])
  lab(1133, 918, [以底栖动物为中间宿主的])
  lab(1133, 953, [寄生虫传播减少；])
  lab(1133, 988, [优势寄生虫转而利用])
  lab(1133, 1023, [浮游动物中间宿主])
})
