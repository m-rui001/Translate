// =====================================================================
// 图 9.21 —— 滴状冷凝：液滴生长/合并/滚落机制与真实照片示意
// 原图：figures/fig09-21.png（1192×2025）
// 说明：a 为两块平板前后对比的液滴清除过程；b 为滴状冷凝照片的
//       灰阶矢量示意近似（大液滴位置与干路径对应原图）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1192
#let H = 2025
#let wcm = 9.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let drop(cx, cy, rx, ry) = {
  let pts = ()
  for i in range(0, 28) {
    let a = i * 360deg / 28
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  pl(pts, fill: white, stroke: st(ink, 1.4pt), close: true)
  // 液滴高光与阴影
  curve(((cx - rx * 0.45, cy - ry * 0.35), (cx - rx * 0.15, cy - ry * 0.55), (cx + rx * 0.15, cy - ry * 0.45)),
    stroke: st(ink, 0.6pt))
  curve(((cx - rx * 0.1, cy + ry * 0.1), (cx + rx * 0.25, cy + ry * 0.05)), stroke: st(ink, 0.5pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a. 两块平板的对比 =================
  // 前（Before）平板
  pl(((250, 130), (520, 45), (520, 570), (250, 650)), fill: white, stroke: st(ink, 1.4pt), close: true)
  txt(330, 75, [之前], size: 6.4pt)
  // 前平板上液滴群（小滴 + 已合并的大滴）
  for i in range(0, 26) {
    let xx = 300 + calc.rem(i * 37, 175)
    let yy = 150 + calc.rem(i * 53, 400)
    let rr = 4 + calc.rem(i * 13, 8)
    draw.circle(P(xx, yy), radius: rr * u, fill: white, stroke: st(ink, 1.0pt))
  }
  drop(365, 255, 34, 42)
  // 液滴生长合并说明
  txt(165, 270, [液滴长大], size: 6.4pt)
  txt(165, 310, [并合并], size: 6.4pt)
  txt(165, 350, [直至一个液滴], size: 6.4pt)
  txt(165, 390, [足够大], size: 6.4pt)
  txt(165, 430, [而落下], size: 6.4pt)
  arr((225, 455), (320, 435), t: 0.8pt, scale: 0.45)

  // 后（A Moment later）平板
  pl(((560, 155), (835, 75), (835, 600), (560, 680)), fill: white, stroke: st(ink, 1.4pt), close: true)
  txt(690, 115, [片刻], size: 6.4pt)
  txt(690, 145, [之后], size: 6.4pt)
  // 液滴群（带一条被擦干的竖直路径）
  for i in range(0, 30) {
    let xx = 600 + calc.rem(i * 41, 190)
    let yy = 190 + calc.rem(i * 59, 410)
    // 避开右侧擦干路径
    if not (xx > 720 and xx < 760 and yy > 360) {
      let rr = 4 + calc.rem(i * 17, 8)
      draw.circle(P(xx, yy), radius: rr * u, fill: white, stroke: st(ink, 1.0pt))
    }
  }
  // 下落中的大液滴
  drop(690, 590, 38, 48)
  // 擦干路径（浅色虚线带）
  pl(((735, 380), (690, 640)), stroke: st(ink, 0.7pt, dash: (5pt, 4pt)))
  txt(775, 600, [液滴滑落并擦干], size: 6.4pt, anchor: "west")
  txt(775, 635, [其尾迹处的平板], size: 6.4pt, anchor: "west")
  arr((790, 625), (715, 620), t: 0.8pt, scale: 0.45)

  // 图注 a
  txt(30, 745, [a. 滴状冷凝], size: 6.6pt, anchor: "west")
  txt(30, 790, [过程。], size: 6.6pt, anchor: "west")

  // ================= b. 照片示意（灰阶矢量近似） =================
  rect(40, 855, 1150, 1835, fill: rgb("#c9c9c9"), stroke: st(ink, 1.0pt))
  // 干路径/无滴浅色条带
  pl(((70, 860), (90, 1830)), stroke: st(rgb("#e6e6e6"), 5pt))
  pl(((985, 1100), (1110, 1330)), stroke: st(rgb("#dddddd"), 8pt))
  // 大液滴（三个主要大滴 + 若干中等滴）
  let big = ((230, 1170, 130, 135), (630, 1500, 165, 165), (905, 1045, 120, 115))
  for (cx, cy, rx, ry) in big {
    // 液滴外部阴影
    draw.circle(P(cx + 6, cy + 8), radius: rx * u, fill: rgb("#3c3c3c"), stroke: none)
    draw.circle(P(cx, cy), radius: rx * u, fill: rgb("#151515"), stroke: st(ink, 1.0pt))
    // 高光
    draw.circle(P(cx - rx * 0.32, cy - ry * 0.32), radius: rx * 0.2 * u, fill: rgb("#f2f2f2"), stroke: none)
    curve(((cx - rx * 0.55, cy - ry * 0.15), (cx - rx * 0.45, cy + ry * 0.25), (cx - rx * 0.15, cy + ry * 0.5)),
      stroke: st(rgb("#8a8a8a"), 1.2pt))
  }
  // 中小液滴群
  for i in range(0, 110) {
    let xx = 65 + calc.rem(i * 67, 1060)
    let yy = 880 + calc.rem(i * 43, 930)
    // 避开大液滴区域
    let ok = true
    for (cx, cy, rx, ry) in big {
      if (xx - cx) * (xx - cx) + (yy - cy) * (yy - cy) < (rx + 12) * (rx + 12) { ok = false }
    }
    if ok {
      let rr = 4 + calc.rem(i * 11, 13)
      draw.circle(P(xx, yy), radius: rr * u, fill: rgb("#2a2a2a"), stroke: st(rgb("#101010"), 0.5pt))
      if rr > 10 { draw.circle(P(xx - rr * 0.3, yy - rr * 0.3), radius: rr * 0.22 * u, fill: rgb("#e8e8e8"), stroke: none) }
    }
  }

  // 图注 b
  txt(20, 1865, [b. 滴状冷凝典型照片], size: 6.6pt, anchor: "west")
  txt(20, 1910, [Professor Borivoje B. Mikić. Notice the dry paths on the left], size: 6.6pt, anchor: "west")
  txt(20, 1955, [以及中间液滴尾迹处。], size: 6.6pt, anchor: "west")
})
