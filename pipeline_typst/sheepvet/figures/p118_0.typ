// =====================================================================
// p118_0 —— 瘤胃微生物发酵：碳水化合物流向 VFAs、NH3 与微生物蛋白
// 原图：p118_0.jpg（813×525）
// 内容：左侧小齿轮（NH3 → microbial protein）与右侧大齿轮（carbohydrates → VFAs），
//       两条浅蓝色弧形箭头表示转化循环；文字标注 NH3、microbial protein、
//       carbohydrates、ATP、VFAs。
// 说明：齿轮为 8 齿矢量示意（中心/半径按原图量取），弧形箭头按原图走向近似，
//       照片/示意图风格为矢量近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 813
#let H = 525
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let gear-fill = rgb("#4aa8e8")
#let gear-edge = rgb("#2f86c4")
#let arrow-col = rgb("#b6d6ee")

// 8 齿齿轮：cx, cy 中心；R 外半径（齿顶）；r 齿根半径；tw 齿宽（弧度）
#let gear(cx, cy, R, r, tw: 7deg) = {
  let pts = ()
  let n = 8
  for i in range(0, n) {
    let a = i * 360deg / n
    // 每个齿：齿根起 → 齿顶左 → 齿顶右 → 齿根止
    pts.push((cx + r * calc.cos(a - 15deg), cy - r * calc.sin(a - 15deg)))
    pts.push((cx + R * calc.cos(a - tw), cy - R * calc.sin(a - tw)))
    pts.push((cx + R * calc.cos(a + tw), cy - R * calc.sin(a + tw)))
    pts.push((cx + r * calc.cos(a + 15deg), cy - r * calc.sin(a + 15deg)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: gear-fill, stroke: st(gear-edge, 1.2pt))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 弧形箭头（先画，位于齿轮下方） ----------------
  // 左侧：由 NH3 上方绕左侧向下 → 指向 microbial protein
  let left-arc = ((248, 60), (215, 66), (185, 82), (162, 105), (150, 135), (148, 160), (154, 185), (163, 202))
  let right-arc = ((542, 122), (585, 118), (630, 122), (672, 136), (708, 160), (735, 195), (753, 238), (763, 285), (760, 335), (748, 385), (728, 420), (700, 445), (676, 462))
  draw.line(..left-arc.map(p => P(p.at(0), p.at(1))), stroke: st(arrow-col, 9pt))
  draw.line(..right-arc.map(p => P(p.at(0), p.at(1))), stroke: st(arrow-col, 9pt))
  // 左箭头头部（指向左下）
  draw.line(P(176, 192), P(150, 214), P(142, 180), close: true, fill: arrow-col, stroke: none)
  // 右箭头头部（指向左下）
  draw.line(P(700, 440), P(662, 466), P(668, 430), close: true, fill: arrow-col, stroke: none)

  // ---------------- 两个齿轮 ----------------
  // 左侧小齿轮（中心约 (298,193)，外半径约 100，齿根约 72）
  gear(298, 193, 100, 72)
  // 右侧大齿轮（中心约 (529,313)，外半径约 155，齿根约 120）
  gear(529, 313, 155, 120)

  // ---------------- 文字标注 ----------------
  txt(312, 62, [NH#sub[3]], size: 13pt, weight: "bold")
  txt(585, 92, [碳水化合物], size: 13pt, weight: "bold")
  txt(122, 232, [微生物], size: 13pt, weight: "bold")
  txt(135, 272, [蛋白质], size: 13pt, weight: "bold")
  txt(375, 328, [ATP], size: 12pt, weight: "bold")
  txt(648, 470, [VFA], size: 13pt, weight: "bold")
})
