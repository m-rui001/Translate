// 图 8.6  24 h 与 70 h 时冠状切片上 PVS 浓度 c_p、ECS 浓度 c_e 及其差 c_e − c_p
// 颜色线性混合工具
#let mixc(a, b, t) = {
  let ca = a.components()
  let cb = b.components()
  rgb(ca.at(0) * (1 - t) + cb.at(0) * t, ca.at(1) * (1 - t) + cb.at(1) * t, ca.at(2) * (1 - t) + cb.at(2) * t, ca.at(3) * (1 - t) + cb.at(3) * t)
}
#set page(width: 12cm, height: 8.70cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PXW = 751
#let PXH = 544
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 冠状脑切片轮廓（右半侧，再镜像），以中心 (cx, cy) 为原点、半径 r 缩放
#let half = (
  (0.00, -0.92), (0.10, -0.98), (0.20, -0.90), (0.30, -0.97), (0.42, -0.90),
  (0.50, -0.94), (0.60, -0.84), (0.70, -0.86), (0.78, -0.74), (0.86, -0.72),
  (0.90, -0.58), (0.98, -0.50), (0.96, -0.36), (1.04, -0.24), (0.96, -0.10),
  (1.02, 0.04), (0.92, 0.16), (0.98, 0.30), (0.86, 0.40), (0.88, 0.55),
  (0.74, 0.62), (0.72, 0.76), (0.58, 0.76), (0.50, 0.86), (0.36, 0.80),
  (0.26, 0.88), (0.14, 0.80), (0.00, 0.86),
)
#let outline-pts(cx, cy, r, mirror: false) = {
  let pts = half.map(((x, y)) => P(cx + (if mirror { -x } else { x }) * r, cy + y * r))
  if mirror { pts = pts.rev() }
  pts
}

