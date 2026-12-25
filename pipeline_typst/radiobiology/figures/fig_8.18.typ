// =====================================================================
// 图 8.18 —— 辐射诱导染色体断裂、双着丝粒染色体（dicentric）与
// 无着丝粒片段（acentric fragment）及中期铺展中的 dic / ace 识别
// 原图：fig_8.18.png（1246×368 px）
// 纯 CeTZ 手绘：(a) 正常染色体→断裂（闪电）→双着丝粒+无着丝粒片段；
// (b) 中期染色体铺展（示意）与红圈标注的 dic、ace。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1246
#let H = 368
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let c-purple = rgb("#7a2a6a")
#let c-blue = rgb("#2a3a8a")

// 正常染色体（X 形：两条染色单体 + 着丝粒）
#let xchrom(cx, cy, top: 30, bot: 130, color: c-purple) = {
  let w = 26
  // 四条臂
  draw.line(P(cx - w, cy - bot), P(cx - w, cy), stroke: (paint: color, thickness: 9pt, cap: "round"))
  draw.line(P(cx - w, cy), P(cx - w, cy + top), stroke: (paint: color, thickness: 9pt, cap: "round"))
  draw.line(P(cx + w, cy - bot), P(cx + w, cy), stroke: (paint: color, thickness: 9pt, cap: "round"))
  draw.line(P(cx + w, cy), P(cx + w, cy + top), stroke: (paint: color, thickness: 9pt, cap: "round"))
  // 着丝粒（浅色圆）
  draw.circle(P(cx, cy), radius: 9 * u, fill: color.lighten(30%), stroke: color)
}

// 断裂后的两个片段（上下分离）
#let broken(cx, cy, color, gap: 26) = {
  let w = 26
  for sx in (-1, 1) {
    draw.line(P(cx + sx * w, cy - 100), P(cx + sx * w, cy - gap / 2 - 6), stroke: (paint: color, thickness: 9pt, cap: "round"))
    draw.line(P(cx + sx * w, cy + gap / 2 + 6), P(cx + sx * w, cy + 100), stroke: (paint: color, thickness: 9pt, cap: "round"))
  }
}

// 双着丝粒染色体（上紫下蓝）
#let dicentric(cx, cy) = {
  let w = 26
  for sx in (-1, 1) {
    draw.line(P(cx + sx * w, cy - 130), P(cx + sx * w, cy - 10), stroke: (paint: c-purple, thickness: 10pt, cap: "round"))
    draw.line(P(cx + sx * w, cy + 10), P(cx + sx * w, cy + 130), stroke: (paint: c-blue, thickness: 10pt, cap: "round"))
  }
  draw.circle(P(cx, cy - 30), radius: 9 * u, fill: c-purple.lighten(30%), stroke: c-purple)
  draw.circle(P(cx, cy + 30), radius: 9 * u, fill: c-blue.lighten(30%), stroke: c-blue)
  // 中央连接
  draw.line(P(cx - w, cy), P(cx + w, cy), stroke: (paint: c-purple, thickness: 9pt))
}

// 无着丝粒片段（两个游离染色单体，上蓝下紫）
#let fragment(cx, cy) = {
  let w = 22
  for sx in (-1, 1) {
    draw.line(P(cx + sx * w, cy - 40), P(cx + sx * w, cy - 2), stroke: (paint: c-blue, thickness: 10pt, cap: "round"))
    draw.line(P(cx + sx * w, cy + 2), P(cx + sx * w, cy + 44), stroke: (paint: c-purple, thickness: 10pt, cap: "round"))
  }
}

// 中期铺展的小染色体（灰）
#let spread-chrom(cx, cy, ang, len) = {
  for sx in (-1, 1) {
    let pts = ()
    for i in range(6) {
      let t = i / 5
      let x = sx * 3 + 2 * calc.sin(t * 3.14) * sx
      let y = (t - 0.5) * len
      pts.push(P(cx + x * calc.cos(ang) - y * calc.sin(ang), cy + x * calc.sin(ang) + y * calc.cos(ang)))
    }
    draw.line(..pts, stroke: (paint: rgb("#3a3a3a"), thickness: 2.4pt, cap: "round"))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  T(20, 30, [*a*], size: 13pt)
  T(120, 52, [正常], size: 12pt)
  T(120, 72, [染色体], size: 12pt)
  xchrom(78, 230, top: 130, bot: 30, color: c-purple)
  xchrom(162, 230, top: 130, bot: 30, color: c-blue)
  // 右箭头
  draw.line(P(236, 222), P(310, 222), stroke: (paint: black, thickness: 2pt))
  draw.line(P(310, 222), P(296, 214), stroke: 2pt)
  draw.line(P(310, 222), P(296, 230), stroke: 2pt)
  // Radiation induced chromosomal breaks
  T(438, 52, [辐射诱导的], size: 12pt)
  T(438, 72, [染色体断裂], size: 12pt)
  broken(366, 230, c-purple)
  broken(490, 230, c-blue)
  // 闪电
  draw.line(P(426, 156), P(402, 238), P(436, 238), P(412, 316), P(462, 220), P(430, 220), P(452, 156), close: true, fill: rgb("#f2c94c"), stroke: rgb("#c9a02a"))
  // 右箭头
  draw.line(P(536, 222), P(614, 222), stroke: (paint: black, thickness: 2pt))
  draw.line(P(614, 222), P(600, 214), stroke: 2pt)
  draw.line(P(614, 222), P(600, 230), stroke: 2pt)
  // dicentric + acentric fragment
  T(710, 34, [双着丝粒], size: 12pt)
  T(710, 54, [染色体], size: 12pt)
  dicentric(678, 228)
  T(800, 146, [无着丝粒], size: 12pt)
  T(800, 166, [片段], size: 12pt)
  fragment(786, 242)

  // ================= (b) =================
  T(880, 30, [*b*], size: 13pt)
  // 铺展（圆形分布）
  let specs = (
    (970, 176, 30deg, 14), (1010, 120, 40deg, 20), (1060, 92, 62deg, 30), (1116, 82, -62deg, 34),
    (1186, 106, 30deg, 14), (1220, 150, 72deg, 28), (936, 214, 50deg, 26), (1000, 182, 80deg, 22),
    (1050, 626, 0deg, 0), (1158, 238, 60deg, 28), (1212, 264, 40deg, 24), (954, 272, -30deg, 32),
    (1010, 250, 30deg, 26), (1092, 294, 70deg, 20), (1160, 330, 35deg, 28), (1222, 202, 85deg, 22),
    (902, 314, 100deg, 40), (962, 314, 60deg, 24), (1028, 302, -20deg, 32), (1082, 336, 50deg, 26),
  )
  for (cx, cy, ang, len) in specs {
    if len > 0 {
      spread-chrom(cx, cy, ang, len)
    }
  }
  // 红圈 dic（右上方）
  draw.rect(P(1190, 44), P(1240, 98), fill: none, stroke: (paint: rgb("#c92a2a"), thickness: 2pt), radius: 10pt)
  T(1214, 36, [dic], size: 11pt)
  // 红圈 ace（中部）
  draw.circle(P(1127, 122), radius: 24 * u, fill: none, stroke: (paint: rgb("#c92a2a"), thickness: 2pt))
  T(1086, 150, [ace], size: 11pt)
})
