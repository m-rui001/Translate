// =====================================================================
// 图 contact_coordinates_3d —— 三维接触坐标与切平面方向
// 原图：figures/contact_coordinates_3d.jpg（1266×536）
// 左：两球接触区切平面网格与 n、t1、t2；
// 右：同一接触点的法向 n 与切向离散方向 d1..d8（2×2 网格）。
// 球体用多层同心灰阶近似原图的柔和立体明暗；切平面按原图四点透视绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1266
#let H = 536
#let k = kit(W, H, wcm: 13.5)
#let (P, circle, ln, arr, pl, txt) = (k.P, k.circle, k.ln, k.arr, k.pl, k.txt)

#set page(width: 13.5cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 12pt, lang: "zh", region: "cn")
#let red = rgb("#c0392b")
#let blue = rgb("#2e86c1")

#let sphere(cx, cy, r) = {
  // 由暗到亮向外上方叠加同心圆，用多级灰阶平滑模拟原图球面明暗
  let shades = (
    "#979797", "#a0a0a0", "#a9a9a9", "#b2b2b2", "#bbbbbb", "#c4c4c4",
    "#cccccc", "#d4d4d4", "#dbdbdb", "#e2e2e2", "#e9e9e9", "#efefef",
    "#f4f4f4", "#f9f9f9",
  )
  let n = shades.len() - 1
  for (i, sh) in shades.enumerate() {
    let t = i / n
    circle(cx - 0.42 * r * t, cy - 0.42 * r * t,
           r * (1.0 - 0.78 * t), fill: rgb(sh), stroke: none)
  }
}

// 原图接触区是 2×2 的透视网格；给定外框四角（左上、右上、右下、左下）
// 画出四条外边界与两条中分线。
#let contact-grid(tl, tr, br, bl) = {
  let mix(a, b, t) = (
    a.at(0) * (1 - t) + b.at(0) * t,
    a.at(1) * (1 - t) + b.at(1) * t,
  )
  let bil(u, v) = {
    let top = mix(tl, tr, u)
    let bot = mix(bl, br, u)
    mix(top, bot, v)
  }
  // 两条中分线（穿过接触原点）
  let a = bil(0.5, 0.0)
  let b = bil(0.5, 1.0)
  ln(a, b, stroke: st(blue, 1.25pt))
  let a = bil(0.0, 0.5)
  let b = bil(1.0, 0.5)
  ln(a, b, stroke: st(blue, 1.25pt))
  // 外边界
  pl(((tl.at(0), tl.at(1)), (tr.at(0), tr.at(1)), (br.at(0), br.at(1)), (bl.at(0), bl.at(1))),
     stroke: st(blue, 1.8pt), close: true)
  // 边界上的短刻度，提示切平面方向
  for t in (0.25, 0.75) {
    let p0 = bil(t, 0.0)
    let p1 = bil(t, 0.07)
    ln(p0, p1, stroke: st(blue, 1.0pt))
    let p0 = bil(t, 1.0)
    let p1 = bil(t, 0.93)
    ln(p0, p1, stroke: st(blue, 1.0pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左图：n、t1、t2 ----------------
  // 球体位置按原图实测：小球居中偏左上，大球在右下
  sphere(113.5, 116.5, 83.5)
  sphere(434.5, 352.0, 170.5)
  // 蓝色连线：由小球下缘连到切平面左上角
  ln((178, 168), (311, 218), stroke: st(blue, 1.7pt))
  // 切平面 2×2 透视网格（按原图四角）
  contact-grid((311, 218), (444, 248), (362, 345), (240, 312))

  let o = (340, 275)
  // 法向 n：沿接触面法向指向左上
  arr(o, (265, 221), col: red, t: 2.0pt, scale: 0.55)
  txt(270, 188, [$n$], size: 11pt, fill: red, style: "italic")
  // 切向 t1：指向右上
  arr(o, (383, 215), col: red, t: 2.0pt, scale: 0.55)
  txt(396, 197, [$t_1$], size: 10.5pt, fill: red, style: "italic")
  // 切向 t2：指向右下
  arr(o, (416, 279), col: red, t: 2.0pt, scale: 0.55)
  txt(432, 270, [$t_2$], size: 10.5pt, fill: red, style: "italic")

  // ---------------- 右图：n、d1..d8 ----------------
  sphere(745.5, 104.5, 83.5)
  sphere(1066.5, 340.0, 170.5)
  // 蓝色连线：由小球右下缘连到切平面左上角
  ln((808, 151), (900, 207), stroke: st(blue, 1.7pt))
  contact-grid((900, 207), (1077, 240), (995, 346), (902, 313))

  let o = (969, 277)
  // 8 个切向方向（与原图顺时针顺序一致：d1 向上，d8 指向左上）
  let tips = (
    (985, 215), (1023, 243), (1041, 283), (991, 317),
    (944, 321), (920, 300), (906, 270), (930, 239),
  )
  let lbl = (
    (975, 205), (1034, 231), (1053, 280), (1004, 329),
    (939, 335), (903, 313), (888, 272), (915, 244),
  )
  for i in range(8) {
    let tip = tips.at(i)
    arr(o, tip, col: red, t: 1.6pt, scale: 0.48)
    txt(lbl.at(i).at(0), lbl.at(i).at(1), [$d_#(i + 1)$], size: 8.8pt, fill: red, style: "italic")
  }
  // 法向 n 更长，指向左上方；标签避开 d8
  arr(o, (897, 212), col: red, t: 2.0pt, scale: 0.55)
  txt(874, 181, [$n$], size: 11pt, fill: red, style: "italic")
})
