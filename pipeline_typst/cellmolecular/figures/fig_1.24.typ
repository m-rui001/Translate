// =====================================================================
// 图 1.24 —— 真核纤毛/鞭毛轴丝 9+2 微管排列（CeTZ 手工重绘）
// 原图：fig_1.24.jpeg（946×241 px），黑白示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 946
#let H = 241
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let g1 = rgb("#8A8A8A")
#let g2 = rgb("#C8C8C8")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(20, 26), text(size: 10.22pt, weight: "bold", fill: ink)[真核纤毛或鞭毛的轴丝], anchor: "west")
  // 左侧说明文字
  draw.content(P(48, 112), text(size: 7.81pt, fill: ink)[9 + 2排列], anchor: "west")
  draw.content(P(48, 146), text(size: 7.81pt, fill: ink)[微管的], anchor: "west")
  let cx = 452
  let cy = 122
  // 中心两条单微管
  draw.circle(P(cx - 12, cy + 7), radius: 8 * u, fill: white, stroke: stroke(paint: g1, thickness: 1.4pt))
  draw.circle(P(cx + 10, cy - 4), radius: 8 * u, fill: white, stroke: stroke(paint: g1, thickness: 1.4pt))
  // 中央致密环（灰色）
  draw.circle(P(cx, cy), radius: 34 * u, fill: none, stroke: stroke(paint: g1, thickness: 3pt))
  // 外周 9 组二联体微管（每个二联体由两个圆组成）+ 向右引出的平行线
  for i in range(9) {
    let a = 90deg - i * 40deg
    let rx = 58
    let ry = 52
    let x = cx + rx * calc.cos(a)
    let y = cy - ry * calc.sin(a)
    // 切向偏移形成二联体
    let tx = -calc.sin(a) * 9
    let ty = -calc.cos(a) * 9
    draw.circle(P(x - tx, y - ty), radius: 8 * u, fill: white, stroke: stroke(paint: g1, thickness: 1.3pt))
    draw.circle(P(x + tx, y + ty), radius: 8 * u, fill: white, stroke: stroke(paint: g1, thickness: 1.3pt))
    // 向右延伸的细线
    let x1 = 820 + calc.rem(i * 37, 80)
    let y1 = y + (i - 4) * 22
    draw.line(P(x + 14, y), P(x1, y1), stroke: stroke(paint: ink, thickness: 0.8pt))
  }
  // 中央两条微管向右的连线
  draw.line(P(cx + 20, cy - 4), P(900, cy - 48), stroke: stroke(paint: ink, thickness: 0.8pt))
  draw.line(P(cx + 12, cy + 12), P(880, cy + 18), stroke: stroke(paint: ink, thickness: 0.8pt))
})
