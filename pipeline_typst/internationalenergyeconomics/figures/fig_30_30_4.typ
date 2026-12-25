// =====================================================================
// 图 30.4 —— 线性能源系统 vs 数字化互联能源系统
// 原图：fig_30_30_4.png（883×421 px）
// 左：Linear energy system（化石燃料→发电→建筑用电/供热/交通的单向链）；
// 右：Digitally enabled interconnected energy system（各环节双向互动）。
// 图标为简化矢量示意（燃料桶、发电机、建筑、房屋、汽车、充电桩）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 883
#let H0 = 421
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-navy = rgb("#26346B")
#let c-orange = rgb("#E8892B")
#let c-grey = rgb("#BFC3CE")

// 空心大箭头（单向，白色填充黑边），从 a 到 b，宽度 w
#let big-arrow(a, b, w: 16, col: c-navy) = {
  let ax = a.at(0)
  let ay = a.at(1)
  let bx = b.at(0)
  let by = b.at(1)
  let dx = bx - ax
  let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let px = -uy
  let py = ux
  let hw = w / 2
  let head = 16
  // 箭杆与箭头轮廓
  let p1 = (ax + px * hw, ay + py * hw)
  let p2 = (bx - ux * head + px * hw, by - uy * head + py * hw)
  let p3 = (bx - ux * head + px * hw * 1.8, by - uy * head + py * hw * 1.8)
  let p4 = (bx, by)
  let p5 = (bx - ux * head - px * hw * 1.8, by - uy * head - py * hw * 1.8)
  let p6 = (bx - ux * head - px * hw, by - uy * head - py * hw)
  let p7 = (ax - px * hw, ay - py * hw)
  draw.line(..((p1), (p2), (p3), (p4), (p5), (p6), (p7)).map(p => P(p.at(0), p.at(1))),
    close: true, fill: white, stroke: (paint: col, thickness: 1.2pt))
}

// 双向空心箭头
#let bi-arrow(a, b, w: 12, col: c-navy) = {
  let ax = a.at(0)
  let ay = a.at(1)
  let bx = b.at(0)
  let by = b.at(1)
  let dx = bx - ax
  let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let px = -uy
  let py = ux
  let hw = w / 2
  let head = 12
  let p1 = (ax + px * hw, ay + py * hw)
  let p2 = (bx - ux * head + px * hw, by - uy * head + py * hw)
  let p3 = (bx - ux * head + px * hw * 1.8, by - uy * head + py * hw * 1.8)
  let p4 = (bx, by)
  let p5 = (bx - ux * head - px * hw * 1.8, by - uy * head - py * hw * 1.8)
  let p6 = (bx - ux * head - px * hw, by - uy * head - py * hw)
  let p7 = (ax - px * hw, ay - py * hw)
  let q3 = (ax + ux * head + px * hw * 1.8, ay + uy * head + py * hw * 1.8)
  let q4 = (ax, ay)
  let q5 = (ax + ux * head - px * hw * 1.8, ay + uy * head - py * hw * 1.8)
  draw.line(..((q4), (p3), (p4), (p5), (q5), (p6), (p7), (q3)).map(p => P(p.at(0), p.at(1))),
    close: true, fill: white, stroke: (paint: col, thickness: 1pt))
}

