// ============================================================
//  ch3_fig3_3 —— 图 3.3 梗死模型中的记录位点与双心室形态
//  原图尺寸 1533×368 px。三幅子图横排：左为红色梗死区片上标注的
//  7 个黄色记录位点；中、右为红色双心室壳与棕色梗死区的组合。
//  三维形态以矢量曲面示意近似。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 1533
#let H = 368
#let u = 15.0cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let red = rgb("#c04a3a")
#let red-d = rgb("#9a3428")
#let red-l = rgb("#d86a58")
#let brown = rgb("#7a4a4a")
#let brown-l = rgb("#9a6a68")
#let yellow = rgb("#f0d040")

#let rotell(cx, cy, rx, ry, rot, fill, stroke: none, n: 48) = {
  let a = rot * calc.pi / 180
  let pts = ()
  for i in range(n) {
    let t = 2 * calc.pi * i / n
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    pts.push(p-pt(cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a), u))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// 绿色心肌（中、右两幅双心室模型）
#let egg = rgb("#b8c8a8")
#let egg-d = rgb("#9eb08a")
#let cav = rgb("#e2e8d6")

#let heart(cx, cy, s, patch_col) = {
  // 双心室外形（浅绿心肌）
  rotell(cx, cy, 150 * s, 118 * s, -8, egg)
  // 暗部
  rotell(cx - 48 * s, cy + 44 * s, 84 * s, 64 * s, -16, egg-d)
  // 高光
  rotell(cx - 74 * s, cy - 46 * s, 38 * s, 28 * s, -24, rgb("#c8d8ba"))
  // 心腔浅色
  rotell(cx - 16 * s, cy - 6 * s, 78 * s, 68 * s, -8, cav)
  // 顶部血管
  p-line(u, ((cx - 56 * s, cy - 106 * s), (cx - 48 * s, cy - 142 * s), (cx - 20 * s, cy - 146 * s), (cx - 16 * s, cy - 110 * s)), color: egg-d, thickness: 9pt * s)
  p-line(u, ((cx + 10 * s, cy - 106 * s), (cx + 20 * s, cy - 136 * s), (cx + 46 * s, cy - 134 * s), (cx + 42 * s, cy - 102 * s)), color: egg-d, thickness: 8pt * s)
  // 梗死区斑块（前上部心肌表面）
  if patch_col == red {
    // 中部：仅左上缘小片红色梗死
    rotell(cx - 58 * s, cy - 84 * s, 22 * s, 13 * s, -28, patch_col)
    rotell(cx - 22 * s, cy - 72 * s, 9 * s, 7 * s, -12, red-l)
  } else {
    // 右部：顶部大片棕色梗死（两连片）
    rotell(cx - 14 * s, cy - 84 * s, 92 * s, 38 * s, -10, patch_col)
    rotell(cx + 72 * s, cy - 54 * s, 46 * s, 34 * s, 24, patch_col)
    rotell(cx - 20 * s, cy - 90 * s, 44 * s, 16 * s, -10, brown-l)
  }
}

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  // ---------- 左：梗死区片（红色）与 7 个黄色记录位点 ----------
  // 不规则红色片状区域（横向延展的梗死片）
  draw.line(
    ..(p-pt(70, 150, u), p-pt(150, 70, u), p-pt(300, 44, u), p-pt(440, 66, u), p-pt(500, 130, u), p-pt(470, 210, u), p-pt(390, 290, u), p-pt(280, 322, u), p-pt(170, 300, u), p-pt(90, 240, u)),
    close: true, fill: red, stroke: none,
  )
  // 片内纹理（深浅红块）
  draw.line(
    ..(p-pt(140, 140, u), p-pt(270, 80, u), p-pt(400, 100, u), p-pt(380, 180, u), p-pt(250, 210, u), p-pt(150, 190, u)),
    close: true, fill: red-l, stroke: none,
  )
  rotell(360, 220, 66, 44, 15, red-d)
  // 7 个黄色记录位点
  for (px, py) in ((190, 112), (285, 96), (378, 126), (262, 176), (352, 192), (178, 226), (298, 268)) {
    draw.circle(p-pt(px, py, u), radius: 11 * u, fill: yellow, stroke: 1pt + rgb("#a88818"))
  }

  // ---------- 中、右：双心室 + 红色/棕色梗死 ----------
  heart(690, 180, 1.0, red-l)
  heart(1210, 180, 1.0, brown)
})
