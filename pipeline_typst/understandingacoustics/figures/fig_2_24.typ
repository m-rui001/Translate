// =====================================================================
// 图 2.24 —— 动圈式地震检波器（Geophone）结构三视图（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_24.png（952×348 px）
//
// 左：检波器三维渲染（上下法兰 + 中间线圈绕组 + 磁路）；中：剖面结构图，
// 标注 Leaf Spring（片簧）、Geophone Housing（外壳）、Cylinder（缸筒）、
// Coil（线圈）、Magnet（磁钢）；右：三只检波器实物照片（灰阶示意近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 952
#let H = 348
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.1pt)
#let thin = stroke(paint: ink, thickness: 0.8pt)

// 灰度渐变矩形
#let grad-rect(x0, y0, x1, y1, c0, c1, dir: "h", n: 20) = {
  let r0 = c0.components().at(0); let g0 = c0.components().at(1); let b0 = c0.components().at(2)
  let r1 = c1.components().at(0); let g1 = c1.components().at(1); let b1 = c1.components().at(2)
  for i in range(n) {
    let t = i / (n - 1)
    let c = rgb(r0 + (r1 - r0) * t, g0 + (g1 - g0) * t, b0 + (b1 - b0) * t)
    if dir == "h" {
      let xa = x0 + (x1 - x0) * i / n
      let xb = x0 + (x1 - x0) * (i + 1) / n + 0.6
      draw.rect(P(xa, y0), P(xb, y1), fill: c, stroke: none)
    } else {
      let ya = y0 + (y1 - y0) * i / n
      let yb = y0 + (y1 - y0) * (i + 1) / n + 0.6
      draw.rect(P(x0, ya), P(x1, yb), fill: c, stroke: none)
    }
  }
}

// 引线（带小圆点的技术标注线）
#let leader(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: thin)

