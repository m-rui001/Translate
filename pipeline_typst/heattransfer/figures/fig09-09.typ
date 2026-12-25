// =====================================================================
// 图 9.9 —— 气泡上升的平面布置与气泡下方液面波形
// 原图：figures/fig09-09.png（1670×1840）
// 说明：a 为气泡从表面上升的平面视图（特征单元面积 λ_d1²）；
//       b 为 a 中气泡下方液面的波形（三维示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1670
#let H = 1840
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt, lang: "zh", region: "cn")

// 单个气泡（圆 + 中心十字 + 放射短线 + 内部散点）
#let bubble(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, stroke: st(ink, 1.1pt))
  // 中心十字
  pl(((cx - 16, cy), (cx + 16, cy)), stroke: st(ink, 0.9pt))
  pl(((cx, cy - 16), (cx, cy + 16)), stroke: st(ink, 0.9pt))
  // 沿径向的短刻线（示意气泡间相位）
  for a in (20deg, 70deg, 110deg, 160deg, 200deg, 250deg, 290deg, 340deg) {
    let r0 = r * 0.55
    let r1 = r * 0.8
    pl(((cx + r0 * calc.cos(a), cy + r0 * calc.sin(a)), (cx + r1 * calc.cos(a), cy + r1 * calc.sin(a))),
      stroke: st(ink, 0.7pt))
  }
  // 内部散点
  for i in range(0, 12) {
    let a = i * 2.4
    let rr = r * (0.2 + 0.55 * calc.rem(i * 7, 11) / 10)
    draw.circle(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)), radius: 0.7pt, fill: ink, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a. 平面视图 =================
  // 点划线构造网格（水平方向）
  pl(((40, 195), (1600, 195)), stroke: st(ink, 0.8pt, dash: (12pt, 4pt, 2pt, 4pt)))
  pl(((40, 585), (1600, 585)), stroke: st(ink, 0.8pt, dash: (12pt, 4pt, 2pt, 4pt)))
  pl(((40, 975), (1600, 975)), stroke: st(ink, 0.8pt, dash: (12pt, 4pt, 2pt, 4pt)))
  // 竖直构造线
  pl(((405, 60), (405, 1100)), stroke: st(ink, 0.8pt, dash: (12pt, 4pt, 2pt, 4pt)))
  pl(((1170, 60), (1170, 1100)), stroke: st(ink, 0.8pt, dash: (12pt, 4pt, 2pt, 4pt)))
  pl(((800, 440), (800, 1100)), stroke: st(ink, 0.7pt, dash: (4pt, 4pt)))
  pl(((1545, 430), (1545, 1080)), stroke: st(ink, 0.7pt, dash: (4pt, 4pt)))

  // 特征单元（斜线填充的菱形）
  let cell = ((800, 585), (1170, 195), (1545, 585), (1170, 965))
  pl(cell, fill: none, stroke: st(ink, 0.9pt), close: true)
  // 菱形内部斜线
  for i in range(0, 32) {
    let t = i * 38
    // 用裁剪方式在菱形内画斜线段（沿 135° 方向）
    let f(v) = {
      // 由 45° 平行线族 x + y = c 与菱形求交的简化：逐点判断在菱形内部
      let pts = ()
      let xstart = -200 + t
      for j in range(0, 260) {
        let x = xstart + j * 12
        let y = 1240 - x - t + t
        // 直接扫描 45° 直线 y = c - x，c = 1700 - t
        let yy = 1760 - t - x
        if x >= 800 and x <= 1545 and yy >= 195 and yy <= 965 {
          // 判断是否在菱形内：|x-1170|/372 + |y-585|/390 <= 1
          if calc.abs(x - 1170) / 372 + calc.abs(yy - 585) / 390 <= 0.98 {
            pts.push((x, yy))
          }
        }
      }
      if pts.len() >= 2 { pl(pts, stroke: st(ink, 0.55pt)) }
    }
    f(i)
  }

  // 气泡
  bubble(405, 195, 125)
  bubble(1170, 195, 125)
  bubble(55, 585, 125)
  bubble(800, 585, 125)
  bubble(1545, 585, 125)
  bubble(405, 975, 125)
  bubble(1170, 975, 125)

  // 标注：λ_d1 = λ_d2/√2
  txt(900, 300, [$lambda_(d 1) = lambda_(d 2) \/ sqrt(2)$], size: 7.2pt)
  arr((800, 440), (740, 470), t: 0.8pt, scale: 0.5)
  arr((1080, 345), (1140, 150), t: 0.8pt, scale: 0.5)
  // 特征单元面积标注
  pl(((1075, 680), (1040, 760)), stroke: st(ink, 0.8pt))
  draw.circle(P(1075, 680), radius: 3 * u, fill: ink, stroke: none)
  txt(800, 810, [特征单元], size: 6.8pt)
  txt(800, 850, [面积], size: 6.8pt)
  txt(800, 900, [$= lambda_(d 1)^2$], size: 7.2pt)
  // λ_d1/4 标注
  txt(350, 700, [$lambda_(d 1) \/ 4$], size: 7.2pt)
  arr((360, 735), (400, 830), t: 0.8pt, scale: 0.5)
  // 底部波长 λ_d2 尺寸线
  pl(((1170, 1000), (1170, 1090)), stroke: st(ink, 0.7pt))
  pl(((1545, 1000), (1545, 1090)), stroke: st(ink, 0.7pt))
  pl(((1170, 1035), (1280, 1035)), stroke: st(ink, 0.8pt))
  arr((1280, 1035), (1170, 1035), t: 0.8pt, scale: 0.45)
  txt(1345, 1040, [$lambda_(d 2)$], size: 7.2pt)
  pl(((800, 1040), (1100, 1040)), stroke: st(ink, 0.8pt))
  arr((1100, 1040), (1545, 1040), t: 0.8pt, scale: 0.45)
  arr((800, 1040), (1170, 1040), t: 0.8pt, scale: 0.45)

  // 图注 a
  txt(190, 1130, [a. 自表面上升气泡的俯视图], size: 8.2pt)

  // ================= b. 液面波形（三维示意） =================
  // 底板（斜放的平板）
  let slab = ((90, 1690), (1100, 1480), (1445, 1530), (420, 1765))
  pl(slab, fill: rgb("#f2f2f2"), stroke: st(ink, 1.3pt), close: true)
  // 平板侧厚度
  pl(((90, 1690), (90, 1735), (420, 1810), (420, 1765)), stroke: st(ink, 1.2pt))
  pl(((420, 1765), (420, 1810), (1445, 1575), (1445, 1530)), stroke: st(ink, 1.2pt))

  // 板上方的液面波形曲线（沿长度方向的起伏）
  for (dy, off, amp) in ((0, 0, 38), (18, 40, 30), (36, 80, 24)) {
    let pts = ()
    for i in range(0, 60) {
      let x = 160 + i * 19
      let ybase = 1660 - (x - 160) * 0.24 + off
      let y = ybase - amp * calc.sin(x * 0.022 + off * 0.03) - 20 * calc.sin(x * 0.05)
      pts.push((x, y))
    }
    pl(pts, stroke: st(ink, 0.85pt))
  }
  // 波峰处的点状区域（气泡根部）
  for cx in (520, 860, 1210) {
    for i in range(0, 18) {
      draw.circle(P(cx - 60 + 7 * calc.rem(i, 12), 1560 + 5 * calc.quo(i, 12) + (cx - 500) * 0.05),
        radius: 0.8pt, fill: ink, stroke: none)
    }
    // 气泡位置虚线竖轴
    pl(((cx, 1300), (cx, 1560)), stroke: st(ink, 0.75pt, dash: (5pt, 4pt)))
  }
  // 表面张力 σ 箭头
  arr((300, 1620), (450, 1610), t: 0.9pt)
  txt(330, 1565, [$sigma$], size: 7.2pt)
  arr((1320, 1650), (1150, 1630), t: 0.9pt)
  txt(1330, 1675, [$sigma$], size: 7.2pt)

  // 顶部 λ_d2 尺寸线
  pl(((840, 1320), (840, 1450)), stroke: st(ink, 0.8pt, dash: (4pt, 3pt)))
  pl(((1210, 1280), (1210, 1420)), stroke: st(ink, 0.8pt, dash: (4pt, 3pt)))
  arr((840, 1335), (1210, 1335), t: 0.9pt, both: true)
  txt(1025, 1310, [$lambda_(d 2)$], size: 7.2pt)
  // λ_d1 尺寸线
  arr((780, 1440), (1070, 1440), t: 0.9pt, both: true)
  txt(930, 1415, [$lambda_(d 1)$], size: 7.2pt)
  pl(((780, 1440), (720, 1500)), stroke: st(ink, 0.7pt))
  pl(((1070, 1440), (1130, 1480)), stroke: st(ink, 0.7pt))

  // 图注 b
  txt(215, 1800, [b. 图 a 所示气泡下方的波形], size: 8.2pt)
})
