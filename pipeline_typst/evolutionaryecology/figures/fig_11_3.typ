// 图 11.3：行为与环境预测相关系数 r 关于 c 与 u 的三维曲面（红线框）
#set page(width: 7.64cm, height: 6.41cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 946
#let H = 793
#let u = 7.64 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let red = rgb("#ff0000")

// 曲面函数：z = r, 当 c <= u 时 r = 1; 当 c > u 时 r = (1-c)/(1-u)
// 原图曲面最低处绘制在 z≈0.1 高度(与坐标底面留出空隙), 故统一映射 z' = 0.1 + 0.9 z
#let z-raw(uu, cc) = {
  if cc <= uu { 1.0 } else { (1 - cc) / (1 - uu) }
}
#let zf(uu, cc) = 0.1 + 0.9 * z-raw(uu, cc)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.content(P(26, 22), anchor: "west", text(size: 9pt, fill: ink)[r])
  // 黑色坐标框：左后竖轴、前竖边、底部 u 轴与 c 轴
  let A = (77, 525)                 // (u=1, c=0, z=0) 左后角
  let F = (305.0, 752)               // (u=0, c=0, z=0) 前角
  let E = (928.0, 668)            // (u=0, c=1, z=0) 右角
  draw.line(P(..A), P(77.0, 105), stroke: 0.9pt + ink)
  draw.line(P(305.0, 332), P(..F), stroke: 0.9pt + ink)
  draw.line(P(..A), P(..F), stroke: 0.9pt + ink)
  draw.line(P(..F), P(..E), stroke: 0.9pt + ink)
  // 左轴 z 刻度与标签 (0 ~ 1 每 0.2 一档)
  for i in range(0, 6) {
    let z = i / 5
    let y = 105 + (1 - z) * 420
    draw.line(P(69, y), P(78, y), stroke: 0.8pt + ink)
    draw.content(P(58, y), anchor: "east", text(size: 8pt, fill: ink)[#(if z == 0 { "0" } else if z == 1 { "1" } else { str(calc.round(z, digits: 1)) })])
  }
  // u 轴刻度
  for i in range(0, 6) {
    let uu = i / 5
    let x = 77.0 + uu * 228.0
    let y = 525 + uu * 227.0
    draw.line(P(x, y), P(x + 6, y - 6), stroke: 0.8pt + ink)
    let uv = 1 - uu
    draw.content(P(x - 12, y + 16), anchor: "east", text(size: 8pt, fill: ink)[#(if uv == 0 { "0" } else if uv == 1 { "1" } else { str(calc.round(uv, digits: 1)) })])
  }
  // c 轴刻度
  for i in range(0, 6) {
    let cc = i / 5
    let x = 305.0 + cc * 623.0
    let y = 752 - cc * 84.0
    draw.line(P(x, y), P(x - 2, y + 9), stroke: 0.8pt + ink)
    if cc > 0 {
      draw.content(P(x + 12, y + 14), anchor: "north", text(size: 8pt, fill: ink)[#(if cc == 1 { "1" } else { str(calc.round(cc, digits: 1)) })])
    }
  }
  // 红色线框曲面：21×21 条网格线, 每条 100 个采样点
  let n = 100
  for k in range(0, 21) {
    let t = k / 20
    // 固定 c = t, 沿 u 变化
    let pts1 = ()
    let pts2 = ()
    for j in range(0, n + 1) {
      let s = j / n
      let z1 = zf(s, t)
      pts1.push(P(305 + -228 * s + 623 * t, 752 + -227 * s + -83 * t - 420 * z1))
      let z2 = zf(t, s)
      pts2.push(P(305 + -228 * t + 623 * s, 752 + -227 * t + -83 * s - 420 * z2))
    }
    draw.line(..pts1, stroke: 0.3pt + red)
    draw.line(..pts2, stroke: 0.3pt + red)
  }

})
