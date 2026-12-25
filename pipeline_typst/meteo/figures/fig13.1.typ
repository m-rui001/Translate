// =====================================================================
// 图 13.1 —— 矩形模式网格的水平视图（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig13.1.png（771×757 px）
//
// 白色区域为海洋格点，黄色为陆地；只显示非零变量：
//   T（示踪物，绿）、u（纬向速度，红）、v（经向速度，蓝）、ξ（涡度，橙）。
// 橙色索引 j 对应网格线，绿色索引 j+1 对应单元中心；i 同理。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 771
#let H = 757
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1a1a1a")
#let c-blue = rgb("#2f5597")
#let c-red = rgb("#d62728")
#let c-green = rgb("#2e8b3d")
#let c-orange = rgb("#e67e22")
#let c-land = rgb("#fff9a8")

#let tag(x, y, body) = {
  draw.rect(P(x - 14, y - 13), P(x + 14, y + 13), fill: white, stroke: none)
  draw.content(P(x, y), body)
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 陆地（黄色带）：顶部、底部、左列、右列 ----
  draw.rect(P(60, 20), P(750, 118), fill: c-land, stroke: none)
  draw.rect(P(60, 611), P(750, 710), fill: c-land, stroke: none)
  draw.rect(P(60, 118), P(158, 611), fill: c-land, stroke: none)
  draw.rect(P(651, 118), P(750, 611), fill: c-land, stroke: none)

  // ---- 网格线：外框与内部实线 ----
  draw.rect(P(60, 20), P(750, 710), stroke: 1.4pt + c-ink)
  draw.line(P(60, 118), P(750, 118), stroke: 1.4pt + c-ink)
  draw.line(P(60, 611), P(750, 611), stroke: 1.4pt + c-ink)
  draw.line(P(158, 20), P(158, 710), stroke: 1.4pt + c-ink)
  draw.line(P(651, 20), P(651, 710), stroke: 1.4pt + c-ink)
  for y in (217, 315, 414, 513) {
    draw.line(P(158, y), P(651, y), stroke: 1.4pt + c-ink)
  }
  // ---- 内部竖直虚线 ----
  for x in (252, 345, 440, 533) {
    draw.line(P(x, 118), P(x, 611), stroke: (paint: c-ink, thickness: 1.2pt, dash: (array: (5pt, 5pt))))
  }

  // ---- ξ（橙）：格点 ----
  for y in (217, 315, 414, 513) {
    for x in (158, 252, 345, 440, 533, 651) {
      tag(x, y, text(fill: c-orange)[$xi$])
    }
  }
  for y in (167, 562) {
    for x in (252, 345, 440, 533) {
      tag(x, y, text(fill: c-orange)[$xi$])
    }
  }
  // ---- v（蓝）：单元南北面心 ----
  for y in (217, 315, 414, 513) {
    for x in (205, 299, 393, 486, 592) {
      tag(x, y, text(fill: c-blue)[$v$])
    }
  }
  // ---- T（绿）与 u（红）：单元内部 ----
  for y in (167, 266, 364, 463, 562) {
    for (i, x) in (187, 282, 376, 471, 565).enumerate() {
      draw.content(P(x, y), text(fill: c-green)[$T$])
      draw.content(P(x + 45, y), text(fill: c-red)[$u$])
    }
  }

  // ---- 左侧索引 ----
  draw.content(P(48, 20), text(fill: c-orange)[$J$], anchor: "east")
  draw.content(P(48, 68), text(fill: c-green)[$J$], anchor: "east")
  draw.content(P(48, 118), text(fill: c-orange)[$J-1$], anchor: "east")
  draw.content(P(48, 167), text(fill: c-green)[$J-1$], anchor: "east")
  draw.content(P(48, 217), text(fill: c-orange)[$j+1$], anchor: "east")
  draw.content(P(48, 266), text(fill: c-green)[$j+1$], anchor: "east")
  draw.content(P(48, 315), text(fill: c-orange)[$j$], anchor: "east")
  draw.content(P(48, 364), text(fill: c-green)[$j$], anchor: "east")
  draw.content(P(48, 414), text(fill: c-orange)[$j-1$], anchor: "east")
  draw.content(P(48, 463), text(fill: c-green)[$j-1$], anchor: "east")
  draw.content(P(48, 513), text(fill: c-orange)[$2$], anchor: "east")
  draw.content(P(48, 562), text(fill: c-green)[$2$], anchor: "east")
  draw.content(P(48, 611), text(fill: c-orange)[$1$], anchor: "east")
  draw.content(P(48, 660), text(fill: c-green)[$1$], anchor: "east")
  // ---- 底部 i 索引（绿/橙成对） ----
  draw.content(P(95, 736), text(fill: c-green)[$1$])
  draw.content(P(127, 736), text(fill: c-orange)[$1$])
  draw.content(P(190, 736), text(fill: c-green)[$2$])
  draw.content(P(222, 736), text(fill: c-orange)[$2$])
  draw.content(P(280, 736), text(fill: c-green)[$i-1$])
  draw.content(P(312, 736), text(fill: c-orange)[$i-1$])
  draw.content(P(380, 736), text(fill: c-green)[$i$])
  draw.content(P(412, 736), text(fill: c-orange)[$i$])
  draw.content(P(470, 736), text(fill: c-green)[$i+1$])
  draw.content(P(502, 736), text(fill: c-orange)[$i+1$])
  draw.content(P(570, 736), text(fill: c-green)[$I-1$])
  draw.content(P(602, 736), text(fill: c-orange)[$I-1$])
  draw.content(P(675, 736), text(fill: c-green)[$I$])
  draw.content(P(707, 736), text(fill: c-orange)[$I$])
})
