// fig4_8：疼痛程度半圆色带 + 五张表情脸（CeTZ 重绘）
// 原图 616×384 px；半圆圆心、半径、扇区角度、脸部圆心与文字位置均按原图像素量取。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 7.4805cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")
#let W = 616
#let H = 384
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 五种疼痛等级配色（蓝/绿/黄/粉/红橙）
#let cols = (rgb(108, 141, 181), rgb(126, 167, 144), rgb(226, 180, 48), rgb(238, 208, 199), rgb(230, 76, 42))

// 半圆扇区：圆心 (304,169)，半径 145；各扇区边界角（屏幕坐标，逆时针为正）
#let cx = 304
#let cy = 169
#let rad = 145
#let angs = (35, 73, 110, 145.5)

// 画扇形（以多边形逼近，步长 1° 保证弧线平滑）
#let wedge(a0, a1, fill) = {
  let pts = (P(cx, cy),)
  let n = int(calc.ceil(a1 - a0))
  for i in range(0, n + 1) {
    let d = a0 + (a1 - a0) * i / n
    pts.push(P(cx + rad * calc.cos(d * 1deg), cy - rad * calc.sin(d * 1deg)))
  }
  pts.push(P(cx, cy))
  draw.line(..pts, fill: fill, stroke: none, close: true)
}

// 表情脸：圆心 (fx, fy)、半径 rr、表情类型 kind
// 按圆心+角度画弧（CeTZ 的 arc 需要弧起点 position）
#let arc-c(center-x, center-y, r, a0, a1, stroke) = {
  let sx = center-x + r * calc.cos(a0 * 1deg)
  let sy = center-y - r * calc.sin(a0 * 1deg)
  draw.arc(P(sx, sy), start: a0 * 1deg, stop: a1 * 1deg, radius: r * u, stroke: stroke)
}
#let face(fx, fy, rr, col, kind) = {
  draw.circle(P(fx, fy), radius: rr * u, fill: col, stroke: none)
  // 眼睛：两个黑色圆点
  let eye-col = luma(10)
  draw.circle(P(fx - 16, fy - 7), radius: 5 * u, fill: eye-col, stroke: none)
  draw.circle(P(fx + 16, fy - 7), radius: 5 * u, fill: eye-col, stroke: none)
  // 嘴：按类型绘制
  if kind == "smile" {
    arc-c(fx, fy - 14, 32, 242, 298, 3.2pt + ink)
  } else if kind == "flat" {
    draw.line(P(fx - 21, fy + 15), P(fx + 21, fy + 15), stroke: 3.2pt + ink)
  } else if kind == "frown" {
    arc-c(fx, fy + 49, 33, 68, 112, 3.2pt + ink)
  } else if kind == "cry" {
    arc-c(fx, fy + 49, 33, 68, 112, 3.2pt + ink)
    // 两侧泪滴
    for dx in (-28, 26) {
      draw.circle(P(fx + dx, fy + 6), radius: 7 * u, fill: rgb(198, 222, 247), stroke: none)
      draw.circle(P(fx + dx + (if dx < 0 { -6 } else { 6 }), fy + 22), radius: 7.5 * u, fill: rgb(198, 222, 247), stroke: none)
    }
    draw.circle(P(fx + 25, fy + 26), radius: 8 * u, fill: rgb(198, 222, 247), stroke: none)
  }
}

#context canvas({
  // 白色满幅底板，固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 半圆五个扇区（从右向左：红橙、粉、黄、绿、蓝）
  // 实际边界：0,35,73,110,145.5,180
  let bs = (0, 35, 73, 110, 145.5, 180)
  for i in range(5) {
    wedge(bs.at(i), bs.at(i + 1), cols.at(4 - i))
  }
  // 扇区间白色分隔缝（对应原图色带之间的留白）
  for a in (35, 73, 110, 145.5) {
    draw.line(P(cx, cy), P(cx + rad * calc.cos(a * 1deg), cy - rad * calc.sin(a * 1deg)), stroke: 2.2pt + white)
  }

  // 顶部与两侧标签
  let labels = (
    (304, 12, "不适", "center"),
    (181, 39, "烦人", "center"),
    (430, 41, "强烈", "center"),
    (125, 123, "无痛", "center"),
    (503, 128, "难以忍受", "center"),
  )
  for (x, y, s, a) in labels { draw.content(P(x, y), anchor: a, text(size: 10.5pt, fill: ink, s)) }

  // 五张表情脸
  face(45, 290, 44, cols.at(0), "smile")
  face(172, 290, 44, cols.at(1), "smile")
  face(304, 289, 44, cols.at(2), "flat")
  face(438, 290, 44, cols.at(3), "frown")
  face(567, 291, 44, cols.at(4), "cry")

  // 底部等级文字
  let bots = (
    (51, 369, "无痛"),
    (173, 369, "轻度"),
    (301, 369, "中度"),
    (446, 369, "重度"),
    (577, 369, "极重度"),
  )
  for (x, y, s) in bots { draw.content(P(x, y), anchor: "center", text(size: 10.5pt, fill: ink, s)) }
})
