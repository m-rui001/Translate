// 图 5.5 —— 手卫生的五个时刻（WHO Five Moments for Hand Hygiene，中文重绘）
// 中央为患者与病床示意，橙色虚线围出“患者周围区”；
// 五个橙色箭头 + 编号标签对应：1 接触患者前、2 清洁/无菌操作前、
// 3 接触体液后、4 接触患者后、5 接触患者周围环境后。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1200
#let H = 720
#let wcm = 15
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let orange = rgb("#e8692a")
#let orange-deep = rgb("#c9501a")
#let ink = rgb("#2f2a26")
#let slate = rgb("#5f7182")
#let pale = rgb("#dde9f5")
#let zone-fill = rgb("#fff8f2")

#let arrow(x1, y1, x2, y2, th: 5pt, head: 28) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let bx = x2 - ux * head * 0.9
  let by = y2 - uy * head * 0.9
  let px = -uy
  let py = ux
  draw.line(P(x1, y1), P(bx, by), stroke: (paint: orange, thickness: th))
  draw.line(
    P(x2, y2),
    P(bx + px * head * 0.52, by + py * head * 0.52),
    P(bx - px * head * 0.52, by - py * head * 0.52),
    close: true,
    fill: orange,
    stroke: none,
  )
}

#let pill(x, y, w, num, label) = {
  let h = 58
  draw.rect(P(x, y), P(x + w, y + h), radius: 0.32, fill: orange, stroke: none)
  let cx = x + 30
  let cy = y + h / 2
  draw.circle(P(cx, cy), radius: 19 * u, fill: white, stroke: none)
  draw.content(P(cx, cy), anchor: "center", text(size: 11.5pt, weight: "bold", fill: orange-deep)[#num])
  draw.content(P(x + 58, cy), anchor: "west",
    text(size: 10.2pt, weight: "bold", fill: white)[#label])
}

#let bez(p0, p1, p2, p3, n: 30) = {
  let out = ()
  for i in range(0, n + 1) {
    let t = i / n
    let mt = 1 - t
    let x = mt*mt*mt*p0.at(0) + 3*mt*mt*t*p1.at(0) + 3*mt*t*t*p2.at(0) + t*t*t*p3.at(0)
    let y = mt*mt*mt*p0.at(1) + 3*mt*mt*t*p1.at(1) + 3*mt*t*t*p2.at(1) + t*t*t*p3.at(1)
    out.push(P(x, y))
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 患者周围区 =====
  draw.rect(P(330, 165), P(890, 515), radius: 0.7, fill: zone-fill, stroke: (paint: orange, thickness: 2.4pt, dash: (5pt, 3.5pt)))
  draw.content(P(412, 197), anchor: "west", text(size: 9.2pt, weight: "bold", fill: orange-deep)[患者周围区])

  // ===== 输液架 =====
  // 立杆、挂钩与底座
  draw.line(P(385, 170), P(385, 440), stroke: (paint: slate, thickness: 2.6pt))
  draw.line(P(368, 170), P(402, 170), stroke: (paint: slate, thickness: 2.6pt))
  draw.line(P(385, 170), P(385, 182), stroke: (paint: slate, thickness: 1.8pt))
  draw.line(P(385, 440), P(360, 452), P(410, 452), close: true, fill: rgb("#d9dee3"), stroke: (paint: slate, thickness: 1.6pt))
  draw.circle(P(352, 457), radius: 8 * u, fill: rgb("#cfd6dc"), stroke: (paint: slate, thickness: 1.4pt))
  draw.circle(P(418, 457), radius: 8 * u, fill: rgb("#cfd6dc"), stroke: (paint: slate, thickness: 1.4pt))
  // 输液袋
  draw.rect(P(367, 185), P(403, 240), radius: 0.16, fill: white, stroke: (paint: slate, thickness: 1.8pt))
  draw.line(P(372, 198), P(398, 198), stroke: (paint: pale, thickness: 5pt))

  // ===== 病床 =====
  // 床头板与床尾板
  draw.rect(P(420, 245), P(440, 392), fill: rgb("#eef2f6"), stroke: (paint: slate, thickness: 2.2pt), radius: 0.08)
  draw.line(P(782, 250), P(800, 250), P(800, 375), P(782, 375), close: true, fill: rgb("#eef2f6"), stroke: (paint: slate, thickness: 2.2pt))
  // 床垫与床架
  draw.rect(P(450, 300), P(782, 340), fill: white, stroke: (paint: slate, thickness: 2pt), radius: 0.12)
  draw.rect(P(448, 340), P(788, 368), fill: rgb("#e7edf2"), stroke: (paint: slate, thickness: 2pt), radius: 0.08)
  // 床腿与脚轮
  for bx in (472, 762) {
    draw.line(P(bx, 368), P(bx, 438), stroke: (paint: slate, thickness: 2.6pt))
    draw.circle(P(bx, 449), radius: 12 * u, fill: white, stroke: (paint: slate, thickness: 2pt))
    draw.circle(P(bx, 449), radius: 3.5 * u, fill: slate, stroke: none)
  }

  // ===== 患者 =====
  // 枕头
  draw.rect(P(458, 268), P(536, 306), radius: 0.22, fill: white, stroke: (paint: slate, thickness: 1.8pt))
  // 头部
  draw.circle(P(498, 252), radius: 28 * u, fill: rgb("#f6d7c4"), stroke: (paint: slate, thickness: 2pt))
  // 头发
  draw.line(P(472, 238), P(480, 224), P(512, 220), P(524, 234), P(516, 240), stroke: (paint: ink, thickness: 3pt))
  // 面部简笔
  draw.circle(P(508, 250), radius: 2.2 * u, fill: ink, stroke: none)
  draw.line(P(514, 264), P(506, 266), stroke: (paint: ink, thickness: 1.3pt))
  // 身体与被单
  draw.line(P(532, 286), P(620, 282), P(740, 300), P(768, 318), P(760, 340), P(542, 340), close: true,
    fill: rgb("#cfe0f1"), stroke: (paint: slate, thickness: 2pt))
  // 被单褶皱
  draw.line(P(590, 292), P(608, 334), stroke: (paint: rgb("#9fb5c9"), thickness: 1.4pt))
  draw.line(P(662, 290), P(680, 336), stroke: (paint: rgb("#9fb5c9"), thickness: 1.4pt))
  draw.line(P(724, 302), P(738, 336), stroke: (paint: rgb("#9fb5c9"), thickness: 1.4pt))
  // 露出的手与手臂
  draw.line(P(540, 300), P(578, 310), P(590, 326), P(546, 322), close: true,
    fill: rgb("#f6d7c4"), stroke: (paint: slate, thickness: 1.6pt))

  // 橙色输液管（输液袋 → 患者手臂）
  draw.line(..bez((385, 240), (378, 300), (430, 328), (546, 312)), stroke: (paint: orange, thickness: 2.8pt))

  // ===== 五个时刻标签与方向箭头 =====
  // 1 接触患者前（左侧→患者）
  pill(38, 300, 232, "1", [接触患者前])
  arrow(280, 329, 414, 329)

  // 4 接触患者后（患者→右侧）
  arrow(804, 329, 910, 329)
  pill(932, 300, 232, "4", [接触患者后])

  // 2 清洁/无菌操作前（上侧→患者）
  pill(505, 48, 332, "2", [清洁/无菌操作前])
  arrow(671, 112, 671, 252)

  // 3 接触体液后（患者→左下）
  arrow(474, 420, 312, 608)
  pill(38, 602, 232, "3", [接触体液后])

  // 5 接触患者周围环境后（患者周围区→右下）
  arrow(770, 512, 842, 612)
  pill(806, 628, 372, "5", [接触患者周围环境后])
})
