// =====================================================================
// 图 5.19 —— 肿瘤治疗失败（Treatment failure）的六大机制
// 原图：fig_5.19.png（934×876 px）
// 纯 CeTZ 手绘：中央白圆 + 六个紫色圆及指向中心的紫/黑描边箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 876
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 指向中心的块状箭头（紫色填充、黑色描边）
#let block-arrow(tail, tip, shaft: 30, head: 62, hlen: 34) = {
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
  draw.line(..poly, close: true, fill: rgb("#b04a9d"), stroke: (paint: black, thickness: 2.2pt))
}

// 紫圆 + 白色居中标签
#let node(cx, cy, r, label, size: 9pt) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#b04a9d"), stroke: none)
  T(cx, cy, label, size: size, fill: white, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  node(118, 240, 118, [肿瘤代谢])
  node(520, 145, 118, [肿瘤干细胞（CSCs）], size: 8.5pt)
  node(815, 375, 118, [DNA 修复])
  node(708, 604, 118, [细胞周期], size: 8pt)
  T(708, 632, [再分布], size: 8pt, fill: white, weight: "bold")
  node(396, 710, 118, [细胞外信号], size: 8pt)
  T(396, 738, [通路], size: 8pt, fill: white, weight: "bold")
  node(112, 512, 118, [上皮–间质], size: 8pt)
  T(112, 540, [转化], size: 8pt, fill: white, weight: "bold")

  // 中央圆
  draw.circle(P(468, 455), radius: 94 * u, fill: white, stroke: (paint: rgb("#8a2f8d"), thickness: 1.4pt))
  T(468, 455, [治疗失败], size: 9pt)

  // 六个向心箭头
  block-arrow((190, 268), (350, 372))
  block-arrow((505, 230), (492, 330))
  block-arrow((728, 394), (596, 420))
  block-arrow((640, 604), (556, 512))
  block-arrow((430, 640), (462, 554))
  block-arrow((160, 484), (348, 466))
})
