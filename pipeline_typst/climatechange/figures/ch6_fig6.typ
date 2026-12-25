// =====================================================================
// 图 6-6 —— 地球磁场（偶极场）与磁力线示意
// 原图：figures/ch6_fig6.png（886×1010）
// 蓝紫色外圈（地幔/液态外核）与灰色内核；黑色偶极磁力线从一极
// 发出绕回另一极，极轴处有粗黑倾斜短棒表示极轴方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 886
#let H = 1010
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, ln, txt, pl, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.circle)
#let u = kit.u

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let cx = 443
#let cy = 505

// 偶极磁力线：r = L sin²θ（极坐标，θ 自北极轴起算），绘出左右两支
#let fieldline(L, n: 60) = {
  let pts = ()
  for i in range(1, n) {
    let th = i * calc.pi / n
    let r = L * calc.pow(calc.sin(th), 2)
    let x = cx + r * calc.sin(th)
    let y = cy - r * calc.cos(th)
    pts.push((x, y))
  }
  pts
}

// 在磁力线上画指向南极（向下）的箭头
#let markdir(pts, idx, size: 10) = {
  let a = pts.at(idx)
  let b = pts.at(idx + 1)
  let ang = calc.atan2(b.at(1) - a.at(1), b.at(0) - a.at(0)) / 1deg
  let x = a.at(0)
  let y = a.at(1)
  // 小箭头两翼
  let w1 = (x - size * calc.cos((ang - 28.6) * 1deg), y - size * calc.sin((ang - 28.6) * 1deg))
  let w2 = (x - size * calc.cos((ang + 28.6) * 1deg), y - size * calc.sin((ang + 28.6) * 1deg))
  pl(((x, y), w1), stroke: st(ink, 1.4pt))
  pl(((x, y), w2), stroke: st(ink, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 地球外圈（蓝紫）与内核（灰）
  circle(cx, cy, 247, fill: rgb("#8c92c4"), stroke: st(ink, 1.2pt))
  circle(cx, cy, 126, fill: rgb("#a8a8a8"), stroke: st(ink, 1.2pt))

  // 极轴上的粗黑短棒（倾斜，表示地磁轴与自转轴不重合）
  draw.line(P(468, 155), P(492, 245), stroke: st(ink, 12pt))
  draw.line(P(405, 760), P(380, 850), stroke: st(ink, 12pt))

  // 竖直中心轴线（带向下箭头）
  ln((cx, 0), (cx, 1005), stroke: st(ink, 1.0pt))
  for y in (40, 180, 330, 660, 820, 960) {
    pl(((cx, y), (cx - 9, y - 16), (cx + 9, y - 16)), fill: ink, stroke: none, close: true)
  }

  // 偶极场线族：L 值（像素尺度）
  let Ls = (82, 118, 165, 225, 295, 370, 438)
  for L in Ls {
    for side in (1, -1) {
      let pts = ()
      for i in range(1, 60) {
        let th = i * calc.pi / 60
        let r = L * calc.pow(calc.sin(th), 2)
        let x = cx + side * r * calc.sin(th)
        let y = cy - r * calc.cos(th)
        pts.push((x, y))
      }
      if L <= 610 or side == 1 {
        // 左侧最外两条超出画幅时仍绘制并被页面裁切
      }
      pl(pts, stroke: st(ink, 1.2pt))
      // 沿场线放置方向箭头（向下：靠近地球两侧）
      markdir(pts, 38, size: 10)
      markdir(pts, 18, size: 10)
    }
  }

  // 场线在极区汇聚的短弧（内部 L=85, 100）
  for L in (48, 64) {
    for side in (1, -1) {
      let pts = ()
      for i in range(8, 52) {
        let th = i * calc.pi / 60
        let r = L * calc.pow(calc.sin(th), 2)
        pts.push((cx + side * r * calc.sin(th), cy - r * calc.cos(th)))
      }
      pl(pts, stroke: st(ink, 1.0pt))
    }
  }
})
