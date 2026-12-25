// ============================================================
// 图 15.x robvis 网站“Traffic Light Plot”设置页截图
// 原图：ch15_ch15-0150_0_robvis-app-traffic-light.png（765×913 px）
// 深色导航栏 + Set-up / Options / Download 三段表单（下拉框、输入框、按钮）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 765
#let H = 913
#let k = kit(W, H, wcm: 10.0)
#let rect = k.rect
#let txt = k.txt
#let ln = k.ln
#let pl = k.pl
#let P = k.P

#let t(x, y, body, size: 5pt, fill: rgb("#333333"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)
#let bcol = rgb("#bdbdbd")

// 下拉框/输入框通用绘制
#let sel(y, label, arrow: true, fill: white) = {
  rect(36, y, 596, y + 34, fill: fill, stroke: st(bcol, 1.0pt), radius: 3pt)
  t(48, y + 17, label, size: 6.2pt, fill: rgb("#555555"))
  if arrow {
    draw.line(P(566, y + 13), P(574, y + 21), P(582, y + 13), stroke: st(rgb("#333333"), 1.4pt))
  }
}

#set page(width: 10.0cm, height: 10.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")
#set smartquote(enabled: false)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 导航栏 ----
  rect(0, 0, W, 40, fill: rgb("#262626"), stroke: none)
  t(9, 20, [robvis], size: 8pt, fill: white)
  rect(83, 0, 146, 40, fill: rgb("#1a1a1a"), stroke: none)
  t(94, 20, [Home], size: 5.2pt, fill: white)
  t(163, 20, [Traffic Light Plot], size: 5.2pt, fill: white)
  t(286, 20, [Weighted Summary Plot], size: 5.2pt, fill: white)
  t(446, 20, [About], size: 5.2pt, fill: white)
  t(500, 20, [FAQs], size: 5.2pt, fill: white)

  // ---- 标题 ----
  t(13, 103, [Traffic light visualisation of risk-of-bias assessments], size: 10.4pt, fill: rgb("#555555"))

  // ---- 表单面板 ----
  rect(13, 133, 619, 913, fill: rgb("#f7f7f7"), stroke: st(rgb("#dddddd"), 1.2pt))

  // ===== Set-up =====
  t(36, 174, [Set-up], size: 8.6pt, fill: rgb("#222222"), weight: "bold")
  t(36, 208, [Choose CSV file:], size: 4.8pt)
  // 文件选择控件
  rect(36, 221, 124, 261, fill: rgb("#e4e4e4"), stroke: st(bcol, 1.0pt), radius: 2pt)
  t(53, 241, [Browse...], size: 5.6pt, fill: rgb("#444444"))
  rect(124, 221, 596, 261, fill: rgb("#f2f2f2"), stroke: st(bcol, 1.0pt))
  t(138, 241, [No file selected], size: 5.6pt, fill: rgb("#777777"))
  t(36, 318, [Specify assessment tool used:], size: 4.8pt)
  sel(329, [Choose])
  // Reset 按钮
  rect(36, 381, 101, 421, fill: rgb("#e4e4e4"), stroke: st(bcol, 1.0pt), radius: 2pt)
  t(53, 401, [Reset], size: 5.6pt, fill: rgb("#444444"))
  ln((36, 443), (596, 443), stroke: st(rgb("#dddddd"), 1.0pt))

  // ===== Options =====
  t(36, 478, [Options], size: 8.6pt, fill: rgb("#222222"), weight: "bold")
  t(36, 511, [Choose colour scheme:], size: 4.8pt)
  sel(521, [Cochrane colours])
  t(36, 591, [Choose point size], size: 4.8pt)
  sel(601, [15], arrow: false)
  t(36, 664, [Choose text size:], size: 4.8pt)
  sel(674, [12])
  ln((36, 742), (596, 742), stroke: st(rgb("#dddddd"), 1.0pt))

  // ===== Download =====
  t(36, 773, [Download], size: 8.6pt, fill: rgb("#222222"), weight: "bold")
  t(36, 805, [Specify download format:], size: 4.8pt)
  sel(816, [Choose])
  // Download plot 按钮
  rect(36, 870, 187, 913, fill: rgb("#e4e4e4"), stroke: st(bcol, 1.0pt), radius: 2pt)
  let ix = 57
  let iy = 891
  ln((ix, iy - 9), (ix, iy + 2), stroke: st(rgb("#333333"), 1.6pt))
  pl(((ix - 5, iy - 3), (ix, iy + 3), (ix + 5, iy - 3)), stroke: st(rgb("#333333"), 1.6pt))
  ln((ix - 8, iy + 8), (ix + 8, iy + 8), stroke: st(rgb("#333333"), 1.6pt))
  t(70, 891, [Download plot], size: 5.6pt, fill: rgb("#333333"))
})
