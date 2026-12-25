// ============================================================
//  ch3_fig3_2 —— 图 3.2 三组双心室模型（A、B、C）及梗死区位置
//  原图尺寸 1533×512 px。三幅三维双心室模型横排：浅绿色半透明
//  心室壳 + 棕色梗死区；面板间以黑色箭头连接，左上方标注 A/B/C。
//  三维体以半透明矢量曲面示意近似。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 1533
#let H = 512
#let u = 15.0cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let egg = rgb("#8fbf9a")       // 半透明心肌（绿）
#let egg-d = rgb("#5e9a70")     // 心肌暗面
#let cav = rgb("#d8e8dc")       // 心腔（浅）
#let inf = rgb("#8a5a3a")       // 梗死区（棕）
#let inf-l = rgb("#a87850")
#let vessel = rgb("#6a8a7a")

#let st-like(c) = if c == none { none } else { 0.9pt + c }

// 旋转椭圆多边形（像素坐标）
#let rotell(u, cx, cy, rx, ry, rot, fill, stroke, n: 48) = {
  let a = rot * calc.pi / 180
  let pts = ()
  for i in range(n) {
    let t = 2 * calc.pi * i / n
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    pts.push((cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a)))
  }
  p-line(u, pts, color: if stroke == none { fill } else { stroke }, thickness: 0.9pt, closed: true)
  if fill != none {
    draw.line(..pts.map(q => p-pt(q.at(0), q.at(1), u)), close: true, fill: fill, stroke: st-like(stroke))
  }
}

// 单幅双心室模型
#let heart(cx, cy, s, patch: "前") = {
  // 右心室（前方偏右的浅色壳）
  rotell(u, cx + 38 * s, cy + 10 * s, 78 * s, 104 * s, 18, rgb("#9fc8aa"), none)
  // 左心室外壁（绿色椭球）
  rotell(u, cx - 18 * s, cy, 92 * s, 118 * s, -12, egg, none)
  // 心尖斜切（下部深色）
  rotell(u, cx - 34 * s, cy + 56 * s, 56 * s, 50 * s, -18, egg-d, none)
  // 心腔（浅色内腔）
  rotell(u, cx - 14 * s, cy - 6 * s, 56 * s, 84 * s, -10, cav, none)
  // 心肌透亮高光
  rotell(u, cx - 44 * s, cy - 44 * s, 24 * s, 40 * s, -20, rgb("#b4d4bc"), none)
  // 顶部大血管残端
  p-line(u, ((cx - 44 * s, cy - 96 * s), (cx - 36 * s, cy - 136 * s), (cx - 10 * s, cy - 140 * s), (cx - 4 * s, cy - 108 * s)), color: vessel, thickness: 7pt * s)
  p-line(u, ((cx + 10 * s, cy - 100 * s), (cx + 22 * s, cy - 130 * s), (cx + 44 * s, cy - 128 * s), (cx + 40 * s, cy - 96 * s)), color: vessel, thickness: 6pt * s)
  // 梗死区（棕色斑块）
  if patch == "前" {
    rotell(u, cx + 18 * s, cy + 16 * s, 36 * s, 58 * s, 10, inf, none)
    rotell(u, cx + 26 * s, cy + 8 * s, 20 * s, 32 * s, 10, inf-l, none)
  } else {
    rotell(u, cx - 50 * s, cy - 4 * s, 30 * s, 62 * s, -15, inf, none)
    rotell(u, cx - 54 * s, cy - 8 * s, 16 * s, 34 * s, -15, inf-l, none)
  }
}

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  heart(250, 280, 1.0, patch: "前")
  heart(770, 280, 1.0, patch: "前")
  heart(1290, 280, 1.0, patch: "前")

  // 面板字母
  p-text(u, 40, 34, [A], size: 22pt, anchor: "west")
  p-text(u, 550, 34, [B], size: 22pt, anchor: "west")
  p-text(u, 1060, 34, [C], size: 22pt, anchor: "west")

  // 连接箭头
  p-arrow(u, 486, 286, 536, 286, color: rgb("#111111"), lw: 2.4pt, head: 14)
  p-arrow(u, 1006, 286, 1056, 286, color: rgb("#111111"), lw: 2.4pt, head: 14)
})
