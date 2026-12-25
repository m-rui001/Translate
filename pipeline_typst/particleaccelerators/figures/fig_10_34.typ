// 图 10.35  径向/轴向调谐 ν_R、ν_Z 与压实惩罚值（右轴对数）随相对动量的变化（左、右两种间隙方案）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.06cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt)
#let W = 1358
#let H = 458
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let purp = rgb("#5b2d8e")
#let green = rgb("#2e9e5a")
#let orange = rgb("#e09a20")
#let blue = rgb("#4a8fd8")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 单个面板绘制：x 0.22..1.03；左轴 1.4..3.0；右轴对数 1e-10..1e-3
  let panel(px0, px1, py0, py1, right: false) = {
    let X(v) = px0 + (v - 0.22) / 0.82 * (px1 - px0)
    let Y1(v) = py1 - (v - 1.4) / 1.7 * (py1 - py0)
    let Y2(lg) = py1 - (lg + 10) / 7 * (py1 - py0)
    draw.rect(P(px0, py0), P(px1, py1), stroke: (paint: black, thickness: 0.9pt), fill: none)
    // 左 y 轴刻度 1.4..3.0 步 0.2
    for k in range(0, 9) {
      let v = 1.4 + k * 0.2
      draw.line(P(px0, Y1(v)), P(px0 + 8, Y1(v)), stroke: 0.7pt)
      draw.line(P(px1, Y1(v)), P(px1 - 8, Y1(v)), stroke: 0.7pt)
      draw.content(P(px0 - 8, Y1(v)), anchor: "east", text(8pt)[#(str(calc.round(v, digits: 1)))])
    }
    // x 轴 0.3..1.0
    for k in range(3, 11) {
      let v = k / 10
      draw.line(P(X(v), py1), P(X(v), py1 - 8), stroke: 0.7pt)
      draw.line(P(X(v), py0), P(X(v), py0 + 8), stroke: 0.7pt)
      draw.content(P(X(v), py1 + 16), anchor: "north", text(8pt)[#(if k == 10 { "1" } else { str(v) })])
    }
    draw.content(P((px0 + px1) / 2, py1 + 38), anchor: "north", text(8.5pt)[相对动量 p/p\_参考])
    draw.content(P(px0 - 56, (py0 + py1) / 2), anchor: "center", text(8.5pt, rotate(-90deg)[ν_R, ν_Z]))
    // 右对数轴
    let logs = ((0.001, "0.001"), (0.0001, "0.0001"), (1e-5, "1x10⁻⁵"), (1e-6, "1x10⁻⁶"), (1e-7, "1x10⁻⁷"), (1e-8, "1x10⁻⁸"), (1e-9, "1x10⁻⁹"), (1e-10, "1x10⁻¹⁰"))
    for (lg, lab) in logs {
      let y = py1 - (calc.log(lg, base: 10) + 10) / 7 * (py1 - py0)
      draw.line(P(px1, y), P(px1 + 8, y), stroke: 0.7pt)
      draw.content(P(px1 + 12, y), anchor: "west", text(7.5pt)[#lab])
    }
    draw.content(P(px1 + 84, (py0 + py1) / 2), anchor: "center", text(8.5pt, rotate(90deg)[罚值]))
  }
  // 红/黑数据
  let draw-panel(px0, px1, py0, py1, vr: (x) => 2.72, vz: (x) => 1.55, pen: ("a"), pref: 2.44) = {
    panel(px0, px1, py0, py1)
    let X = v => px0 + (v - 0.22) / 0.82 * (px1 - px0)
    let Y1 = v => py1 - (v - 1.4) / 1.7 * (py1 - py0)
    let Y2 = lg => py1 - (lg + 10) / 7 * (py1 - py0)
    // 参考线 sqrt(1+k)
    draw.line(P(X(0.25), Y1(pref)), P(X(1.0), Y1(pref)), stroke: (paint: blue, thickness: 1.4pt))
    // νR、νZ 随动量点
    for k in range(0, 19) {
      let x = 0.27 + k * 0.04
      let yr = if px0 < 300 { 2.73 + 0.002 * calc.sin(k * 0.7) } else { 2.74 - 0.015 * (x - 0.27) + 0.002 * calc.sin(k * 0.7) }
      let yz = if px0 < 300 { 1.55 + 0.09 * (x - 0.27) / 0.75 + 0.004 * calc.sin(k * 0.9) } else { 1.66 + 0.004 * calc.sin(k * 0.9) }
      draw.circle(P(X(x), Y1(yr)), radius: 3.0 * u, fill: purp, stroke: none)
      draw.circle(P(X(x), Y1(yz)), radius: 3.0 * u, fill: green, stroke: none)
    }
    // 惩罚方块（右轴）
    for k in range(0, 19) {
      let x = 0.27 + k * 0.04
      let lg = if px0 < 300 {
        -5.9 + 0.55 * calc.sin(k * 0.8) + 0.5 * calc.cos(k * 1.9)
      } else {
        -6.3 + 0.7 * calc.sin(k * 0.7) - (if k == 3 { 1.5 } else { 0.0 }) - (if k == 13 { 1.1 } else { 0.0 })
      }
      let y = Y2(lg)
      draw.rect(P(X(x) - 5, y - 5), P(X(x) + 5, y + 5), fill: white, stroke: (paint: orange, thickness: 1.4pt))
    }
    // 图例（顶部两行，面板内部）
    let lx = px0 + 28
    draw.circle(P(lx + 128, py0 + 20), radius: 2.5 * u, fill: purp, stroke: none)
    draw.content(P(lx + 138, py0 + 20), anchor: "west", text(7pt)[ν_R])
    draw.circle(P(lx + 128, py0 + 40), radius: 2.5 * u, fill: green, stroke: none)
    draw.content(P(lx + 138, py0 + 40), anchor: "west", text(7pt)[ν_Z])
    draw.line(P(lx + 245, py0 + 20), P(lx + 298, py0 + 20), stroke: (paint: blue, thickness: 1.4pt))
    draw.content(P(lx + 306, py0 + 20), anchor: "west", text(7pt)[sqrt(1+k)])
    draw.rect(P(lx + 261, py0 + 34), P(lx + 271, py0 + 44), fill: white, stroke: (paint: orange, thickness: 1.3pt))
    draw.content(P(lx + 280, py0 + 39), anchor: "west", text(6.5pt)[grep'ed 来自 zgoubi.res])
  }
  draw-panel(80, 540, 36, 386)
  draw-panel(786, 1250, 36, 386, pref: 2.46)
})
