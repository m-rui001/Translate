// ============================================================
//  ch3_fig3_7 —— 图 3.7 25 例双心室梗死模型（5×5 网格）
//  原图尺寸 1612×888 px。每格一个半透明绿色双心室模型 + 棕色梗死
//  区，梗死部位/范围因病例而异。无文字标注。三维模型以矢量示意近似。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 1612
#let H = 888
#let u = 15.5cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let egg = rgb("#b8c8a8")
#let egg-d = rgb("#9eb08a")
#let cav = rgb("#e2e8d6")
#let inf = rgb("#7a5a4a")
#let inf-l = rgb("#9a7460")

#let rotell(cx, cy, rx, ry, rot, fill, n: 36) = {
  let a = rot * calc.pi / 180
  let pts = ()
  for i in range(n) {
    let t = 2 * calc.pi * i / n
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    pts.push(p-pt(cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a), u))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

// 单格心室模型：inf_u/inf_v 决定梗死斑块在心室壁上的位置（-1..1）
#let model(cx, cy, s, iu: 0.0, iv: 0.0, sz: 1.0, rot: 0.0) = {
  let aa = rot * calc.pi / 180
  // 右心室前壳
  rotell(cx + 22 * s, cy - 2 * s, 40 * s, 52 * s, 16, egg-d)
  // 左心室
  rotell(cx - 8 * s, cy, 52 * s, 62 * s, -10, egg)
  // 心腔
  rotell(cx - 6 * s, cy - 4 * s, 30 * s, 42 * s, -8, cav)
  // 顶部血管（随模型轻微旋转）
  let vx = cx + (-20 * s) * calc.cos(aa) - (-54 * s) * calc.sin(aa)
  let vy = cy + (-20 * s) * calc.sin(aa) + (-54 * s) * calc.cos(aa)
  p-line(u, ((vx, vy), (vx - 4, vy - 20), (vx + 16, vy - 22), (vx + 18, vy - 4)), color: egg-d, thickness: 4.2pt * s)
  // 梗死斑块（位于心室壁而非心腔中央，随病例改变方位与大小）
  let ang = (iu * 1.6 + iv * 0.8) * calc.pi
  let px = cx - 10 * s + 40 * s * calc.cos(ang)
  let py = cy - 8 * s + 44 * s * calc.sin(ang)
  rotell(px, py, (16 + 8 * sz) * s, (13 + 7 * sz) * s, 20 * iu, inf)
  rotell(px + 3 * s, py - 2 * s, (7 + 3 * sz) * s, (6 + 2 * sz) * s, 20 * iu, inf-l)
  // 第二处小斑片（部分病例）
  if sz > 1.0 {
    let px2 = cx - 10 * s - 38 * s * calc.cos(ang)
    let py2 = cy - 8 * s - 36 * s * calc.sin(ang)
    rotell(px2, py2, 11 * s, 9 * s, -10, inf)
  }
}

// 25 例的梗死位置参数（按原图各行/列的斑块大致方位）
#let params = (
  (0.2, 0.5, 1.0), (-0.3, 0.4, 1.1), (0.4, 0.1, 1.0), (0.1, 0.6, 1.2), (-0.4, 0.2, 0.9),
  (0.3, -0.2, 1.0), (0.0, 0.5, 1.0), (-0.2, 0.4, 1.1), (0.4, 0.3, 0.9), (0.0, 0.0, 1.0),
  (0.4, 0.4, 1.0), (-0.3, 0.2, 0.9), (0.2, 0.5, 1.1), (0.1, 0.2, 1.0), (-0.1, 0.6, 1.0),
  (0.2, 0.0, 0.9), (0.4, 0.5, 1.0), (-0.3, 0.4, 1.0), (0.1, 0.4, 1.1), (0.2, 0.6, 0.9),
  (0.0, 0.3, 1.0), (0.3, 0.2, 0.9), (-0.2, 0.5, 1.0), (0.3, 0.4, 1.1), (0.0, 0.2, 1.0),
)

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  for row in range(5) {
    for col in range(5) {
      let k = row * 5 + col
      let cx = 161 + col * 322
      let cy = 92 + row * 178
      let p = params.at(k)
      let sc = 0.86 + 0.22 * calc.rem(k * 7, 5) / 4
      let rt = -8 + calc.rem(k * 13, 17) - 8
      model(cx, cy, sc, iu: p.at(0), iv: p.at(1), sz: p.at(2), rot: rt)
    }
  }
})
