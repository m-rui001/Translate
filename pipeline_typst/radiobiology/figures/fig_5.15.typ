// =====================================================================
// 图 5.15 —— 乏氧与再增殖、再分布共同影响放疗结局（概念示意图）
// 原图：fig_5.15.png（617×563 px）
// 纯 CeTZ 手绘：四个椭圆节点 + 三个紫色粗箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 563
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
}

// 椭圆节点（折线近似，白底紫边）
#let node(cx, cy, rx, ry) = {
  let n = 72
  let pts = ()
  for i in range(n) {
    let a = i / n * 360deg
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, stroke: (paint: rgb("#9a4d9c"), thickness: 1.4pt), fill: white)
}

// 粗箭头：从 tail 指向 tip，带矩形杆与三角头
#let block-arrow(tail, tip, color: rgb("#8a2f8d"), shaft: 34, head: 86, hlen: 54) = {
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
  let p(a, b) = P(a, b)
  // 杆：tail 端到箭头底
  let s = shaft / 2
  let h = head / 2
  let poly = (
    p(x1 + nx * s, y1 + ny * s),
    p(bx + nx * s, by + ny * s),
    p(bx + nx * h, by + ny * h),
    p(x2, y2),
    p(bx - nx * h, by - ny * h),
    p(bx - nx * s, by - ny * s),
    p(x1 - nx * s, y1 - ny * s),
  )
  draw.line(..poly, close: true, fill: color, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 节点
  node(308, 72, 140, 64)
  node(308, 286, 140, 66)
  node(86, 452, 140, 92)
  node(508, 452, 140, 92)
  T(308, 72, [乏氧], size: 11pt, weight: "bold")
  T(308, 288, [放疗结局], size: 11pt, weight: "bold")
  T(86, 452, [再群体化], size: 11pt, weight: "bold")
  T(508, 452, [再分布], size: 11pt, weight: "bold")

  // 顶部向下箭头
  block-arrow((308, 128), (308, 226), shaft: 46, head: 92, hlen: 56)
  // 左下指向中心
  block-arrow((152, 390), (232, 318), shaft: 36, head: 78, hlen: 44)
  // 右下指向中心
  block-arrow((464, 390), (384, 318), shaft: 36, head: 78, hlen: 44)
})
