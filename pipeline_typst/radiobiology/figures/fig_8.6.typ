// =====================================================================
// 图 8.6 —— 10 kt 地面核爆的放射性落下灰（fallout）与损伤分区示意
// 原图：fig_8.6.png（1246×735 px）
// 纯 CeTZ 手绘：坐标轴（距爆心 km）、爆心中点与同心黄色区、左侧三个
// 损伤分区黄框（致命/中度/轻度）、右侧紫色落下灰羽流（多层等值区、
// 上层风/地面风旋涡）；左下即时与延迟效应说明框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1246
#let H = 735
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 不规则闭合多边形（控制点平滑为较密折线）
#let blob(pts, fill, stroke: none) = {
  let out = ()
  for i in range(pts.len()) {
    let p0 = pts.at(i)
    let p1 = pts.at(calc.rem(i + 1, pts.len()))
    for j in range(5) {
      let t = j / 5
      out.push(P(p0.at(0) + (p1.at(0) - p0.at(0)) * t, p0.at(1) + (p1.at(1) - p0.at(1)) * t))
    }
  }
  draw.line(..out, close: true, fill: fill, stroke: stroke)
}

// 黄色分区说明框
#let zonebox(x1, y1, x2, y2, lines) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#f2e04a"), stroke: none)
  let yy = y1 + 14
  for (i, ln) in lines.enumerate() {
    T(x1 + 8, yy, ln, size: 8.5pt, anchor: "west", weight: (if i == 0 { "bold" } else { "regular" }))
    yy += 15
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 坐标轴 =================
  draw.line(P(52, 690), P(52, 8), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(52, 690), P(1220, 690), stroke: (paint: black, thickness: 1.4pt))
  draw.circle(P(52, 8), radius: 3 * u, fill: white, stroke: (paint: black, thickness: 1.4pt))
  draw.circle(P(1220, 690), radius: 3 * u, fill: white, stroke: (paint: black, thickness: 1.4pt))
  // y 刻度 10,5,0,5,10 (上到下)
  for (lab, yy) in (("10", 150), ("5", 344), ("0", 430), ("5", 604), ("10", 676)) {
    draw.line(P(45, yy), P(52, yy), stroke: 1pt)
    T(38, yy, lab, size: 9pt, anchor: "east")
  }
  // x 刻度 10,5,0,5,10
  for (lab, xx) in (("10", 174), ("5", 348), ("0", 580), ("5", 840), ("10", 1004)) {
    draw.line(P(xx, 690), P(xx, 697), stroke: 1pt)
    T(xx, 706, lab, size: 9pt)
  }
  draw.content(P(18, 340), text(size: 10pt, rotate(-90deg, reflow: true)[距爆心距离（km）]), anchor: "center")
  T(500, 730, [距爆心距离（km）], size: 10pt)

  // ================= 爆心区 =================
  let gx = 575
  let gy = 434
  for r in (72, 42, 16) {
    draw.circle(P(gx, gy), radius: r * u, fill: rgb("#f2ecc0").transparentize(30%), stroke: none)
  }
  // 虚线圆
  for j in range(32) {
    let a1 = j * 11.25deg
    let a2 = a1 + 7deg
    draw.line(P(gx + 106 * calc.cos(a1), gy + 106 * calc.sin(a1)), P(gx + 106 * calc.cos(a2), gy + 106 * calc.sin(a2)), stroke: (paint: rgb("#555555"), thickness: 1.4pt))
  }
  draw.circle(P(gx, gy), radius: 10 * u, fill: rgb("#222222"), stroke: none)
  // 爆心竖线
  draw.line(P(590, 430), P(590, 98), stroke: (paint: black, thickness: 2pt))
  draw.circle(P(590, 98), radius: 4 * u, fill: rgb("#222222"), stroke: none)
  T(590, 60, [爆心], size: 12pt, weight: "bold")
  T(590, 80, [（10 千吨当量爆炸）], size: 11pt)

  // ================= 左侧三个损伤分区 =================
  zonebox(92, 124, 512, 208, (
    "危险落下灰/严重冲击波损伤区",
    "（完全毁坏/极难救援）",
  ))
  zonebox(92, 226, 512, 300, (
    "中度损伤/致死性瞬时辐射区",
    "（室外烧伤、建筑严重受损、重伤，",
    "救援机会最大）",
  ))
  zonebox(92, 306, 512, 384, (
    "轻度损伤/严重热损伤区",
    "（窗玻璃破碎、可能存在辐射损伤，",
    "需自行或门诊处理）",
  ))
  // 引线（黄点→竖线→爆心附近）
  draw.line(P(512, 166), P(548, 166), P(548, 400), stroke: (paint: rgb("#c9a82a"), thickness: 1.6pt))
  draw.line(P(512, 262), P(566, 262), P(566, 398), stroke: (paint: rgb("#c9a82a"), thickness: 1.6pt))
  draw.line(P(512, 344), P(554, 344), P(554, 376), stroke: (paint: rgb("#c9a82a"), thickness: 1.6pt))
  draw.circle(P(512, 166), radius: 4 * u, fill: rgb("#f2d24a"), stroke: none)
  draw.circle(P(512, 262), radius: 4 * u, fill: rgb("#f2d24a"), stroke: none)
  draw.circle(P(512, 344), radius: 4 * u, fill: rgb("#f2d24a"), stroke: none)

  // ================= 右侧：放射性落下灰羽流 =================
  // 外层浅紫
  blob(((624, 442), (660, 360), (686, 290), (680, 205), (760, 150), (790, 80), (900, 44), (1020, 52), (1060, 100), (1010, 190), (1052, 280), (1096, 360), (1150, 420), (1110, 470), (1020, 490), (900, 456), (760, 470), (660, 470)), rgb("#d6c6e2"))
  // 中层
  blob(((650, 430), (690, 350), (700, 280), (760, 210), (800, 140), (890, 100), (960, 130), (1000, 200), (1010, 290), (1060, 370), (1080, 420), (1000, 440), (880, 420), (760, 430)), rgb("#c0a8d0"))
  // 深层（中心深紫）
  blob(((690, 420), (730, 340), (760, 280), (820, 220), (900, 190), (960, 230), (970, 310), (1000, 380), (1000, 410), (900, 400), (790, 420)), rgb("#6a3a7a"))
  // 等值线
  let lv = ((700, 412), (750, 330), (790, 270), (850, 235), (910, 255), (940, 320), (960, 390), (900, 405), (800, 420))
  draw.line(..lv.map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: rgb("#e8e0f0"), thickness: 1.6pt))
  let lv2 = ((730, 410), (770, 340), (810, 290), (860, 265), (900, 290), (910, 350), (890, 400), (820, 412))
  draw.line(..lv2.map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: rgb("#e8e0f0"), thickness: 1.2pt))

  // 旋涡（上层风与地面风）
  let swirl(cx, cy, r, ang: 0deg) = {
    let pts = ()
    for i in range(30) {
      let t = i / 29
      let a = t * 900deg + ang
      let rr = r * (0.4 + 0.6 * t)
      pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: rgb("#f2f2f2"), thickness: 2pt))
    let (ex, ey) = (pts.at(pts.len() - 1).at(0), pts.at(pts.len() - 1).at(1))
    draw.line(P(cx + r * 0.2, cy - r * 0.9), P(cx + r * 1.1, cy - r * 1.3), stroke: (paint: rgb("#f2f2f2"), thickness: 2pt))
    draw.line(P(cx + r * 1.1, cy - r * 1.3), P(cx + r * 0.9, cy - r * 1.15), stroke: (paint: rgb("#f2f2f2"), thickness: 2pt))
    draw.line(P(cx + r * 1.1, cy - r * 1.3), P(cx + r * 0.9, cy - r * 1.45), stroke: (paint: rgb("#f2f2f2"), thickness: 2pt))
  }
  swirl(830, 150, 40)
  swirl(880, 130, 30)
  swirl(940, 390, 44)
  swirl(880, 430, 34)
  // 标签
  T(900, 212, [高空], size: 10pt, fill: white)
  T(900, 228, [风], size: 10pt, fill: white)
  draw.line(P(830, 220), P(960, 220), stroke: (paint: white, thickness: 2pt))
  draw.line(P(830, 220), P(830, 234), stroke: (paint: white, thickness: 2pt))
  draw.line(P(960, 220), P(960, 234), stroke: (paint: white, thickness: 2pt))
  draw.rect(P(760, 285), P(965, 330), fill: rgb("#6a3a7a"), stroke: (paint: rgb("#f2d24a"), thickness: 2pt))
  T(862, 308, [放射性落下灰羽流], size: 9pt, fill: white)
  T(970, 345, [地面], size: 10pt, fill: white)
  T(970, 360, [风], size: 10pt, fill: white)
  draw.line(P(920, 350), P(1040, 350), stroke: (paint: white, thickness: 2pt))
  draw.line(P(920, 350), P(920, 364), stroke: (paint: white, thickness: 2pt))
  draw.line(P(1040, 350), P(1040, 364), stroke: (paint: white, thickness: 2pt))

  // ================= 左下：即时与延迟效应框 =================
  draw.rect(P(138, 450), P(438, 652), fill: white, stroke: (paint: rgb("#c9a82a"), thickness: 2pt))
  // 紫色括号标题
  draw.line(P(162, 488), P(162, 462), P(410, 462), P(410, 488), stroke: (paint: rgb("#7a5a9a"), thickness: 2pt))
  T(286, 476, [10 kt 爆炸的大致], size: 10pt, weight: "bold")
  T(286, 492, [即时与延迟（落下灰）], size: 10pt, weight: "bold")
  T(286, 510, [效应], size: 10pt, weight: "bold")
  let items = (
    ("事件后 1 小时：急性", "放射综合征（ARS）起病"),
    ("事件后 1 周：重症 ARS", "患者可能死亡"),
    ("事件后 ≥ 1 年：远期效应", "（癌症、心理创伤等）"),
  )
  let yy = 532
  for (i, (a, b)) in items.enumerate() {
    draw.circle(P(158, yy + 4), radius: 3 * u, fill: rgb("#222222"), stroke: none)
    T(168, yy, a, size: 8.5pt, anchor: "west")
    T(178, yy + 14, b, size: 8.5pt, anchor: "west")
    yy += 40
  }
})