#let coronal(cx, cy, r, mode: "c", scale: 1.0, dark: 1) = {
  // 底层：皮层外轮廓
  let base = if mode == "c" { rgb(41, 120, 40).darken(dark * 8%) } else { rgb(130, 138, 196) }
  let light = if mode == "c" { (rgb(236, 235, 176), rgb(246, 236, 186), rgb(200, 214, 130)).at(if dark > 0.5 { 2 } else { 0 }) } else { rgb(196, 170, 158) }
  let mid = if mode == "c" { rgb(109, 173, 70) } else { rgb(86, 96, 165) }
  // 半球外轮廓填充
  draw.line(..outline-pts(cx, cy, r, mirror: false), ..outline-pts(cx, cy, r, mirror: true), close: true, fill: base, stroke: (paint: rgb(30, 70, 35).transparentize(40%), thickness: 0.4pt))
  // 内部白质/灰质分层
  draw.line(..outline-pts(cx, cy, r * 0.86, mirror: false), ..outline-pts(cx, cy, r * 0.86, mirror: true), close: true, fill: mid, stroke: none)
  draw.line(..outline-pts(cx, cy, r * 0.66, mirror: false), ..outline-pts(cx, cy, r * 0.66, mirror: true), close: true, fill: light, stroke: none)
  // 中央区域高亮（白质中心较浅）
  draw.circle(P(cx, cy - 0.04 * r), radius: r * 0.42 * u, fill: if mode == "c" { rgb(244, 238, 196) } else { rgb(210, 178, 156) }, stroke: none)
  draw.circle(P(cx - 0.26 * r, cy - 0.10 * r), radius: r * 0.20 * u, fill: if mode == "c" { rgb(250, 246, 208) } else { rgb(218, 188, 168) }, stroke: none)
  draw.circle(P(cx + 0.26 * r, cy - 0.10 * r), radius: r * 0.20 * u, fill: if mode == "c" { rgb(250, 246, 208) } else { rgb(218, 188, 168) }, stroke: none)
  // 脑沟暗斑（沿边缘）
  let sulci = ((0.78, -0.60), (0.90, -0.26), (0.86, 0.14), (0.80, 0.48), (0.58, 0.72), (0.30, 0.80), (0.62, -0.24), (0.30, -0.48))
  for (x, y) in sulci {
    let sgn = 1
    draw.circle(P(cx + sgn * x * r, cy + y * r), radius: r * 0.085 * u, fill: if mode == "c" { rgb(35, 95, 35) } else { rgb(70, 80, 150) }, stroke: none)
    draw.circle(P(cx - sgn * x * r, cy + y * r), radius: r * 0.085 * u, fill: if mode == "c" { rgb(35, 95, 35) } else { rgb(70, 80, 150) }, stroke: none)
  }
  // 纵裂
  draw.line(P(cx, cy - 0.88 * r), P(cx, cy + 0.20 * r), stroke: (paint: if mode == "c" { rgb(250, 246, 208) } else { rgb(160, 140, 150) }, thickness: 0.7pt))
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 列标题
  content(P(200, 20), text(size: fs(30))[$c_p$])
  content(P(365, 20), text(size: fs(30))[$c_e$])
  content(P(535, 20), text(size: fs(30))[$c_e - c_p$])

  // 三行：24h t_pb=0、24h t_pb>0、70h t_pb>0
  let rows = ((160, "24h", 1.0, 0), (320, "24h", 0.92, 1), (455, "70h", 1.0, 1))
  for (ri, (cy, tlab, sc, diff)) in rows.enumerate() {
    let rd = if ri == 2 { 0.8 } else { 1.0 }
    coronal(200, cy, 76 * rd, mode: "c", dark: if ri == 2 { 1.5 } else { if ri == 0 { 0.0 } else { 0.2 } })
    coronal(365, cy, 76 * rd, mode: "c", dark: if ri == 2 { 1.6 } else { 0.1 })
    // 差图：蓝白红发散色
    coronal(535, cy, 76 * rd, mode: "diff", dark: 0)
    // 背景局部蓝/红斑叠加
    for (k, item) in ((0.0, -0.45, rgb(140, 150, 205)), (0.15, 0.45, rgb(210, 120, 110)),
                              (-0.2, 0.38, rgb(225, 205, 190)), (0.35, 0.10, rgb(150, 160, 210))).enumerate() {
      let (dx, dy, cc) = item
      if diff == 0 { draw.circle(P(535 + dx * 70 * rd, cy + dy * 76 * rd), radius: 12 * rd * u, fill: cc.transparentize(35%), stroke: none) }
    }
    content(P(55, cy), text(size: fs(30))[#tlab])
    // 右侧条件标签
    if diff == 0 {
      content(P(655, cy), anchor: "west", text(size: fs(27))[$t_("pb") = 0$])
    } else {
      content(P(655, cy), anchor: "west", text(size: fs(27))[$t_("pb") > 0$])
    }
  }

  // 左色标 0.0–0.7（黄→绿→深灰）
  for i in range(70) {
    let t = i / 69
    let c = if t < 0.35 { mixc(rgb(255, 246, 180), rgb(120, 180, 70), t / 0.35)
            } else if t < 0.7 { mixc(rgb(120, 180, 70), rgb(40, 110, 40), (t - 0.35) / 0.35)
            } else { mixc(rgb(40, 110, 40), rgb(45, 45, 45), (t - 0.7) / 0.3) }
    rect(P(130 + t * 290, 500), P(130 + t * 290 + 4.5, 514), fill: c, stroke: none)
  }
  for k in range(8) {
    let x = 130 + k * 290 / 7
    line(P(x, 514), P(x, 519), stroke: (paint: black, thickness: 0.6pt))
    content(P(x, 532), text(size: fs(24))[#(k / 10)])
  }
  // 右色标 -0.2–0.2（蓝→白→红）
  for i in range(70) {
    let t = i / 69
    let c = if t < 0.5 { mixc(rgb(50, 70, 165), rgb(245, 245, 245), t / 0.5)
            } else { mixc(rgb(245, 245, 245), rgb(210, 70, 45), (t - 0.5) / 0.5) }
    rect(P(470 + t * 170, 500), P(470 + t * 170 + 2.6, 514), fill: c, stroke: none)
  }
  for (x, lab) in ((470, "-0.2"), (555, "0"), (640, "0.2")) {
    line(P(x, 514), P(x, 519), stroke: (paint: black, thickness: 0.6pt))
    content(P(x, 532), text(size: fs(24))[#lab])
  }
})
