// ── 图 7.4 表观竞争（Apparent competition）示意图 ──────────────────────────
// 同一个捕食者/寄生虫 P 通过两条支路分别作用于两个资源/宿主种群 SP1、SP2。
// 左支路：P 释放"直接效应/间接效应"箭头，SP1 受到上行促进（黑箭头向上），
//          并经紫色弧形箭头与青绿色斜箭头作用于 P 与 SP1；右支路：SP2 受下行
//          抑制（白底空心箭头向下），与 P 之间为青绿色斜箭头。
// 原图 600×631，坐标沿用原图像素（左上原点）；页面宽 8.6 cm，保持原宽高比。
#set page(width: 9.2cm, height: 9.644cm, margin: 0.3cm)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 600
#let H = 631
#let u = 8.6cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  // 白色满幅底板：固定 CeTZ 包围盒，防止按内容自动裁切
  draw.rect((0pt, 0pt), (8.6cm, -9.044cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────────────────
  let C(c) = if type(c) == str { rgb(c) } else { c }
  // Catmull-Rom 样条：把稀疏控制点插值为平滑矢量折线
  let cr(pts, closed: true, n: 8) = {
    let m = pts.len(); let out = ()
    let at(i) = if closed { pts.at(calc.rem(i, m)) } else { pts.at(calc.max(0, calc.min(m - 1, i))) }
    let segs = if closed { m } else { m - 1 }
    for i in range(segs) {
      let p0 = at(i - 1); let p1 = at(i); let p2 = at(i + 1); let p3 = at(i + 2)
      for k in range(n) {
        let t = k / n; let t2 = t * t; let t3 = t2 * t
        let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
        let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
        out.push(P(x, y))
      }
    }
    out
  }
  let blob(pts, fill, sc, th, n: 8) = draw.line(close: true, fill: C(fill), stroke: (paint: C(sc), thickness: th), ..cr(pts, n: n))
  let curve(pts, th: 1pt, col: black, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th))
  let line(x1, y1, x2, y2, th: 1pt, col: "#111111") = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let oval(cx, cy, rx, ry, fill: none, sc: "#111111", th: 1pt) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: C(sc), thickness: th))
  let dott(x, y, r, col) = draw.circle(P(x, y), radius: r * u, fill: C(col), stroke: none)
  // 实心箭头（粗杆 + 三角头）
  let sarrow(x1, y1, x2, y2, col: "#111111", th: 6pt, head: 30, hw: 22) = {
    let dx = x2 - x1; let dy = y2 - y1
    let L = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / L; let uy = dy / L
    let bx = x2 - ux * head; let by = y2 - uy * head
    let px = -uy; let py = ux
    draw.line(P(x1, y1), P(bx, by), stroke: (paint: C(col), thickness: th))
    draw.line(close: true, fill: C(col), stroke: none, P(x2, y2), P(bx + px * hw, by + py * hw), P(bx - px * hw, by - py * hw))
  }
  // 空心（白底黑边）箭头：杆 + 三角头构成闭合多边形
  let harrow(x1, y1, x2, y2, col: "#111111", th: 2.2pt, sw: 8, head: 28, hw: 20) = {
    let dx = x2 - x1; let dy = y2 - y1
    let L = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / L; let uy = dy / L
    let bx = x2 - ux * head; let by = y2 - uy * head
    let px = -uy; let py = ux
    draw.line(close: true, fill: white, stroke: (paint: C(col), thickness: th),
      P(x1 + px * sw, y1 + py * sw), P(bx + px * sw, by + py * sw), P(bx + px * hw, by + py * hw),
      P(x2, y2), P(bx - px * hw, by - py * hw), P(bx - px * sw, by - py * sw), P(x1 - px * sw, y1 - py * sw))
  }
  // 空心（白底彩边）三角箭头：只画三角形头部，杆另画
  let tri(pts, col, th: 2.2pt) = draw.line(close: true, fill: white, stroke: (paint: C(col), thickness: th), ..pts.map(p => P(p.at(0), p.at(1))))

  // ── 标题 ──────────────────────────────────────────────────────────────
  T(299, 24, [表观竞争], size: 13.4pt, weight: "bold")

  // ── 两个水槽/实验容器 ─────────────────────────────────────────────────
  // 容器壁：左壁、右壁与双层底边（中间留白模拟玻璃厚度的内沿）
  draw.rect(P(16, 344), P(285, 612), fill: white, stroke: none)          // 左槽内腔
  draw.rect(P(313, 344), P(581, 612), fill: white, stroke: none)          // 右槽内腔
  // 水-基质分层：上层为浅青灰色水层，下层为基质（左灰右赭）
  draw.rect(P(16, 519), P(285, 546), fill: rgb("#e9f4f6"), stroke: none)
  draw.rect(P(313, 519), P(581, 546), fill: rgb("#e9f4f6"), stroke: none)
  draw.rect(P(16, 546), P(285, 612), fill: rgb("#dadcdb"), stroke: none)
  draw.rect(P(313, 546), P(581, 612), fill: rgb("#e4b766"), stroke: none)
  // 基质颗粒（浅色小圆点，错行排布模拟沙粒/沉积物）
  for j in range(0, 3) {
    for i in range(0, 8) {
      let xx = 30 + i * 33 + (if calc.rem(j, 2) == 1 { 16 } else { 0 })
      dott(xx, 559 + j * 17, 3.3, rgb("#f6f6f6"))
      dott(327 + i * 33 + (if calc.rem(j, 2) == 1 { 16 } else { 0 }), 559 + j * 17, 3.3, rgb("#f4d69a"))
    }
  }
  // 容器边框与中央隔板
  draw.line(P(16, 344), P(16, 612), stroke: (paint: rgb("#111111"), thickness: 4.5pt))
  draw.line(P(581, 344), P(581, 612), stroke: (paint: rgb("#111111"), thickness: 4.5pt))
  draw.line(P(16, 546), P(285, 546), stroke: (paint: rgb("#6a6a6a"), thickness: 1.4pt))
  draw.line(P(313, 546), P(581, 546), stroke: (paint: rgb("#6a6a6a"), thickness: 1.4pt))
  draw.line(P(10, 612), P(587, 612), stroke: (paint: rgb("#111111"), thickness: 4.5pt))
  draw.line(P(10, 625), P(587, 625), stroke: (paint: rgb("#111111"), thickness: 4.5pt))
  draw.line(P(16, 344), P(16, 612), stroke: (paint: rgb("#111111"), thickness: 1pt))
  draw.line(P(285, 340), P(285, 631), stroke: (paint: rgb("#111111"), thickness: 9pt))
  draw.line(P(305, 340), P(305, 631), stroke: (paint: rgb("#111111"), thickness: 9pt))

  // ── 顶部中央：捕食者/寄生虫 P ────────────────────────────────────────
  draw.circle(P(300, 208), radius: 49 * u, fill: rgb("#0d0d0d"), stroke: none)
  T(300, 208, [P], size: 24pt, fill: white, weight: "bold")

  // ── 两资源种群 SP1（左）/ SP2（右）───────────────────────────────────
  draw.circle(P(128, 443), radius: 44 * u, fill: rgb("#dadcdb"), stroke: (paint: rgb("#111111"), thickness: 2.4pt))
  T(128, 443, [SP1], size: 13pt, weight: "bold")
  draw.circle(P(458, 443), radius: 44 * u, fill: rgb("#e2a873"), stroke: (paint: rgb("#111111"), thickness: 2.4pt))
  T(458, 443, [SP2], size: 13pt, weight: "bold")

  // ── 效应箭头 ──────────────────────────────────────────────────────────
  // 1) P 正上方：粗黑上行箭头（表示 P 自身的增长/效应）
  sarrow(300, 140, 300, 70, col: "#0d0d0d", th: 10pt, head: 34, hw: 30)
  // 2) SP1 正上方：黑色实心上行箭头（SP1 受益）
  sarrow(119, 376, 119, 322, col: "#0d0d0d", th: 7.5pt, head: 28, hw: 24)
  // 3) SP2 正上方：白底空心下行箭头（SP2 受到抑制）
  harrow(463, 321, 463, 382, col: "#111111", th: 2.6pt, sw: 9, head: 28, hw: 24)

  // 4) 紫色弧形箭头：SP1 → P（左）与 P → SP2（右）
  {
    let purple = rgb("#5a5a9a")
    // 左：自 SP1 上方竖直上升后向右弯，接空心三角头
    curve(((129, 305), (129, 230), (131, 170), (150, 136), (178, 122), (202, 122)), th: 2.6pt, col: purple, n: 10)
    tri(((204, 105), (204, 139), (241, 123)), purple, th: 2.6pt)
    // 右：自 P 右上向右弯再竖直向下，接空心三角头
    curve(((360, 119), (392, 119), (430, 126), (455, 148), (467, 185), (469, 225), (469, 257)), th: 2.6pt, col: purple, n: 10)
    tri(((453, 259), (485, 259), (469, 296)), purple, th: 2.6pt)
  }
  // 5) 青绿色斜箭头：自 P 下方分别指向 SP1 / SP2（空心三角头）
  {
    let teal = rgb("#5ec9c0")
    line(259, 274, 206, 350, th: 2.6pt, col: teal)
    tri(((185, 344), (219, 367), (188, 380)), teal, th: 2.6pt)
    line(341, 274, 392, 348, th: 2.6pt, col: teal)
    tri(((383, 349), (416, 362), (407, 387)), teal, th: 2.6pt)
  }
})
