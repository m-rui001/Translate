// 图 13.10 圆形截面波导的九个模态图样（m,n）及截止参数 α（黑=正、白=负）
#set page(width: 12.2cm, height: 13.93cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 842
#let H = 961
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let dark = luma(35)

// 贝塞尔函数 J_n(x)（幂级数）
#let jn(n, x) = {
  let sum = 0
  let term = calc.pow(x / 2, n)
  for k in range(0, 14) {
    sum += term / (if n > 0 { calc.factorial(n + k) * calc.factorial(k) } else { calc.factorial(k) * calc.factorial(k) })
    term = -term * (x / 2) * (x / 2)
  }
  sum
}

// 模态参数：导数零点 α(m,n) 与 J_n 的零点表（用于确定径向节圆）
#let alphas = (
  (3.8317, 1.8412, 3.0542),
  (7.0156, 5.3314, 6.7061),
  (10.1735, 8.5363, 9.9695),
)
#let zeros = (
  (2.4048, 5.5201, 8.6537),
  (3.8317, 7.0156, 10.1735),
  (5.1356, 8.4172, 11.6198),
)

// 圆盘中的扇形环带填充
#let wedgesector(cx, cy, ra, rb, a0, a1) = {
  let pts = ()
  let n = 16
  for j in range(n + 1) {
    let a = a0 + (a1 - a0) * j / n
    pts.push(P(cx + rb * calc.cos(a), cy - rb * calc.sin(a)))
  }
  for j in range(n + 1) {
    let a = a1 - (a1 - a0) * j / n
    pts.push(P(cx + ra * calc.cos(a), cy - ra * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: dark, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let R = 92
  for row in range(3) {
    for col in range(3) {
      let m = row
      let n = col
      let cx = 150 + col * 265
      let cy = 150 + row * 305
      let alpha = alphas.at(m).at(n)
      // 白色圆底与外框
      draw.circle(P(cx, cy), radius: R * u, fill: white, stroke: 1.2pt + ink)
      // 径向节圆半径
      let bounds = ()
      for z in zeros.at(n) {
        if z < alpha { bounds.push(z / alpha) }
      }
      bounds.push(1.0)
      let ra = 0
      for band in range(bounds.len()) {
        let rb = bounds.at(band)
        let sgn = if calc.rem(band, 2) == 0 { 1 } else { -1 }
        if n == 0 {
          if sgn > 0 {
            if ra == 0 {
              draw.circle(P(cx, cy), radius: rb * R * u, fill: dark, stroke: none)
            } else {
              // 环带：先画外圆填充，再画内圆白色
              draw.circle(P(cx, cy), radius: rb * R * u, fill: dark, stroke: none)
              draw.circle(P(cx, cy), radius: ra * R * u, fill: white, stroke: none)
            }
          } else {
            if ra > 0 { draw.circle(P(cx, cy), radius: ra * R * u, fill: dark, stroke: none) }
          }
        } else if n == 1 {
          // 半圆（cosθ > 0 在右侧）
          if sgn > 0 {
            wedgesector(cx, cy, ra * R, rb * R, -90deg, 90deg)
          } else {
            wedgesector(cx, cy, ra * R, rb * R, 90deg, 270deg)
          }
        } else {
          // 四分之一扇区（cos2θ > 0：-45..45 与 135..225）
          let secs = if sgn > 0 { ((-45, 45), (135, 225)) } else { ((45, 135), (225, 315)) }
          for (a0, a1) in secs {
            wedgesector(cx, cy, ra * R, rb * R, a0 * 1deg, a1 * 1deg)
          }
        }
        ra = rb
      }
      // 外圆重描
      draw.circle(P(cx, cy), radius: R * u, fill: none, stroke: 1.2pt + ink)
      // 模式编号与 α
      draw.content(P(cx, cy + R + 24), anchor: "center", text(size: 9pt)[$alpha = #alpha$])
      draw.content(P(cx, cy + R + 44), anchor: "center", text(size: 9pt)[$(#m, #n, 1)$])
    }
  }
})
