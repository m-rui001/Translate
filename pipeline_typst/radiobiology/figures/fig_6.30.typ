// =====================================================================
// 图 6.30 —— 磁控管（Magnetron）结构原理示意
// 原图：fig_6.30.png（934×1031 px）
// 纯 CeTZ 手绘：(a) 俯视图与侧视图（N/S 磁极、阳极/阴极、B/E 场、
// 高频交流回路、电子云轨迹与红点）；(b) 三组双极电子束/微束与磁场线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 1031
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 小箭头
#let arr(x1, y1, x2, y2, color: rgb("#c92a2a"), thick: 2.6pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: thick))
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  draw.line(P(x2, y2), P(x2 - ux * 12 + nx * 6, y2 - uy * 12 + ny * 6), stroke: (paint: color, thickness: thick))
  draw.line(P(x2, y2), P(x2 - ux * 12 - nx * 6, y2 - uy * 12 - ny * 6), stroke: (paint: color, thickness: thick))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 俯视图 =================
  T(14, 30, [*a*], size: 13pt)
  T(370, 28, [俯视图], size: 13pt)
  T(770, 28, [侧视图], size: 13pt)
  // 圆形腔体（上下两半 + 中缝）
  let cx = 350
  let cy = 365
  draw.arc(P(cx - 296, cy), start: 0deg, stop: 180deg, radius: 296 * u, stroke: (paint: black, thickness: 3pt))
  draw.arc(P(cx + 296, cy), start: 180deg, stop: 360deg, radius: 296 * u, stroke: (paint: black, thickness: 3pt))
  // 中缝线
  draw.line(P(cx - 296, cy - 16), P(cx - 180, cy - 16), stroke: (paint: black, thickness: 3pt))
  draw.line(P(cx + 180, cy - 16), P(cx + 296, cy - 16), stroke: (paint: black, thickness: 3pt))
  draw.line(P(cx - 296, cy + 26), P(cx + 296, cy + 26), stroke: (paint: black, thickness: 3pt))
  // 左侧交流回路
  draw.line(P(cx - 296, cy - 16), P(90, cy - 16), P(90, cy - 96), stroke: (paint: black, thickness: 2.2pt))
  draw.line(P(cx - 296, cy + 26), P(90, cy + 26), P(90, cy + 96), stroke: (paint: black, thickness: 2.2pt))
  draw.circle(P(50, cy + 5), radius: 46 * u, fill: white, stroke: (paint: black, thickness: 2pt))
  // 正弦波符号
  let pts = ()
  for i in range(24) {
    let t = i / 23
    pts.push(P(22 + t * 56, cy + 5 - 16 * calc.sin(t * 360deg)))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 2.4pt))
  draw.line(P(50, cy - 41), P(50, cy - 96), stroke: (paint: black, thickness: 2pt))
  draw.line(P(50, cy + 51), P(50, cy + 96), stroke: (paint: black, thickness: 2pt))
  draw.line(P(90, cy - 96), P(50, cy - 96), stroke: (paint: black, thickness: 2pt))
  draw.line(P(90, cy + 96), P(50, cy + 96), stroke: (paint: black, thickness: 2pt))
  // 红点（电子）
  draw.circle(P(cx + 8, cy - 8), radius: 9 * u, fill: rgb("#e02a2a"), stroke: none)
  // 绿色点线同心圆（电子轨迹）
  for k in range(6) {
    let rr = 62 + k * 36
    for j in range(28) {
      let a = (j * 12.8 + k * 4) * 1deg
      let x1 = cx + rr * calc.cos(a)
      let y1 = cy + rr * calc.sin(a)
      let x2 = cx + rr * calc.cos(a + 8deg)
      let y2 = cy + rr * calc.sin(a + 8deg)
      draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#5a9a3a"), thickness: 2.4pt))
    }
  }
  // 绿色竖直电场箭头（缝内）
  for k in range(7) {
    let xx = cx - 190 + k * 18
    if xx < cx + 30 { arr(xx, cy + 20, xx, cy - 12, color: rgb("#6a9a4a"), thick: 2pt) }
  }
  for k in range(7) {
    let xx = cx + 60 + k * 18
    arr(xx, cy - 12, xx, cy + 20, color: rgb("#4a8a3a"), thick: 2pt)
  }
  // 底部引出天线（绿色点线）
  for j in range(20) {
    draw.line(P(cx + 186, cy + 30 + j * 14), P(cx + 186, cy + 30 + j * 14 + 7), stroke: (paint: rgb("#6a9a4a"), thickness: 2.4pt))
  }
  draw.rect(P(cx + 160, 710), P(cx + 212, 728), fill: rgb("#3a2a2a"), stroke: none)
  // 右侧白框、灰线
  draw.rect(P(cx + 164, cy + 2), P(cx + 208, cy + 122), fill: white, stroke: (paint: rgb("#555555"), thickness: 2pt))
  draw.line(P(cx + 208, cy + 122), P(cx + 208, 700), stroke: (paint: rgb("#555555"), thickness: 2pt))
  // 右侧绿色点线
  for j in range(8) {
    draw.line(P(cx + 186, cy + 140 + j * 18), P(cx + 186, cy + 140 + j * 18 + 8), stroke: (paint: rgb("#6a9a4a"), thickness: 2.4pt))
  }

  // ================= (a) 侧视图 =================
  let sx1 = 716
  let sx2 = 850
  let sy0 = 46
  let sy1 = 670
  // N 极（红）与 S 极（绿）
  draw.rect(P(sx1, sy0), P(sx1 + 62, sy1), fill: rgb("#e05a5a"), stroke: rgb("#8a2a2a"))
  draw.rect(P(sx2 - 62, sy0), P(sx2, sy1), fill: rgb("#5aa85a"), stroke: rgb("#2a6a2a"))
  T(sx1 + 28, (sy0 + sy1) / 2, [*N*], size: 22pt)
  T(sx2 - 28, (sy0 + sy1) / 2, [*S*], size: 22pt)
  // 中央真空管/阳极（灰白长条）
  draw.rect(P(sx1 + 62, sy0 + 16), P(sx2 - 62, sy1 - 16), fill: rgb("#f6f6f6"), stroke: (paint: rgb("#555555"), thickness: 2pt))
  draw.rect(P(sx1 + 72, sy0 + 30), P(sx2 - 72, sy1 - 30), fill: white, stroke: (paint: rgb("#9a9a9a"), thickness: 1.6pt))
  for k in range(7) {
    let yy = sy0 + 50 + k * 84
    draw.line(P(sx1 + 72, yy), P(sx2 - 72, yy), stroke: (paint: rgb("#8a8a8a"), thickness: 1.6pt))
  }
  // 红色 B 场箭头（N→S）
  for k in range(13) {
    let yy = sy0 + 40 + k * 48
    arr(sx1 + 62, yy, sx2 - 62, yy, color: rgb("#c92a2a"), thick: 2.4pt)
  }
  // 绿色 E 场小箭头（缝中，向下）
  for k in range(4) {
    let xx = sx1 + 82 + k * 14
    arr(xx, (sy0 + sy1) / 2 - 18, xx, (sy0 + sy1) / 2 + 14, color: rgb("#4a9a4a"), thick: 2pt)
  }
  // 底部右侧绿色引出线
  draw.line(P(sx2 - 62, sy0 + 2), P(sx2 - 54, sy0 + 2), stroke: (paint: rgb("#5a9a3a"), thickness: 2pt))

  // ================= (b) 下：三组电子束 =================
  T(14, 760, [*b*], size: 13pt)
  let bx1 = 86
  let bx2 = 880
  // N（上粉红）与 S（下绿）
  draw.rect(P(bx1, 768), P(bx2, 888), fill: rgb("#e09a9a"), stroke: rgb("#9a4a4a"))
  draw.rect(P(bx1, 978), P(bx2, 1048), fill: rgb("#9ad09a"), stroke: rgb("#3a8a3a"))
  T((bx1 + bx2) / 2, 830, [*N*], size: 26pt)
  T((bx1 + bx2) / 2, 1016, [*S*], size: 26pt)
  // 三组电极与束流
  let groups = (150, 452, 760)
  for gx in groups {
    // 上部小粉红块
    draw.rect(P(gx, 888), P(gx + 172, 918), fill: rgb("#e09a9a"), stroke: rgb("#9a4a4a"))
    // 下部小绿块
    draw.rect(P(gx, 954), P(gx + 172, 988), fill: rgb("#7aa87a"), stroke: rgb("#3a6a3a"))
    // 三条黑色竖线 + 向下箭头
    for k in range(3) {
      let xx = gx + 46 + k * 40
      draw.line(P(xx, 918), P(xx, 948), stroke: (paint: black, thickness: 2.4pt))
      draw.line(P(xx, 948), P(xx - 7, 934), stroke: (paint: black, thickness: 2.4pt))
      draw.line(P(xx, 948), P(xx + 7, 934), stroke: (paint: black, thickness: 2.4pt))
    }
    // 蓝色电子（带旋转弧）
    for (dx, dy, r) in ((22, 900, 9), (24, 934, 9), (186, 900, 9), (188, 934, 9)) {
      draw.circle(P(gx + dx, dy), radius: r * u, fill: rgb("#3a6ab5"), stroke: none)
    }
  }
  // 蓝色虚线水平线
  for j in range(60) {
    draw.line(P(16 + j * 15, 930), P(16 + j * 15 + 8, 930), stroke: (paint: rgb("#4a4a9a"), thickness: 1.6pt))
  }
  // 圆筒形结构（灰线连接各组）
  for gx in (110, 412, 720) {
    draw.line(P(gx, 900), P(gx + 30, 900), stroke: (paint: rgb("#7a7a7a"), thickness: 2pt))
    draw.line(P(gx, 940), P(gx + 30, 940), stroke: (paint: rgb("#7a7a7a"), thickness: 2pt))
  }
  draw.line(P(364, 908), P(390, 908), stroke: (paint: rgb("#7a7a7a"), thickness: 2pt))
  draw.line(P(640, 908), P(684, 908), stroke: (paint: rgb("#7a7a7a"), thickness: 2pt))
})
