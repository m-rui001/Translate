// =====================================================================
// 图 6.31 —— 医用同步加速器环与二极/四极磁铁聚焦原理
// 原图：fig_6.31.png（1248×565 px）
// 纯 CeTZ 手绘：(a) 同步加速器环（蓝色弯转/聚焦磁铁、红黄聚焦块、
// 紫红引出磁铁、加速腔、注入器与偏转器、粒子束引出）；
// (b) Dipole 偶极磁铁 (N/S) 与 Quadrupole 四极磁铁 y-focusing / x-focusing
// 场线及束流聚焦示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 565
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 沿切线方向绘制的磁铁矩形（以屏幕角度 deg 旋转，中心 cx,cy）
#let magnet(cx, cy, w, h, ang, fill, stroke: none) = {
  let pts = ()
  for (dx, dy) in ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2)) {
    let xr = dx * calc.cos(ang * 1deg) - dy * calc.sin(ang * 1deg)
    let yr = dx * calc.sin(ang * 1deg) + dy * calc.cos(ang * 1deg)
    pts.push(P(cx + xr, cy + yr))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// 红黄相间的聚焦磁块
#let focus-block(cx, cy, ang, len: 46, wid: 20) = {
  for k in range(3) {
    let dx = (k - 1) * (len / 3)
    let xc = cx + dx * calc.cos(ang * 1deg)
    let yc = cy + dx * calc.sin(ang * 1deg)
    magnet(xc, yc, len / 3, wid, ang, if calc.rem(k, 2) == 0 { rgb("#f2c94c") } else { rgb("#c92a2a") })
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 同步加速器环 =================
  T(14, 32, [*a*], size: 13pt)
  let cx = 360
  let cy = 282
  let R = 212
  // 环中心虚线轨道
  for j in range(80) {
    let a1 = j * 4.5deg
    let a2 = a1 + 2.6deg
    draw.line(P(cx + R * calc.cos(a1), cy + R * calc.sin(a1)), P(cx + R * calc.cos(a2), cy + R * calc.sin(a2)), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  }
  // 蓝色弯转磁铁（8 段八边形分布）
  for k in range(8) {
    let a = (k * 45 + 22.5) * 1deg
    let x = cx + R * calc.cos(a)
    let y = cy + R * calc.sin(a)
    magnet(x, y, 86, 22, k * 45 + 22.5 + 90, rgb("#2a4a9a"))
  }
  // 红黄聚焦磁铁（4 处）
  for k in range(4) {
    let a = (k * 90 + 45) * 1deg
    let x = cx + R * calc.cos(a)
    let y = cy + R * calc.sin(a)
    focus-block(x, y, k * 90 + 45 + 90, len: 58, wid: 22)
  }
  // 紫红引出磁铁（2 处）
  for a in (335, 155) {
    let ar = a * 1deg
    magnet(cx + R * calc.cos(ar), cy + R * calc.sin(ar), 44, 22, a + 90, rgb("#c95a9a"), stroke: rgb("#7a2a5a"))
  }
  // 注入器（灰矩形）和注入线
  draw.rect(P(98, 490), P(132, 562), fill: rgb("#8a8a8a"), stroke: rgb("#444444"))
  T(72, 540, [注入器], size: 11pt, anchor: "east")
  draw.line(P(115, 490), P(115, 400), P(155, 360), stroke: (paint: black, thickness: 2.2pt))
  // inflector 黑块
  draw.line(P(150, 356), P(178, 330), stroke: (paint: black, thickness: 8pt))
  T(100, 380, [偏转器], size: 11pt, anchor: "east")
  // 加速腔（蓝块 + 白框）
  draw.rect(P(266, 492), P(350, 526), fill: white, stroke: (paint: black, thickness: 2pt))
  focus-block(308, 509, 0, len: 62, wid: 22)
  T(320, 548, [加速腔], size: 11pt)
  // 引出粒子束（斜向下右）
  draw.line(P(560, 430), P(700, 512), stroke: (paint: black, thickness: 3pt))
  draw.line(P(700, 512), P(676, 500), stroke: (paint: black, thickness: 3pt))
  draw.line(P(700, 512), P(676, 516), stroke: (paint: black, thickness: 3pt))
  T(730, 520, [粒子], size: 11pt, anchor: "west")
  T(730, 536, [束流], size: 11pt, anchor: "west")
  // 文字标注
  T(120, 104, [弯转], size: 11pt)
  T(120, 120, [磁铁], size: 11pt)
  T(310, 28, [聚焦], size: 11pt)
  T(310, 44, [磁铁], size: 11pt)
  T(566, 214, [引出], size: 11pt)
  T(566, 230, [磁铁], size: 11pt)
  // 引线
  draw.line(P(196, 130), P(188, 172), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(389, 48), P(400, 70), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(562, 226), P(538, 232), stroke: (paint: black, thickness: 1.6pt))

  // ================= (b) Dipole =================
  T(620, 34, [*b*], size: 13pt)
  T(716, 92, [二极磁铁], size: 14pt)
  // N 红 / S 绿
  draw.rect(P(654, 124), P(696, 292), fill: rgb("#e05a5a"), stroke: rgb("#8a2a2a"))
  draw.rect(P(738, 124), P(780, 292), fill: rgb("#4a9a4a"), stroke: rgb("#2a6a2a"))
  T(674, 212, [N], size: 20pt)
  T(760, 212, [S], size: 20pt)
  // 束流通道
  draw.rect(P(696, 132), P(738, 284), fill: rgb("#f2f2f2"), stroke: rgb("#999999"))
  for k in range(2) {
    draw.line(P(712 + k * 10, 132), P(712 + k * 10, 284), stroke: (paint: rgb("#9a9a9a"), thickness: 1.6pt))
  }
  // 红色水平 B 场箭头
  for k in range(10) {
    let yy = 146 + k * 15
    draw.line(P(696, yy), P(738, yy), stroke: (paint: rgb("#c92a2a"), thickness: 1.8pt))
    draw.line(P(738, yy), P(730, yy - 4), stroke: 1.8pt)
    draw.line(P(738, yy), P(730, yy + 4), stroke: 1.8pt)
  }
  // 蓝色粒子束（上下聚焦的弧线）
  for k in range(3) {
    let xx = 708 + k * 9
    let pts = ()
    for i in range(14) {
      let t = i / 13
      pts.push(P(xx + 3 * calc.sin(t * 360deg), 136 + t * 144))
    }
    draw.line(..pts, stroke: (paint: rgb("#3a8ad0"), thickness: 2.6pt))
  }
  for yy in (136, 280) {
    draw.circle(P(712, yy), radius: 6 * u, fill: rgb("#3a8ad0"), stroke: none)
    draw.circle(P(730, yy), radius: 6 * u, fill: rgb("#3a8ad0"), stroke: none)
  }

  // ================= (b) Quadrupole =================
  T(960, 46, [四极磁铁], size: 14pt)
  T(838, 104, [y 向聚焦], size: 12pt)
  T(1092, 104, [x 向聚焦], size: 12pt)

  // 四极磁铁示意：4 个菱形磁极，绿S/红N，中间束流
  let quad(cx, cy, top-left-N: true) = {
    // 极片位置：左上、右上、左下、右下
    let poles = (
      (-64, -58, if top-left-N { rgb("#4a9a4a") } else { rgb("#e05a5a") }, if top-left-N { "S" } else { "N" }),
      (64, -58, if top-left-N { rgb("#e05a5a") } else { rgb("#4a9a4a") }, if top-left-N { "N" } else { "S" }),
      (-64, 58, if top-left-N { rgb("#e05a5a") } else { rgb("#4a9a4a") }, if top-left-N { "N" } else { "S" }),
      (64, 58, if top-left-N { rgb("#4a9a4a") } else { rgb("#e05a5a") }, if top-left-N { "S" } else { "N" }),
    )
    for (dx, dy, col, lab) in poles {
      // 菱形（倾斜 45° 的圆角方块近似）
      let pts = ()
      for i in range(4) {
        let a = (i * 90 + 45) * 1deg
        pts.push(P(cx + dx + 44 * calc.cos(a), cy + dy + 44 * calc.sin(a)))
      }
      draw.line(..pts, close: true, fill: col, stroke: col.darken(25%))
      T(cx + dx, cy + dy, lab, size: 15pt)
    }
    // 中央场线（蓝色弧线）
    for k in range(3) {
      for s in (-1, 1) {
        let pts = ()
        for i in range(16) {
          let t = i / 15
          pts.push(P(cx + s * (8 + 26 * t) * calc.cos(90deg) + s * 30 * calc.sin(t * 180deg) * 0, cy + (k - 1) * 16 + s * 20 * calc.sin(t * 180deg)))
        }
      }
    }
    for (aa, bb) in (((-24, -28), (24, -28)), ((-24, 28), (24, 28))) {
      let pts = ()
      for i in range(12) {
        let t = i / 11
        pts.push(P(cx + aa.at(0) + (bb.at(0) - aa.at(0)) * t, cy + aa.at(1) + (bb.at(1) - aa.at(1)) * t + 12 * calc.sin(t * 180deg)))
      }
      draw.line(..pts, stroke: (paint: rgb("#5a8ab0"), thickness: 1.8pt))
    }
    // 中心蓝色束流点
    draw.circle(P(cx, cy), radius: 9 * u, fill: rgb("#3a8ad0"), stroke: none)
    draw.circle(P(cx - 22, cy - 10), radius: 4.5 * u, fill: rgb("#3a8ad0"), stroke: none)
    draw.circle(P(cx + 22, cy + 10), radius: 4.5 * u, fill: rgb("#3a8ad0"), stroke: none)
    draw.circle(P(cx + 22, cy - 10), radius: 4.5 * u, fill: rgb("#3a8ad0"), stroke: none)
    draw.circle(P(cx - 22, cy + 10), radius: 4.5 * u, fill: rgb("#3a8ad0"), stroke: none)
  }
  quad(838, 236, top-left-N: false)
  quad(1092, 236, top-left-N: true)
})
