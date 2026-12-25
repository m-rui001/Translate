// ============================================================
// 图 14-9：BRDF 瓣（漫反射瓣与镜面反射瓣）与采样方向
// 灰半圆为漫反射瓣，蓝紫色花瓣为镜面反射瓣；绿色为入射光线，
// 蓝色为镜面反射光线，黑色小箭头为若干可能采样方向。
// 坐标沿用原图 849×378 像素。
// ============================================================
#set page(width: 849pt, height: 378pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(150, 190, 30)
#let blue = rgb(35, 100, 185)
#let lobe = rgb(150, 160, 225)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 378), fill: white, stroke: none)

  // 地面与斜线阴影
  draw.line(P(42, 292), P(700, 292), stroke: 3.5pt + black)
  for k in range(23) {
    let x = 60 + k * 28
    draw.line(P(x, 292), P(x + 16, 314), stroke: 1.5pt + rgb(120, 120, 120))
  }

  // 漫反射半圆
  let o = (425, 292)
  let arc = ()
  for i in range(41) {
    let t = calc.pi + calc.pi * i / 40
    arc += (P(o.at(0) + 205 * calc.cos(t), o.at(1) + 205 * calc.sin(t)),)
  }
  draw.line(..arc, stroke: 1.6pt + rgb(110, 110, 110))

  // 镜面反射瓣（沿 42° 方向的花瓣）
  let ang = 42 * calc.pi / 180
  let dirx = calc.cos(ang)
  let diry = calc.sin(ang)
  let perpx = -diry
  let perpy = dirx
  let petal = ()
  for i in range(25) {
    let t = i / 24
    let r = 170 * t
    let w = 34 * calc.sin(calc.pi * t)
    petal += (P(o.at(0) + dirx * r + perpx * w, o.at(1) - diry * r - perpy * w),)
  }
  for i in range(25) {
    let t = 1 - i / 24
    let r = 170 * t
    let w = 34 * calc.sin(calc.pi * t)
    petal += (P(o.at(0) + dirx * r - perpx * w, o.at(1) - diry * r + perpy * w),)
  }
  draw.line(..petal, close: true, fill: lobe.transparentize(25%), stroke: 1.4pt + blue)

  // 若干黑色采样方向箭头（从原点指向花瓣内）
  for a in (32, 38, 44, 50, 56) {
    let aa = a * calc.pi / 180
    let rr = 148
    draw.line(P(o.at(0), o.at(1)), P(o.at(0) + rr * calc.cos(aa), o.at(1) - rr * calc.sin(aa)), stroke: 1.4pt + black,
      mark: (end: "stealth", scale: 0.45, fill: black))
  }

  // 入射光线（绿）与镜面反射光线（蓝）
  draw.line(P(150, 82), P(o.at(0), o.at(1) - 4), stroke: 2.4pt + green, mark: (end: "stealth", scale: 0.8, fill: green))
  draw.content(P(150, 96), anchor: "west", text(size: 15pt, fill: rgb(120, 160, 20))[入射光线])
  draw.line(P(o.at(0), o.at(1) - 4), P(652, 78), stroke: 2.4pt + blue, mark: (end: "stealth", scale: 0.8, fill: blue))
  draw.content(P(650, 94), anchor: "center", text(size: 15pt, fill: blue)[反射光线])

  // 标签与箭头
  draw.content(P(380, 42), anchor: "center", text(size: 15pt)[漫反射瓣])
  draw.line(P(420, 56), P(425, 84), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.content(P(462, 162), anchor: "center", text(size: 15pt, fill: lobe.darken(30%))[镜面反射瓣])
  draw.line(P(480, 170), P(502, 190), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.5, fill: black))

  draw.line(P(14, 360), P(836, 360), stroke: 4pt + rgb(0, 71, 49))
})
