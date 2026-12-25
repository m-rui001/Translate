// =====================================================================
// 图 4.13 —— 加强轮廓线与填充线之间的接合
// 原图：figures/fig4.13.jpg（510×250）
// 结构：轴测圆柱体的顶面（圆形）：外缘红色轮廓线 2 圈、中央凸台
//       红色轮廓线；内部为浅黄色水平填充线（填充线）；右侧
//       引线标注 轮廓线 与 填充线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 250
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let red = rgb("#b83a3a")
#let red2 = rgb("#7a1a1a")
#let hatch = rgb("#d8d080")
#let hatch2 = rgb("#a8a050")
#let body = rgb("#6a6a7a")
#let body2 = rgb("#4a4a58")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 圆柱体侧壁（深蓝灰）----
  // 侧面（底部梯形）
  pl(((14, 132), (14, 206), (230, 250), (230, 176)), close: true, fill: body, stroke: 0.7pt + body2)
  // 顶部圆盘（大椭圆）
  ell(122, 120, 108, 92, fill: rgb("#8a8a98"), stroke: 0.8pt + body2)
  // 顶面红色轮廓环（外缘）：多条同心椭圆
  for r in (104, 92, 82) {
    ell(122, 120, r, r * 0.85, stroke: st(red, 2.6pt))
  }
  // 中央凸台（椭圆环）
  ell(122, 120, 34, 30, fill: rgb("#70707c"), stroke: st(red, 3.0pt))
  ell(122, 120, 27, 23, fill: rgb("#5a5a66"), stroke: st(red2, 1.2pt))
  // 中央小灰色圆环
  ell(122, 120, 20, 17, fill: rgb("#7a7a88"), stroke: st(red, 1.6pt))
  ell(122, 120, 15, 12, fill: rgb("#9a9aa8"), stroke: st(red2, 0.8pt))

  // ---- 填充线（浅黄水平条），限制在圆盘内、避开中央凸台 ----
  // 使用椭圆方程求水平线与外圆交点
  let cx = 122
  let cy = 120
  let rx = 92
  let ry = 78
  for k in range(0, 24) {
    let y = cy - ry + 8 + k * 6.4
    let dy = (y - cy) / ry
    if calc.abs(dy) < 0.97 {
      let hw = rx * calc.sqrt(1 - dy * dy)
      let xa = cx - hw
      let xb = cx + hw
      // 避开中央凸台（若 y 在凸台内，则分两段）
      let hole = calc.abs(y - cy) < 27
      if hole {
        let hh = 40 * calc.sqrt(1 - ((y - cy) / 30) * ((y - cy) / 30))
        draw.rect(P(xa + 3, y), P(cx - hh - 3, y + 3.6), fill: hatch, stroke: 0.4pt + hatch2)
        draw.rect(P(cx + hh + 3, y), P(xb - 3, y + 3.6), fill: hatch, stroke: 0.4pt + hatch2)
      } else {
        draw.rect(P(xa + 3, y), P(xb - 3, y + 3.6), fill: hatch, stroke: 0.4pt + hatch2)
      }
    }
  }
  // 重新画轮廓边（覆盖填充线端部）
  for r in (104, 92) {
    ell(cx, cy, r, r * 0.85, stroke: st(red, 2.4pt))
  }
  ell(cx, cy, 34, 30, stroke: st(red, 3.0pt))
  ell(cx, cy, 20, 17, stroke: st(red, 1.6pt))

  // ---- 右侧标注与引线 ----
  txt(352, 78, [轮廓线], size: 15pt, fill: black)
  ln((342, 78), (232, 106), stroke: st(black, 1.0pt))
  pl(((232, 106), (246, 98), (238, 112)), close: true, fill: black, stroke: none)
  ln((342, 82), (286, 62), stroke: st(black, 1.0pt))
  pl(((286, 62), (300, 58), (290, 72)), close: true, fill: black, stroke: none)
  txt(352, 168, [填充线], size: 15pt, fill: black)
  ln((342, 158), (288, 178), stroke: st(black, 1.0pt))
  pl(((288, 178), (302, 170), (296, 186)), close: true, fill: black, stroke: none)
})