// 椭圆（用参数折线绘制，CeTZ 0.5.3 无 draw.ellipse）
#let ell(cx, cy, rx, ry, fill: none, stroke: st) = {
  let pts = ()
  for i in range(0, 72) {
    let a = 2 * calc.pi * i / 72
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：三维渲染示意 =================
  // 上法兰（椭圆）
  ell(82, 102, 76, 20, fill: rgb("#9a9a9a"), stroke: stroke(paint: rgb("#333333"), thickness: 1pt))
  ell(82, 102, 60, 14, fill: rgb("#b8b8b8"), stroke: stroke(paint: rgb("#555555"), thickness: 0.8pt))
  // 上段深色圆柱体
  grad-rect(8, 102, 156, 148, rgb("#2a2a2a"), rgb("#5c5c5c"))
  // 中部线圈绕组（浅灰带 + 细横纹）
  grad-rect(6, 148, 158, 220, rgb("#b0b0b0"), rgb("#e2e2e2"))
  for i in range(11) {
    let yy = 151 + i * 6.5
    draw.line(P(8, yy), P(156, yy), stroke: stroke(paint: rgb("#7c7c7c"), thickness: 0.6pt))
  }
  // 绕组上、下深色环
  draw.rect(P(8, 140), P(156, 150), fill: rgb("#3d3d3d"), stroke: none)
  draw.rect(P(8, 218), P(156, 232), fill: rgb("#3d3d3d"), stroke: none)
  // 下段深色圆柱体与下法兰
  grad-rect(12, 232, 152, 286, rgb("#3a3a3a"), rgb("#6a6a6a"))
  ell(82, 288, 78, 21, fill: rgb("#a4a4a4"), stroke: stroke(paint: rgb("#333333"), thickness: 1pt))
  ell(82, 288, 62, 15, fill: rgb("#8a8a8a"), stroke: stroke(paint: rgb("#555555"), thickness: 0.8pt))
  // 圆柱两侧竖直边线
  draw.line(P(8, 102), P(8, 150), stroke: stroke(paint: rgb("#222222"), thickness: 1pt))
  draw.line(P(156, 102), P(156, 150), stroke: stroke(paint: rgb("#222222"), thickness: 1pt))
  draw.line(P(6, 150), P(6, 220), stroke: stroke(paint: rgb("#666666"), thickness: 0.8pt))
  draw.line(P(158, 150), P(158, 220), stroke: stroke(paint: rgb("#666666"), thickness: 0.8pt))

  // ================= 中：剖面结构图 =================
  // 外壳矩形
  draw.rect(P(245, 88), P(432, 300), stroke: st, fill: white)
  // 内部阶梯形腔体轮廓
  let inner = ((260, 105), (285, 105), (285, 122), (310, 122), (310, 110), (372, 110), (372, 122), (397, 122), (397, 105), (418, 105), (418, 283), (397, 283), (397, 266), (372, 266), (372, 278), (310, 278), (310, 266), (285, 266), (285, 283), (260, 283))
  draw.line(..inner.map(p => P(p.at(0), p.at(1))), close: true, stroke: thin)
  // 四角深色块（片簧/磁极固定块）
  for (x0, y0, x1, y1) in ((283, 106, 300, 130), (378, 106, 396, 130), (283, 258, 300, 282), (378, 258, 396, 282)) {
    draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#4a4a4a"), stroke: thin)
  }
  // 中央磁钢（浅灰阶梯块）
  let mag = ((310, 128), (374, 128), (374, 148), (404, 148), (404, 240), (374, 240), (374, 260), (310, 260), (310, 240), (280, 240), (280, 148), (310, 148))
  draw.line(..mag.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c9c9c9"), stroke: thin)
  // 左右线圈（细长白条）
  draw.rect(P(247, 132), P(256, 248), fill: rgb("#d8d8d8"), stroke: thin)
  draw.rect(P(424, 132), P(433, 248), fill: rgb("#d8d8d8"), stroke: thin)
  // 片簧（顶部/底部小矩形）
  draw.rect(P(302, 92), P(318, 104), fill: rgb("#4a4a4a"), stroke: thin)
  draw.rect(P(358, 92), P(374, 104), fill: rgb("#4a4a4a"), stroke: thin)
  draw.rect(P(302, 286), P(318, 298), fill: rgb("#4a4a4a"), stroke: thin)
  draw.rect(P(358, 286), P(374, 298), fill: rgb("#4a4a4a"), stroke: thin)

  // 标注文字与引线
  draw.content(P(272, 20), text(size: 7.5pt, fill: ink, font: ("Arial",))[簧片], anchor: "center")
  draw.content(P(272, 38), text(size: 7.5pt, fill: ink, font: ("Arial",))[弹簧], anchor: "center")
  leader(((272, 48), (272, 70), (310, 86)))
  draw.content(P(345, 8), text(size: 7.5pt, fill: ink, font: ("Arial",))[检波器], anchor: "center")
  draw.content(P(345, 28), text(size: 7.5pt, fill: ink, font: ("Arial",))[外壳], anchor: "center")
  leader(((345, 38), (345, 66), (290, 86)))
  draw.content(P(413, 60), text(size: 7.5pt, fill: ink, font: ("Arial",))[圆柱], anchor: "center")
  leader(((413, 70), (413, 84), (400, 94)))
  draw.content(P(235, 148), text(size: 7.5pt, fill: ink, font: ("Arial",))[线圈], anchor: "center")
  leader(((250, 152), (258, 160), (250, 170)))
  draw.content(P(204, 188), text(size: 7.5pt, fill: ink, font: ("Arial",))[磁铁], anchor: "center")
  leader(((228, 194), (260, 205), (282, 210)))

  // ================= 右：三只检波器照片（灰阶近似） =================
  // 粗糙台面背景
  grad-rect(480, 0, 952, 348, rgb("#4a4a4a"), rgb("#9a9a9a"), dir: "v", n: 26)
  // 随机噪点纹理（模拟金属碎屑台面）
  for i in range(150) {
    let gx = 482 + calc.rem(i * 137, 470)
    let gy = calc.rem(i * 89, 346) + 1
    let g = 90 + calc.rem(i * 53, 90)
    draw.circle(P(gx, gy), radius: 2.2 * u, fill: rgb(g, g, g), stroke: none)
  }
  // 三只检波器（白灰色锥形，尖端朝下）
  let cones = ((592, 240, 118, 70), (712, 265, 108, 40), (838, 240, 125, 65))
  for (cx, cy, len, top) in cones {
    // 顶部安装帽（白色）
    draw.rect(P(cx - 42, cy - len - 30), P(cx + 10, cy - len - 8), radius: 6 * u, fill: rgb("#ededed"), stroke: stroke(paint: rgb("#2a2a2a"), thickness: 1pt))
    // 锥体（多边形）
    let body = ((cx - 48, cy - len), (cx + 30, cy - len), (cx + 16, cy - 0), (cx - 10, cy - 0))
    draw.line(..body.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#dcdcdc"), stroke: stroke(paint: rgb("#333333"), thickness: 1pt))
    // 侧面阴影
    draw.line(P(cx + 10, cy - len), P(cx + 4, cy - 0), P(cx - 10, cy - 0), P(cx - 48, cy - len), close: true, fill: rgb("#a8a8a8"), stroke: none)
    // 细长尖端（黑色）
    draw.line(P(cx - 4, cy + 12), P(cx + 2, cy + 46), P(cx + 6, cy + 12), close: true, fill: rgb("#1f1f1f"), stroke: none)
  }
  // 电缆线（黑色弧线）
  draw.line(P(482, 60), P(530, 80), P(560, 130), P(566, 200), stroke: stroke(paint: rgb("#222222"), thickness: 1.6pt))
  draw.line(P(630, 95), P(680, 70), P(720, 100), stroke: stroke(paint: rgb("#222222"), thickness: 1.6pt))
  draw.line(P(700, 10), P(760, 40), P(800, 110), stroke: stroke(paint: rgb("#222222"), thickness: 1.6pt))
  draw.line(P(900, 30), P(930, 110), P(920, 190), stroke: stroke(paint: rgb("#222222"), thickness: 1.6pt))
})
