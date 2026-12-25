// =====================================================================
// 图 10.31 —— 离子注入/加速装置（直线加速器）结构示意：
// 离子源 → 栅极（grid/gate）→ 离子枪 → 聚束器（buncher）→
// 加速段（accelerating section），由 RF 馈入；紫色小椭圆为
// 带电粒子团（charged particles’ bunches）。下部标注 Injector 与
// Accelerating section 两个括号区间。
// 原图：fig_10.31.png（933×431 px）
// 纯 CeTZ：装置部件/粒子团/箭头/括号为矢量图形，文字完整重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 431
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let ptxt = rgb("#7a2a7a")       // 紫色标注文字
#let pfill = rgb("#8a3a8a")      // 紫色粒子团
#let lblue = rgb("#a8d8f4")      // 器件浅蓝
#let navy = rgb("#1a4a7a")       // 器件描边
#let ink = rgb("#1a1a1a")

// 椭圆（多边形逼近，仅描边或填充）
#let ell(cx, cy, rx, ry, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(36) {
    let a = i / 36 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}
// 线段
#let L(x1, y1, x2, y2, fill: ink, th: 1.4pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
// 箭头线
#let arr(x1, y1, x2, y2, fill: ink, th: 1.4pt, s: 9) = {
  L(x1, y1, x2, y2, fill: fill, th: th)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  L(x2, y2, x2 - ux * s - uy * s * 0.6, y2 - uy * s + ux * s * 0.6, fill: fill, th: th)
  L(x2, y2, x2 - ux * s + uy * s * 0.6, y2 - uy * s - ux * s * 0.6, fill: fill, th: th)
}
// 粗 RF 箭头（黑，向下）
#let rfarrow(x, y1, y2) = {
  L(x, y1, x, y2, fill: ink, th: 4pt)
  draw.line(P(x - 9, y2 - 14), P(x, y2), P(x + 9, y2 - 14), fill: ink, stroke: (paint: ink, thickness: 3pt))
}
// 粒子团（紫色小椭圆，rx 15，ry 7）
#let bunch(x, y) = ell(x, y, 12, 6, fill: pfill)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 离子枪（ion gun）圆筒 =================
  // 筒体（浅蓝）
  draw.rect(P(88, 230), P(238, 278), fill: lblue, stroke: (paint: navy, thickness: 1.4pt), radius: 6 * u)
  // 左端圆弧（表示圆筒端面）
  ell(90, 254, 10, 24, fill: rgb("#3a5a7a"))
  // 源（Source）：黑色椭圆
  ell(90, 254, 7, 21, fill: ink)
  // 栅极（Grid/gate）：网格椭圆
  ell(125, 254, 14, 21, fill: rgb("#f0f0f0"), stroke: ink, th: 1.4pt)
  for i in range(-2, 3) {
    L(111 + (i + 2) * 5, 238, 125 + (i + 2) * 4, 270, fill: rgb("#8a8a8a"), th: 0.7pt)
  }
  // 枪内粒子团
  bunch(160, 252)
  // 栅极环（黑色粗椭圆环）
  ell(200, 254, 13, 23, fill: none, stroke: ink, th: 3.2pt)
  // 下方接地符号（两小横线）
  L(196, 283, 214, 283, fill: navy, th: 1.4pt)
  L(201, 288, 209, 288, fill: navy, th: 1.4pt)

  // ================= 束流管（离子枪 → 聚束器） =================
  draw.rect(P(236, 246), P(300, 262), fill: lblue, stroke: (paint: navy, thickness: 1.2pt))
  bunch(262, 254)

  // ================= 聚束器（buncher） =================
  draw.rect(P(300, 230), P(365, 278), fill: lblue, stroke: (paint: navy, thickness: 1.4pt), radius: 5 * u)
  // 馈入杆（RF stem）
  draw.rect(P(322, 140), P(338, 230), fill: lblue, stroke: (paint: navy, thickness: 1.4pt))
  rfarrow(330, 88, 132)
  T(370, 78, [RF], size: 11pt, fill: ptxt, style: "italic")

  // ================= 束流管（聚束器 → 加速段） =================
  draw.rect(P(365, 246), P(445, 262), fill: lblue, stroke: (paint: navy, thickness: 1.2pt))
  bunch(388, 254)
  bunch(422, 254)

  // ================= 加速段（accelerating section） =================
  draw.rect(P(445, 224), P(870, 280), fill: lblue, stroke: (paint: navy, thickness: 1.4pt), radius: 5 * u)
  // 馈入杆
  draw.rect(P(645, 140), P(661, 224), fill: lblue, stroke: (paint: navy, thickness: 1.4pt))
  rfarrow(653, 88, 132)
  T(690, 78, [RF], size: 11pt, fill: ptxt, style: "italic")
  // 加速段内粒子团（间距逐渐变化示意加速/聚束）
  for x in (470, 520, 594, 660, 745, 825, 905) {
    bunch(x, 254)
  }

  // ================= 虚线分界与底部括号 =================
  L(415, 286, 415, 412, fill: rgb("#6a6a6a"), th: 1.2pt, dash: (array: (4pt, 4pt), phase: 0pt))
  // 主横线（双向箭头）
  L(88, 410, 855, 410, fill: ink, th: 1.4pt)
  arr(150, 410, 88, 410, fill: ink, th: 1.4pt)
  arr(790, 410, 855, 410, fill: ink, th: 1.4pt)
  // 三段竖刻度
  L(88, 392, 88, 418, fill: ink, th: 1.4pt)
  L(415, 392, 415, 418, fill: ink, th: 1.4pt)
  L(855, 392, 855, 418, fill: ink, th: 1.4pt)

  // ================= 文字标注 =================
  T(30, 200, [源], size: 9.5pt, fill: ptxt, anchor: "west")
  arr(45, 210, 78, 243, fill: ink, th: 1.2pt, s: 8)
  T(125, 158, [栅极], size: 9.5pt, fill: ptxt)
  T(125, 184, [（门）], size: 9.5pt, fill: ptxt)
  arr(125, 196, 125, 228, fill: ink, th: 1.2pt, s: 8)
  // 带电粒子团（斜体、分两行）
  T(240, 30, [带电], size: 10.5pt, fill: ptxt, style: "italic", weight: "bold")
  T(245, 56, [粒子团], size: 10.5pt, fill: ptxt, style: "italic", weight: "bold")
  arr(255, 82, 255, 235, fill: ink, th: 1.2pt, s: 8)
  // 部件名
  T(155, 322, [离子枪], size: 11pt, fill: ptxt, weight: "bold")
  T(305, 322, [聚束器], size: 11pt, fill: ptxt, weight: "bold")
  T(255, 382, [注入器], size: 14pt, fill: ptxt, weight: "bold")
  T(640, 382, [加速段], size: 14pt, fill: ptxt, weight: "bold")
})
