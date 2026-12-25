// 图 2.26 —— 通过瓶颈的 WF 漂变：群体大小骤降，少数颜色（谱系）留存后重新扩张
// 原图 3603×1274，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3603
#let H = 1274
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6.3pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#333333")
  let cols = (rgb("#2fa548"), rgb("#8e44ad"), rgb("#e04a2a"), rgb("#3050d8"), rgb("#e8c21e"))
  // 四个烧瓶
  let centers = (220, 1130, 2050, 3010)
  for (i, cx) in centers.enumerate() {
    let scale = if i == 2 { 0.55 } else { 1.0 }
    let w = 500 * scale
    let h = 560 * scale
    let yb = 800
    // 烧瓶
    curve(((cx - 50, 120), (cx - 50, 260), (cx - w / 2, 320), (cx - w / 2, yb - 100), (cx - w / 3, yb - 20), (cx, yb), (cx + w / 3, yb - 20), (cx + w / 2, yb - 100), (cx + w / 2, 320), (cx + 50, 260), (cx + 50, 120)), stroke: st(o, 3pt))
    // 彩色点
    let n = if i == 2 { 5 } else { 22 }
    for j in range(n) {
      let ang = calc.rem(j * 137 + i * 41, 360) * 1deg
      let rr = calc.sqrt(calc.rem(j * 61 + i * 29, 1000) / 1000.0)
      let x = cx + w * 0.36 * rr * calc.cos(ang)
      let y = yb - h * 0.32 - h * 0.30 * rr * calc.sin(ang)
      // 瓶颈期只保留特定颜色
      let ci = if i == 2 { if j < 2 { 0 } else { 1 } } else { calc.rem(j * 7 + i * 3, 5) }
      // 瓶颈后以绿色/紫色为主、黄色稀有
      if i == 3 {
        ci = if calc.rem(j, 7) == 0 { 4 } else if calc.rem(j, 2) == 0 { 0 } else { 1 }
      }
      circle(x, y, 24, fill: cols.at(calc.rem(ci, 5)), stroke: none)
    }
    if i < 3 {
      curve(((cx + (if i == 2 { 120 } else { 260 }), 560), (cx + 300, 480), (cx + 500, 520), (cx + (if i == 2 { 480 } else { 620 }), 620)), stroke: st(o, 3pt), mark: (end: "stealth", scale: 0.7, fill: o))
    }
  }
  // 底部群体大小阶梯图
  ln((20, 860), (3560, 860), stroke: st(o, 4pt))
  ln((1840, 860), (1840, 1040), stroke: st(o, 4pt))
  ln((1840, 1040), (2480, 1040), stroke: st(o, 4pt))
  ln((2480, 1040), (2480, 860), stroke: st(o, 4pt))
  ln((2480, 860), (3560, 860), stroke: st(o, 4pt))
  txt(520, 1120, "POPULATION SIZE", size: 12.7pt, anchor: "west")
  txt(2600, 1010, "BOTTLENECK", size: 11.9pt, anchor: "west")
  // 竖直双箭头
  ln((1550, 920), (1550, 1120), stroke: st(o, 4pt), mark: (start: "stealth", end: "stealth", scale: 0.8, fill: o))
  // 斜线填充
  for i in range(26) {
    let x = 40 + i * 135
    ln((x, 1010), (x + 40, 1130), stroke: st(o, 1.2pt))
  }
})
