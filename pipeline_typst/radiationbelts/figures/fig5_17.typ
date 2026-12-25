// =====================================================================
// 图 5.17 —— 磁层顶上驱动 Pc4–Pc5 ULF 振荡的不同机制（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig5_17.png（974×887 px）
// (a)–(d) Kelvin–Helmholtz 表面波逐渐加深为非线性涡旋；
// (e) 太阳风压力脉冲冲击磁层顶；(f) 磁通量管压迫磁层顶。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 974
#let H = 887
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  let bcol = rgb("#2547c8")
  let panel(x0, y0, x1, y1, letter) = {
    draw.rect(P(x0, y0, u), P(x1, y1, u), fill: none, stroke: (paint: rgb("#c8c8c8"), thickness: lw(0.8, u)))
    draw.content(P(x0 + 18, y0 + 17, u), anchor: "center", text(font: pfont, size: 10pt, weight: "bold")[#letter])
  }

  // ============ 左列 (a)-(d)：KH 波演化 ============
  let lx0 = 15
  let lx1 = 360
  let rows = ((8, 195, "a", 0.0), (220, 405, "b", 0.5), (430, 620, "c", 1.0), (650, 850, "d", 1.6))

  for (y0, y1, letter, grow) in rows {
    panel(lx0, y0, lx1, y1, letter)
    let ym = (y0 + y1) / 2
    if grow == 0.0 {
      // (a) 轻微正弦扰动
      let ps = ()
      for k in range(0, 41) {
        let t = k / 40
        ps.push((lx0 + t * (lx1 - lx0), ym + 12 * calc.sin(t * 2 * calc.pi * 2.0)))
      }
      curve(ps, u, color: ink, w: lw(1.6, u))
      // 上下流箭头
      arrow((lx0 + 60, y0 + 45), (lx0 + 150, y0 + 45), u, color: bcol, w: lw(1.4, u), scale: 0.7)
      arrow((lx0 + 60, y1 - 35), (lx0 + 150, y1 - 35), u, color: bcol, w: lw(1.4, u), scale: 0.7)
      arrow((lx0 + 230, y0 + 45), (lx0 + 320, y0 + 45), u, color: bcol, w: lw(1.4, u), scale: 0.7)
      arrow((lx0 + 230, y1 - 35), (lx0 + 320, y1 - 35), u, color: bcol, w: lw(1.4, u), scale: 0.7)
      draw.content(P(lx1 - 75, y0 + 22, u), anchor: "center", text(font: pfont, size: 9pt)[Kelvin–Helmholtz])
      draw.content(P(lx1 - 75, y0 + 40, u), anchor: "center", text(font: pfont, size: 9pt)[不稳定性])
    } else if grow < 1.2 {
      // (b)(c) 波幅增大，开始卷起
      let ps = ()
      for k in range(0, 81) {
        let t = k / 80
        let x = lx0 + t * (lx1 - lx0)
        let y = ym + (18 + 26 * grow) * calc.sin(t * 2 * calc.pi * 1.7)
        ps.push((x, y))
      }
      curve(ps, u, color: ink, w: lw(1.8, u))
      // 波峰/波谷处的旋转箭头
      for cx in (lx0 + 90, lx0 + 250) {
        arrow((cx - 18, ym), (cx, ym - 30 - 10 * grow), u, color: bcol, w: lw(1.4, u), scale: 0.7)
        arrow((cx + 25, ym - 5), (cx + 5, ym + 30), u, color: bcol, w: lw(1.4, u), scale: 0.7)
      }
      arrow((lx0 + 45, y0 + 30), (lx0 + 125, y0 + 30), u, color: bcol, w: lw(1.4, u), scale: 0.7)
      arrow((lx0 + 230, y0 + 30), (lx0 + 310, y0 + 30), u, color: bcol, w: lw(1.4, u), scale: 0.7)
    } else {
      // (d) 完全卷起的两个涡旋（螺旋线）
      for cx in (lx0 + 95, lx0 + 255) {
        let ps = ()
        for k in range(0, 61) {
          let t = k / 60
          let ang = t * 2 * calc.pi * 1.8
          let r = 12 + t * 38
          ps.push((cx + r * calc.cos(ang), ym - 10 + r * 0.8 * calc.sin(ang)))
        }
        curve(ps, u, color: ink, w: lw(1.8, u))
      }
      arrow((lx0 + 45, y0 + 30), (lx0 + 130, y0 + 30), u, color: bcol, w: lw(1.4, u), scale: 0.7)
      arrow((lx0 + 225, y0 + 30), (lx0 + 310, y0 + 30), u, color: bcol, w: lw(1.4, u), scale: 0.7)
      arrow((lx0 + 55, y1 - 30), (lx0 + 140, y1 - 30), u, color: bcol, w: lw(1.4, u), scale: 0.7)
      arrow((lx0 + 230, y1 - 30), (lx0 + 315, y1 - 30), u, color: bcol, w: lw(1.4, u), scale: 0.7)
    }
  }

  // ============ 右列 (e)：太阳风压力脉冲 ============
  let ex0 = 405
  let ex1 = 900
  let ey0 = 8
  let ey1 = 415
  panel(ex0, ey0, ex1, ey1, "e")
  let eym = 190
  // 磁层顶（近似水平，被压出凹坑）
  let bnd = ((ex0 + 15, eym - 40), (ex0 + 140, eym - 30), (ex0 + 260, eym + 10),
             (ex0 + 360, eym + 75), (ex1 - 80, eym + 105), (ex1 - 15, eym + 80))
  curve(bnd, u, color: ink, w: lw(1.8, u))
  // 磁层内磁力线（下方弧线）
  for k in range(0, 4) {
    curve(((ex0 + 80 + k * 20, eym + 70 + k * 22), (ex0 + 220, eym + 35 + k * 25),
           (ex0 + 380, eym + 95 + k * 15), (ex1 - 60, eym + 130 + k * 18)),
      u, color: bcol, w: lw(1.2, u))
  }
  // 太阳风密度扰动（上方许多点/短划）
  for i in range(0, 90) {
    let px = ex0 + 30 + calc.rem(i * 53, ex1 - ex0 - 60)
    let py = ey0 + 40 + calc.rem(i * 97, 130)
    draw.line(P(px, py, u), P(px + 8, py + 4, u), stroke: (paint: bcol, thickness: lw(1.2, u)))
  }
  // 水平压力脉冲箭头与扰动
  arrow((ex0 + 55, ey0 + 120), (ex0 + 250, ey0 + 120), u, color: bcol, w: lw(1.6, u), scale: 0.8)
  // 向下压迫波前（虚线弧）
  curve(((ex0 + 260, ey0 + 95), (ex0 + 330, ey0 + 130), (ex0 + 400, ey0 + 190), (ex0 + 430, ey0 + 250)),
    u, color: rgb("#b03030"), w: lw(1.4, u), dash: (4pt, 3pt))
  draw.content(P(ex0 + 120, ey1 - 48, u), anchor: "center", text(font: pfont, size: 10pt)[密度扰动])
  draw.content(P(ex0 + 140, ey1 - 28, u), anchor: "center", text(font: pfont, size: 10pt)[太阳风流动中])
  // 下方 wavy 箭头
  let wv = ()
  for k in range(0, 41) {
    let t = k / 40
    wv.push((ex0 + 160 + t * 260, ey1 - 95 + 8 * calc.sin(t * 2 * calc.pi * 3)))
  }
  curve(wv, u, color: bcol, w: lw(1.4, u))
  arrow((ex0 + 410, ey1 - 92), (ex0 + 470, ey1 - 70), u, color: bcol, w: lw(1.4, u), scale: 0.7)

  // ============ 右列 (f)：磁通量管 ============
  let fy0 = 440
  let fy1 = 850
  panel(ex0, fy0, ex1, fy1, "f")
  let fym = 625
  // 磁层顶与磁力线
  curve(((ex0 + 15, fym - 30), (ex0 + 160, fym - 10), (ex0 + 300, fym + 40), (ex1 - 70, fym + 75), (ex1 - 15, fym + 55)),
    u, color: ink, w: lw(1.8, u))
  for k in range(0, 4) {
    curve(((ex0 + 100 + k * 25, fym + 70 + k * 24), (ex0 + 260, fym + 48 + k * 28),
           (ex0 + 420, fym + 100 + k * 20), (ex1 - 70, fym + 140 + k * 16)),
      u, color: bcol, w: lw(1.2, u))
  }
  // 磁通量管（圆形，压在磁层顶上）
  circ(ex0 + 350, fym - 65, 52, u, fill: rgb("#e9eef7"), color: ink, w: lw(1.8, u))
  // 管内螺旋磁力线
  let hel = ()
  for k in range(0, 61) {
    let t = k / 60
    hel.push((ex0 + 305 + t * 90, fym - 65 + 36 * calc.sin(t * 2 * calc.pi * 2.2)))
  }
  curve(hel, u, color: bcol, w: lw(1.3, u))
  // 上方压力脉冲箭头
  for k in range(0, 4) {
    arrow((ex0 + 190 + k * 80, fy0 + 55), (ex0 + 250 + k * 80, fy0 + 55), u, color: bcol, w: lw(1.4, u), scale: 0.7)
  }
  // 下方 wavy 箭头
  let wv2 = ()
  for k in range(0, 41) {
    let t = k / 40
    wv2.push((ex0 + 130 + t * 260, fy1 - 105 + 8 * calc.sin(t * 2 * calc.pi * 3)))
  }
  curve(wv2, u, color: bcol, w: lw(1.4, u))
  arrow((ex0 + 390, fy1 - 100), (ex0 + 450, fy1 - 78), u, color: bcol, w: lw(1.4, u), scale: 0.7)
  draw.content(P(ex0 + 140, fy1 - 48, u), anchor: "center", text(font: pfont, size: 10pt)[磁通管传播])
  draw.content(P(ex0 + 140, fy1 - 28, u), anchor: "center", text(font: pfont, size: 10pt)[与磁层顶])
})
