// =====================================================================
// 图 8.2 —— 放疗后非恶性肿瘤（Non-malignant conditions）的相对发病率
// 原图：fig_8.2.png（1244×1482 px）
// 纯 CeTZ 手绘：10 层同心彩色弧形带（由内到外百分比 78%→32%）、
// 中央 "Non-malignant conditions" 白圆、右侧百分比引线与底部彩色
// 病名列表（Keloid ... Tendinitis）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1244
#let H = 1482
#let wcm = 17
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 从内到外：病名、百分比、颜色
#let data = (
  ("瘢痕疙瘩", "78%", rgb("#e8cc70")),
  ("Graves 眼病", "69%", rgb("#a8c8a8")),
  ("异位骨化", "61%", rgb("#a8d8e8")),
  ("硬纤维瘤/侵袭性纤维瘤病", "54%", rgb("#e8a8a8")),
  ("翼状胬肉", "51%", rgb("#8a8ab0")),
  ("动静脉畸形", "41%", rgb("#c0a0c8")),
  ("组织细胞增生症", "38%", rgb("#c8b090")),
  ("关节病", "37%", rgb("#a0c8c8")),
  ("鼻咽血管纤维瘤", "33%", rgb("#5a88b8")),
  ("肌腱炎", "32%", rgb("#a86aa8")),
)

// 弧形带（折线近似）：屏幕角度 a 从 start 到 end（度），0=右，90=下，180=左，270=上
#let band(cx, cy, r1, r2, a0, a1, color) = {
  let n = 48
  let outer = ()
  let inner = ()
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    outer.push(P(cx + r2 * calc.cos(a), cy + r2 * calc.sin(a)))
    inner.push(P(cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)))
  }
  let pts = outer
  for i in range(n + 1) {
    pts.push(inner.at(n - i))
  }
  draw.line(..pts, close: true, fill: color, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let cx = 150
  let cy = 900
  let r0 = 170
  let dr = 62

  // 中央白圆及文字
  draw.circle(P(cx, cy), radius: 150 * u, fill: rgb("#efefef"), stroke: none)
  T(cx, cy - 18, [*非恶性*], size: 13pt)
  T(cx, cy + 10, [*病变*], size: 13pt)

  // 绘制 10 条弧带（从外到内先画避免边界问题；其实不重叠）
  for (i, (name, pct, col)) in data.enumerate() {
    let r1 = r0 + i * dr
    let r2 = r1 + dr - 10
    // 外圈更长：末端角度随 i 增大而增大（由右向底延伸）
    let a_end = 8 + i * 6.5
    band(cx, cy, r1, r2, 285, a_end, col)
  }

  // 引线与百分比（右侧）
  for (i, (name, pct, col)) in data.enumerate() {
    let r1 = r0 + i * dr
    let rm = r1 + (dr - 10) / 2
    let a_end = (8 + i * 6.5) * 1deg
    let ex = cx + rm * calc.cos(a_end)
    let ey = cy + rm * calc.sin(a_end)
    draw.circle(P(ex, ey), radius: 7 * u, fill: col, stroke: none)
    // 横向引线到右缘
    let ly = 44 + (9 - i) * 63
    draw.line(P(ex, ey), P(ex + 22, ey), P(1018, ly), P(1130, ly), stroke: (paint: col, thickness: 3pt))
    T(1182, ly, pct, size: 15pt, anchor: "east")
  }

  // 底部病名列表（右侧，颜色对应）
  for (i, (name, pct, col)) in data.enumerate() {
    let yy = 950 + i * 52
    // 色块
    draw.rect(P(702, yy - 12), P(730, yy + 14), fill: col, stroke: none)
    T(742, yy, name, size: 15pt, fill: col.darken(10%), anchor: "west")
  }
})
