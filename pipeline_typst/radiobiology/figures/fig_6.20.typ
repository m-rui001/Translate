// =====================================================================
// 图 6.20 —— 靶向放射性核素偶联药物（radiopharmaceutical）基本组成
// 原图：fig_6.20.png（617×447 px）
// 纯 CeTZ 手绘：左上辐射标识圆 + 蓝色连接杆 + 左下粉紫靶向基团椭圆；
// 右侧三个横向椭圆：Chelator + Radionuclide（灰）、Linker molecule（蓝）、
// Targeting moiety（粉紫），左右黑色方括号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 447
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 11pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 横向椭圆
#let ell(cx, cy, rx, ry, fill, text) = {
  let pts = ()
  for i in range(72) {
    let a = i / 72 * 360deg
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
  T(cx, cy, text, size: 11pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧图标 =================
  // 两条蓝色连接杆
  draw.rect(P(88, 64), P(98, 108), fill: rgb("#8fd4f2"), stroke: none)
  draw.rect(P(104, 64), P(114, 108), fill: rgb("#8fd4f2"), stroke: none)
  // 辐射标识圆（外灰圈 + 黑扇叶）
  draw.circle(P(100, 42), radius: 44 * u, fill: rgb("#f2f2f2"), stroke: (paint: rgb("#333333"), thickness: 4pt))
  for k in range(3) {
    let a0 = (-90 + k * 120 - 30) * 1deg
    let a1 = (-90 + k * 120 + 30) * 1deg
    let pts = (P(100, 42), P(100 + 26 * calc.cos(a0), 42 + 26 * calc.sin(a0)))
    for j in range(1, 7) {
      let a = a0 + (a1 - a0) * j / 6
      pts.push(P(100 + 26 * calc.cos(a), 42 + 26 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#333333"), stroke: none)
  }
  draw.circle(P(100, 42), radius: 6 * u, fill: rgb("#f2f2f2"), stroke: none)
  draw.circle(P(100, 42), radius: 4 * u, fill: rgb("#333333"), stroke: none)

  // 左下靶向基团椭圆（粉紫、深紫描边）
  let pts = ()
  for i in range(72) {
    let a = i / 72 * 360deg
    pts.push(P(100 + 64 * calc.cos(a), 330 + 96 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: rgb("#d9a8c8"), stroke: (paint: rgb("#6a2a6a"), thickness: 2pt))

  // ================= 右侧三个部件椭圆 =================
  ell(372, 62, 166, 48, rgb("#e2e2e2"), [螯合剂 + 放射性核素])
  ell(366, 215, 162, 52, rgb("#8fd4f2"), [连接分子])
  ell(372, 356, 176, 62, rgb("#d9a8c8"), [靶向基团])

  // 方括号
  draw.line(P(14, 140), P(14, 320), stroke: (paint: black, thickness: 3pt))
  draw.line(P(14, 140), P(24, 140), stroke: (paint: black, thickness: 3pt))
  draw.line(P(14, 320), P(24, 320), stroke: (paint: black, thickness: 3pt))
  draw.line(P(566, 130), P(566, 294), stroke: (paint: black, thickness: 3pt))
  draw.line(P(566, 130), P(556, 130), stroke: (paint: black, thickness: 3pt))
  draw.line(P(566, 294), P(556, 294), stroke: (paint: black, thickness: 3pt))
})
