// =====================================================================
// p175_1 —— 交配（mating）前后射精精子数变化：处理组与对照组
// 原图：p175_1.jpg（825×491）
// 内容：横轴 Day of mating（−17、3、23、43、63），
//       纵轴 Sperm in ejaculate (millions) 0–5000；
//       蓝线菱形标记 = Sperm in ejaculate - mated；
//       红线方形标记 = Sperm in ejaculate - controls；右侧图例。
// 说明：数据按原图各标记位置量取（9 个时间点），坐标为像素制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 825
#let H = 491
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let c-blue = rgb("#3f78b8")
#let c-red = rgb("#b02030")

// 像素换算：x（天）：-17 → 100，每 1 天约 5.25px；y：0 → 344，每 1000 为 60px
#let X(d) = 100 + (d + 17) * 5.25
#let Y(v) = 344 - v * 0.06

// 9 个时间点（天）：约 -17、-5、3、10、20、30、40、50、62
#let days = (-17, -5, 3, 10, 20, 30, 40, 50, 62)
#let mated = (3000, 3950, 3550, 300, 700, 900, 1200, 1250, 2600)
#let controls = (2000, 3750, 3850, 3400, 3500, 3900, 3400, 3350, 3850)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(85, 344), P(535, 344), stroke: st(rgb("#888888"), 0.8pt))
  draw.line(P(85, 344), P(85, 35), stroke: st(rgb("#888888"), 0.8pt))
  // x 刻度：-17、3、23、43、63
  for d in (-17, 3, 23, 43, 63) {
    let x = 100 + (d + 17) * 5.25
    draw.line(P(x, 344), P(x, 351), stroke: st(rgb("#888888"), 0.8pt))
    txt(x, 372, str(d), size: 8pt)
  }
  // y 刻度 0–5000 每 1000
  for i in range(0, 6) {
    let v = i * 1000
    let y = Y(v)
    draw.line(P(78, y), P(85, y), stroke: st(rgb("#888888"), 0.8pt))
    if v == 0 { txt(72, y, [0], size: 8pt, anchor: "east") } else { txt(72, y, str(v), size: 8pt, anchor: "east") }
  }
  // 轴标题
  txt(280, 420, [配种日], size: 9pt, weight: "bold")
  txt(38, 190, [射精精子数（百万）], size: 8.6pt, weight: "bold", angle: -90deg)

  // ---------------- 两条折线 ----------------
  let bp = range(0, 9).map(i => (X(days.at(i)), Y(mated.at(i))))
  let rp = range(0, 9).map(i => (X(days.at(i)), Y(controls.at(i))))
  pl(bp, stroke: st(c-blue, 1.9pt))
  pl(rp, stroke: st(c-red, 1.9pt))
  for p in bp {
    let x = p.at(0); let y = p.at(1)
    draw.line(P(x, y - 5), P(x + 5, y), P(x, y + 5), P(x - 5, y), close: true, fill: c-blue, stroke: none)
  }
  for p in rp {
    let x = p.at(0); let y = p.at(1)
    draw.rect(P(x - 5, y - 5), P(x + 5, y + 5), fill: c-red, stroke: none)
  }

  // ---------------- 图例 ----------------
  let lx1 = 545
  draw.line(P(lx1, 198), P(lx1 + 38, 198), stroke: st(c-blue, 1.9pt))
  draw.line(P(lx1 + 19, 193), P(lx1 + 24, 198), P(lx1 + 19, 203), P(lx1 + 14, 198), close: true, fill: c-blue, stroke: none)
  txt(lx1 + 42, 193, [射精精子数 —], size: 6.8pt, anchor: "west")
  txt(lx1 + 42, 210, [已配种], size: 6.8pt, anchor: "west")
  draw.line(P(lx1, 258), P(lx1 + 38, 258), stroke: st(c-red, 1.9pt))
  draw.rect(P(lx1 + 19 - 5, 258 - 5), P(lx1 + 19 + 5, 258 + 5), fill: c-red, stroke: none)
  txt(lx1 + 42, 252, [射精精子数 —], size: 6.8pt, anchor: "west")
  txt(lx1 + 42, 269, [对照], size: 6.8pt, anchor: "west")
})
