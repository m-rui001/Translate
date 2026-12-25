// =====================================================================
// 图 ch12_fig10 —— 2019-05-06 楚科奇海海冰分割案例（DAU-Net vs MASIE-NHI）
// 原图 924×902：a 区域底图（64°N~68°N，172°W~164°W，含黄色放大框）；
// 右侧黄色虚线框内 b SAR 图像 / c DAU-Net / d MASIE-NHI 三个放大图；
// 左下角图例 海冰 / 水体 / Land
// 注：SAR 与海冰分布为矢量纹理示意近似
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 902
#let wcm = 12.5
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let rnd(state) = calc.rem(state * 1103515245 + 12345, 2147483648)
#let yellow = rgb("#f0c000")

// 斜置四边形图：内容用 kind 标识
#let tilted-map(x0, y0, pw, ph, kind, seed) = {
  let A = (x0, y0 + ph * 0.12)
  let B = (x0 + pw, y0)
  let Cc = (x0 + pw * 0.86, y0 + ph * 0.94)
  let D = (x0 + pw * 0.08, y0 + ph)
  if kind == "map" {
    // 底图：黑=水，深灰=冰，浅灰=陆
    poly((A, B, Cc, D), fill: rgb("#1a1a1a"), stroke: 0.4pt)
    // 冰区（深灰带，沿中部至上部）
    poly(((x0 + pw * 0.18, y0 + ph * 0.14), (x0 + pw * 0.78, y0 + ph * 0.06), (x0 + pw * 0.70, y0 + ph * 0.52), (x0 + pw * 0.24, y0 + ph * 0.60)), fill: rgb("#5a5a5a"), stroke: none)
    // 冰区纹理小斑点
    for i in range(260) {
      let r1 = rnd(i * 7 + seed)
      let r2 = rnd(r1 + 11)
      let uu = calc.rem(r1, 1000) / 1000
      let vv = calc.rem(r2, 1000) / 1000
      if vv < 0.62 {
        let px = x0 + pw * (0.16 + 0.64 * uu)
        let py = y0 + ph * (0.04 + 0.72 * vv + 0.12 * (1 - uu))
        ell(px, py, 5, 4, fill: rgb("#8a8a8a"), stroke: none)
      }
    }
    // 陆地（右下角浅灰）
    poly(((x0 + pw * 0.62, y0 + ph * 0.38), (x0 + pw * 0.98, y0 + ph * 0.40), (x0 + pw * 0.84, y0 + ph * 0.94), (x0 + pw * 0.58, y0 + ph * 0.90)), fill: rgb("#7a7a7a"), stroke: none)
  } else if kind == "sar" {
    poly((A, B, Cc, D), fill: rgb("#2a2a2a"), stroke: 0.4pt)
    // 冰区亮纹理
    for i in range(520) {
      let r1 = rnd(i * 5 + seed)
      let r2 = rnd(r1 + 9)
      let uu = calc.rem(r1, 1000) / 1000
      let vv = calc.rem(r2, 1000) / 1000
      if vv < 0.55 + 0.1 * calc.sin(uu * 7) {
        let px = x0 + pw * (0.16 + 0.66 * uu)
        let py = y0 + ph * (0.04 + 0.62 * vv + 0.1 * (1 - uu))
        let s = 3 + calc.rem(r2, 4)
        ell(px, py, s, s * 0.8, fill: rgb("#6a6a6a"), stroke: none)
      }
    }
    // 右下陆地（灰）
    poly(((x0 + pw * 0.62, y0 + ph * 0.38), (x0 + pw * 0.98, y0 + ph * 0.40), (x0 + pw * 0.84, y0 + ph * 0.94), (x0 + pw * 0.58, y0 + ph * 0.90)), fill: rgb("#6a6a6a"), stroke: none)
  } else {
    // 二值：kind="dau"（白冰多、边缘细碎）或 "masie"（白冰带与黑水带平滑）
    poly((A, B, Cc, D), fill: if kind == "dau" { black } else { black }, stroke: 0.4pt)
    if kind == "dau" {
      for i in range(700) {
        let r1 = rnd(i * 5 + seed)
        let r2 = rnd(r1 + 9)
        let uu = calc.rem(r1, 1000) / 1000
        let vv = calc.rem(r2, 1000) / 1000
        let boundary = 0.54 + 0.1 * calc.sin(uu * 8) + 0.05 * calc.sin(uu * 23)
        if vv < boundary {
          let px = x0 + pw * (0.16 + 0.66 * uu)
          let py = y0 + ph * (0.04 + 0.64 * vv + 0.1 * (1 - uu))
          let s = 4 + calc.rem(r2, 5)
          ell(px, py, s, s * 0.8, fill: white, stroke: none)
        }
      }
      // 右下陆地（灰）
      poly(((x0 + pw * 0.62, y0 + ph * 0.38), (x0 + pw * 0.98, y0 + ph * 0.40), (x0 + pw * 0.84, y0 + ph * 0.94), (x0 + pw * 0.58, y0 + ph * 0.90)), fill: rgb("#808080"), stroke: none)
    } else {
      // MASIE-NHI：粗条带白冰
      poly(((x0 + pw * 0.14, y0 + ph * 0.2), (x0 + pw * 0.42, y0 + ph * 0.08), (x0 + pw * 0.34, y0 + ph * 0.62), (x0 + pw * 0.18, y0 + ph * 0.72)), fill: white, stroke: none)
      poly(((x0 + pw * 0.44, y0 + ph * 0.06), (x0 + pw * 0.86, y0 + ph * 0.02), (x0 + pw * 0.74, y0 + ph * 0.44), (x0 + pw * 0.50, y0 + ph * 0.48)), fill: white, stroke: none)
      // 粗糙边缘黑点
      for i in range(240) {
        let r1 = rnd(i * 7 + seed)
        let r2 = rnd(r1 + 9)
        let uu = calc.rem(r1, 1000) / 1000
        let vv = calc.rem(r2, 1000) / 1000
        let px = x0 + pw * (0.14 + 0.72 * uu)
        let py = y0 + ph * (0.04 + 0.66 * vv + 0.08 * (1 - uu))
        ell(px, py, 3, 2.4, fill: if vv < 0.4 { black } else { white }, stroke: none)
      }
      // 右下陆地（灰）
      poly(((x0 + pw * 0.62, y0 + ph * 0.38), (x0 + pw * 0.98, y0 + ph * 0.40), (x0 + pw * 0.84, y0 + ph * 0.94), (x0 + pw * 0.58, y0 + ph * 0.90)), fill: rgb("#808080"), stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：区域底图 a =================
  txt(140, 22, [2019 年 5 月 6 日], size: 13pt, weight: "bold")
  let mx = 36; let my = 58; let mw = 300; let mh = 560
  rect(mx, my, mx + mw, my + mh, fill: white, stroke: 0.6pt)
  // 经纬度刻度
  let lons = ("172°0'0\"W", "170°0'0\"W", "168°0'0\"W", "166°0'0\"W", "164°0'0\"W")
  for i in range(5) {
    let x = mx + 24 + i * (mw - 48) / 4
    ln(((x, my), (x, my + 5)), stroke: 0.5pt)
    txt(x, my - 2, lons.at(i), size: 6.5pt)
    txt(x, my + mh + 10, lons.at(i), size: 6.5pt)
  }
  let lats = ("68°0'0\"N", "67°0'0\"N", "66°0'0\"N", "65°0'0\"N", "64°0'0\"N")
  for i in range(5) {
    let y = my + 20 + i * (mh - 40) / 4
    ln(((mx, y), (mx + 5, y)), stroke: 0.5pt)
    ln(((mx + mw - 5, y), (mx + mw, y)), stroke: 0.5pt)
    txt(mx - 4, y, lats.at(i), size: 6.5pt, anchor: "east")
    txt(mx + mw + 4, y, lats.at(i), size: 6.5pt, anchor: "west")
  }
  tilted-map(mx + 40, my + 28, mw - 80, mh - 56, "map", 3)
  txt(mx + mw / 2, my + mh + 22, [a], size: 11pt, weight: "bold")

  // 黄色放大框（底图上部）
  rect(mx + 66, my + 62, mx + 232, my + 132, fill: none, stroke: (paint: yellow, thickness: 3pt))
  // 黄色连接线到右侧虚线框
  ln(((mx + 232, my + 62), (430, 30), (480, 30)), stroke: (paint: yellow, thickness: 2pt))
  ln(((mx + 232, my + 132), (444, 862), (480, 862)), stroke: (paint: yellow, thickness: 2pt))
  arr((466, 36), (480, 30), stroke: 2pt, fill: yellow, scale: 0.7)
  arr((466, 862), (480, 862), stroke: 2pt, fill: yellow, scale: 0.7)
  // 右侧黄色虚线框
  draw.line(P(480, 20), P(900, 20), P(900, 878), P(480, 878), close: true, fill: none, stroke: (paint: yellow, thickness: 3pt, dash: "dashed"))

  // ================= 右：三个放大图 =================
  let rows = ((456, 88, "SAR 图像", "sar", "b"), (608, 376, "DAU-Net", "dau", "c"), (752, 618, "MASIE-NHI", "masie", "d"))
  for r in rows {
    txt(492, r.at(0) + 102, r.at(2), size: 10pt, weight: "bold")
    tilted-map(552, r.at(0), 326, 206, r.at(3), r.at(0))
    txt(700, r.at(0) + 214, r.at(4), size: 10pt)
  }

  // 左下角图例
  rect(48, 700, 170, 736, fill: white, stroke: 0.8pt)
  txt(176, 718, [海冰], size: 10pt, weight: "bold", anchor: "west")
  rect(48, 752, 170, 788, fill: black, stroke: 0.8pt)
  txt(176, 770, [水体], size: 10pt, weight: "bold", anchor: "west")
  rect(48, 804, 170, 840, fill: rgb("#808080"), stroke: 0.8pt)
  txt(176, 822, [陆地], size: 10pt, weight: "bold", anchor: "west")
})