// 简化图标：建筑
#let building(x, y, w, h) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: c-navy, stroke: none)
  for r in range(3) {
    for c in range(2) {
      draw.rect(P(x + 5 + c * (w - 10) / 2, y + 6 + r * 12), P(x + 5 + c * (w - 10) / 2 + 7, y + 12 + r * 12), fill: white, stroke: none)
    }
  }
}
// 工厂
#let factory(x, y, w, h) = {
  draw.rect(P(x, y + h * 0.4), P(x + w, y + h), fill: c-navy, stroke: none)
  draw.line(P(x, y + h * 0.4), P(x + w * 0.25, y), P(x + w * 0.25, y + h * 0.4), P(x + w * 0.5, y), P(x + w * 0.5, y + h * 0.4), P(x + w * 0.75, y), P(x + w * 0.75, y + h * 0.4), P(x + w, y), P(x + w, y + h * 0.4), close: true, fill: c-navy, stroke: none)
}
// 房屋
#let house(x, y, w, h) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: c-navy, stroke: none)
  draw.line(P(x - 5, y), P(x + w / 2, y - 13), P(x + w + 5, y), close: true, fill: c-navy, stroke: none)
  draw.rect(P(x + w * 0.35, y + h * 0.4), P(x + w * 0.65, y + h * 0.68), fill: white, stroke: none)
}
// 云团（灰色背景）
#let cloud(cx, cy, r) = draw.circle(P(cx, cy), radius: r * u * 1cm, fill: c-grey, stroke: none)
// 铁塔
#let tower(cx, top, bot, w) = {
  draw.line(P(cx - w, bot), P(cx, top), P(cx + w, bot), stroke: (paint: c-navy, thickness: 1.3pt))
  draw.line(P(cx - w, bot), P(cx + w, bot), stroke: (paint: c-navy, thickness: 1.3pt))
  for k in range(1, 5) {
    let y = top + (bot - top) * k / 5
    let wx = w * k / 5
    draw.line(P(cx - wx, y), P(cx + wx, y), stroke: (paint: c-navy, thickness: 0.8pt))
  }
  draw.line(P(cx - w * 0.75, top + 9), P(cx + w * 0.75, top + 9), stroke: (paint: c-navy, thickness: 1.2pt))
}
// 汽车
#let car(x, y) = {
  draw.line(P(x, y + 14), P(x + 40, y + 14), P(x + 34, y), P(x + 8, y), close: true, fill: c-navy, stroke: none)
  draw.circle(P(x + 10, y + 17), radius: 5 * u * 1cm, fill: c-navy, stroke: none)
  draw.circle(P(x + 30, y + 17), radius: 5 * u * 1cm, fill: c-navy, stroke: none)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 顶部两个系统名称框与虚线箭头 ============
  draw.rect(P(100, 10), P(268, 65), fill: white, stroke: (paint: luma(60), thickness: 1pt))
  txt(184, 27, "线性能源", size: 9pt)
  txt(184, 49, "系统", size: 9pt)
  draw.rect(P(580, 6), P(872, 72), fill: white, stroke: (paint: luma(60), thickness: 1pt))
  txt(726, 21, "数字化赋能", size: 8.2pt)
  txt(726, 41, "互联", size: 8.2pt)
  txt(726, 61, "能源系统", size: 8.2pt)
  // 中间灰色虚线箭头
  draw.line(P(300, 36), P(520, 36), stroke: (paint: c-grey, thickness: 2pt, dash: "dashed"))
  draw.line(P(512, 27), P(536, 36), P(512, 45), close: true, fill: c-grey, stroke: none)

  // ============ 左侧：线性系统 ============
  // 化石燃料图标
  draw.rect(P(28, 162), P(48, 184), fill: c-navy, stroke: none)
  draw.circle(P(38, 150), radius: 11 * u * 1cm, fill: c-navy, stroke: none)
  draw.rect(P(62, 158), P(86, 184), fill: c-navy, stroke: none)
  draw.line(P(66, 152), P(73, 160), P(78, 150), P(83, 161), stroke: (paint: c-navy, thickness: 1.4pt))
  txt(55, 202, "化石燃料", size: 9pt)
  // 输运/使用箭头
  big-arrow((70, 160), (205, 95), w: 14)
  big-arrow((100, 178), (150, 185), w: 12)
  big-arrow((125, 195), (215, 280), w: 14)

  // 发电图标：铁塔 + 工厂 + 光伏
  tower(172, 165, 205, 12)
  factory(190, 185, 42, 22)
  draw.line(P(160, 200), P(172, 196), P(184, 205), P(172, 210), close: true, fill: c-orange, stroke: none)
  txt(190, 224, "发电", size: 9pt)
  big-arrow((252, 195), (285, 195), w: 12)

  // 建筑用电（右侧）
  cloud(305, 140, 20)
  building(320, 150, 38, 52)
  factory(355, 172, 42, 30)
  txt(455, 114, "电力用于", size: 8pt)
  txt(455, 132, "建筑/工业", size: 8pt)

  // 交通（顶部）
  car(230, 75)
  txt(300, 84, "交通", size: 9pt)

  // 供热（底部）
  cloud(280, 295, 22); cloud(310, 288, 22)
  house(240, 305, 30, 22); house(300, 302, 34, 24)
  txt(305, 342, "热力用于", size: 8pt)
  txt(305, 360, "建筑/工业", size: 8pt)

  // ============ 右侧：数字化互联系统 ============
  // 建筑用电（左上）
  cloud(555, 115, 18)
  building(565, 100, 36, 55)
  factory(600, 125, 38, 28)
  txt(680, 96, "电力用于", size: 8pt)
  txt(680, 114, "建筑/工业", size: 8pt)

  // 交通（右上）
  car(790, 110)
  // 充电桩
  draw.line(P(772, 112), P(772, 135), stroke: (paint: c-navy, thickness: 2pt))
  draw.circle(P(765, 100), radius: 8 * u * 1cm, fill: c-navy, stroke: none)
  draw.line(P(762, 100), P(768, 100), stroke: (paint: c-orange, thickness: 1.6pt))
  txt(830, 148, "交通", size: 9pt)

  // 发电（中部）
  tower(690, 158, 210, 14)
  factory(705, 185, 45, 25)
  draw.line(P(660, 200), P(672, 192), P(684, 200), close: true, fill: c-orange, stroke: none)
  txt(680, 216, "发电", size: 9pt)

  // 供热（底部）
  cloud(650, 292, 22); cloud(750, 292, 22)
  house(610, 300, 32, 24); house(700, 300, 34, 24)
  building(660, 272, 34, 50)
  txt(690, 344, "热力用于", size: 8pt)
  txt(690, 362, "建筑/工业", size: 8pt)

  // 双向互联箭头（环形）
  bi-arrow((625, 120), (760, 120), w: 10)               // 建筑用电 ↔ 交通
  bi-arrow((600, 145), (660, 180), w: 10)               // 建筑用电 ↔ 发电
  bi-arrow((560, 160), (635, 275), w: 10)               // 建筑用电 ↔ 供热
  bi-arrow((735, 165), (810, 135), w: 10)               // 发电 ↔ 交通
  bi-arrow((790, 155), (740, 280), w: 10)               // 交通 ↔ 供热
  bi-arrow((688, 228), (688, 265), w: 10)               // 发电 ↔ 供热
})
