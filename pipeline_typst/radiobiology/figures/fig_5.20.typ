// =====================================================================
// 图 5.20 —— 放射耐受（Resistance to radiation）相关信号通路与抑癌基因
// 原图：fig_5.20.png（934×607 px）
// 纯 CeTZ 手绘：五个椭圆节点 + 四个红色黑边块状箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 607
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8.5pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 椭圆
#let ell(cx, cy, rx, ry, fill, stroke: rgb("#c0c0c0"), label: "", size: 9pt, tfill: black) = {
  let n = 80
  let pts = ()
  for i in range(n) {
    let a = i / n * 360deg
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: (paint: stroke, thickness: 2pt))
  if label != "" { T(cx, cy, label, size: size, fill: tfill) }
}

// 红色块状箭头（黑色描边）
#let block-arrow(tail, tip, shaft: 38, head: 74, hlen: 40) = {
  let (x1, y1) = tail
  let (x2, y2) = tip
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  let bx = x2 - ux * hlen
  let by = y2 - uy * hlen
  let s = shaft / 2
  let h = head / 2
  let poly = (
    P(x1 + nx * s, y1 + ny * s), P(bx + nx * s, by + ny * s),
    P(bx + nx * h, by + ny * h), P(x2, y2),
    P(bx - nx * h, by - ny * h), P(bx - nx * s, by - ny * s), P(x1 - nx * s, y1 - ny * s),
  )
  draw.line(..poly, close: true, fill: rgb("#ff2d2d"), stroke: (paint: black, thickness: 2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 四个外围椭圆
  ell(475, 75, 112, 48, rgb("#a8c8e8"), label: [抑癌基因 LKB1], size: 8.5pt)
  ell(126, 315, 112, 52, rgb("#b04a9d"), label: [PI3K/AKT 通路], size: 8.5pt, tfill: white)
  ell(825, 315, 112, 52, rgb("#8e3a96"), label: [Ras 通路], size: 8.5pt, tfill: white)
  ell(475, 540, 112, 50, rgb("#4472c4"), label: [抑癌基因 PTEN], size: 8.5pt)
  // 中央白椭圆
  ell(475, 315, 128, 52, white, stroke: rgb("#5b9bd5"), label: [放射抗拒], size: 9pt)

  // 四个红箭头指向中央
  block-arrow((475, 130), (475, 258), shaft: 34, head: 70, hlen: 40)
  block-arrow((250, 315), (336, 315), shaft: 34, head: 70, hlen: 40)
  block-arrow((700, 315), (614, 315), shaft: 34, head: 70, hlen: 40)
  block-arrow((475, 485), (475, 372), shaft: 34, head: 70, hlen: 40)
})
