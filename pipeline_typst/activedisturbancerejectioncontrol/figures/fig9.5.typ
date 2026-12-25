// =====================================================================
// 图 9.5 —— 三种方式启用 ADRC 时的瞬态响应
// 原图：figures/fig9.5.png（1393×684）
// 三列：(左) 无初始化 (without init.)；(中) 跟踪中启用 (tracking)；
//       (右) 直接初始化 (direct init.)。上排 y(t)，下排 u(t)；
// 灰色虚线为启用时刻 Enable，紫色点线为手动控制量 u_manual。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1393
#let kit = kit(1393, 684, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 684 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgray = rgb("#9a9a9a")
#let cblue = rgb("#2f7fc2")
#let clblue = rgb("#8cc0e8")
#let cgreen = rgb("#2e9b3a")
#let clgreen = rgb("#9ed48a")
#let cred = rgb("#e02020")
#let csalmon = rgb("#f2a08a")
#let cpur = rgb("#b89acc")
#let step01(t, t0, w) = 1 / (1 + calc.exp(-(t - t0) / w))

// 顶部 / 底部框架
#let frame(x0, xp, y0, yp, yticks, labels: true, top: true, xmax: 9) = {
  let xt(t) = x0 + xp * t
  let topy = y0 - yp * yticks.at(0)
  ln((x0, topy - 12), (x0, y0), stroke: st(caxis, 0.9pt))
  ln((x0, y0), (xt(xmax), y0), stroke: st(caxis, 0.9pt))
  for t in range(0, 9, step: 2) {
    ln((xt(t), y0), (xt(t), y0 + 8), stroke: st(caxis, 0.9pt))
    if labels { draw.content(P(xt(t), y0 + 24), text(size: 9.4pt, fill: ink, str(t))) }
  }
  for lab in yticks {
    let yy = y0 - yp * lab
    ln((x0, yy), (x0 - 8, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yy + 1), anchor: "east", text(size: 9.4pt, fill: ink, str(lab)))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 684), fill: white, stroke: none)

  // 三列公共参数
  let cols = ((68, 37.5), (555, 36.7), (1020, 37.8))
  let titles = (
    [启用 ADRC（无初始化）],
    [启用 ADRC（跟踪）],
    [启用 ADRC（直接初始化）],
  )
  for (ci, (x0, xp)) in cols.enumerate() {
    let xt(t) = x0 + xp * t
    txt(x0 + 4.5 * xp, 16, titles.at(ci), size: 10pt)
    txt(x0 + 4.5 * xp, 660, [时间（s）], size: 10pt)

    // ---------------- 上排：y(t) ----------------
    let y0 = 240
    let yp = 150.0
    let yv(v) = y0 - yp * v
    frame(x0, xp, y0, yp, (0, 0.5, 1))
    // 启用信号 Enable（灰色虚线阶跃 0→1 at t=1）
    pl(((x0, yv(0)), (xt(1), yv(0)), (xt(1), yv(1)), (xt(9), yv(1))), stroke: st(cgray, 1.8pt, dash: (5pt, 4pt)))

    // 各列 y 曲线
    if ci == 0 {
      let pts = ()
      for m in range(0, 181) {
        let t = m * 9 / 180
        let v = if t < 1 { 1 } else if t < 1.6 {
          1 - 0.87 * calc.pow((t - 1) / 0.6, 1.15)
        } else {
          0.13 + 0.87 * (1 - calc.exp(-calc.pow((t - 1.6) / 1.75, 1.5)))
        }
        pts.push((xt(t), yv(v)))
      }
      pl(pts, stroke: st(cblue, 2.0pt))
      // 图例
      rect(240, 196, 396, 252, fill: white, stroke: st(caxis, 0.8pt), radius: 2pt)
      pl(((252, 214), (306, 214)), stroke: st(cgray, 1.8pt, dash: (5pt, 4pt)))
      draw.content(P(318, 214), anchor: "west", text(size: 9.4pt, fill: ink)[启用])
      ln((252, 238), (306, 238), stroke: st(cblue, 2.0pt))
      draw.content(P(318, 238), anchor: "west", text(size: 9.4pt, fill: ink)[$y(t)$])
    } else if ci == 1 {
      let pts = ()
      for m in range(0, 181) {
        let t = m * 9 / 180
        let v = 1 + 0.088 * calc.exp(-calc.pow((t - 2.25) / 1.05, 2)) * (if t > 1 { 1 } else { 0 })
        pts.push((xt(t), yv(v)))
      }
      pl(pts, stroke: st(cgreen, 2.0pt))
      // 灰色说明与箭头
      draw.content(P(725, 168), text(size: 9.4pt, fill: cgray)[启用稍早])
      draw.content(P(725, 190), text(size: 9.4pt, fill: cgray)[（观测器尚未完全稳定）])
      arr((602, 148), (556, 96), col: cgray, t: 0.8pt, scale: 0.38)
      // 图例
      rect(745, 196, 884, 252, fill: white, stroke: st(caxis, 0.8pt), radius: 2pt)
      pl(((756, 214), (808, 214)), stroke: st(cgray, 1.8pt, dash: (5pt, 4pt)))
      draw.content(P(820, 214), anchor: "west", text(size: 9.4pt, fill: ink)[启用])
      ln((756, 238), (808, 238), stroke: st(cgreen, 2.0pt))
      draw.content(P(820, 238), anchor: "west", text(size: 9.4pt, fill: ink)[$y(t)$])
    } else {
      pl(((x0, yv(1)), (xt(9), yv(1))), stroke: st(cred, 2.0pt))
      rect(1218, 196, 1362, 252, fill: white, stroke: st(caxis, 0.8pt), radius: 2pt)
      pl(((1228, 214), (1280, 214)), stroke: st(cgray, 1.8pt, dash: (5pt, 4pt)))
      draw.content(P(1292, 214), anchor: "west", text(size: 9.4pt, fill: ink)[启用])
      ln((1228, 238), (1280, 238), stroke: st(cred, 2.0pt))
      draw.content(P(1292, 238), anchor: "west", text(size: 9.4pt, fill: ink)[$y(t)$])
    }

    // ---------------- 下排：u(t) ----------------
    if ci == 0 {
      let yb = 490
      let ypb = 6.8
      let yvb(v) = yb - ypb * v
      frame(x0, xp, yb, ypb, (0, -10, -20), top: false)
      // 手动输入 u_manual = 1（紫色点线）
      pl(((x0, yvb(1)), (xt(9), yvb(1))), stroke: st(cpur, 1.8pt, dash: (1.6pt, 2.2pt)))
      // 蓝色 u(t)：先为 0，启用后出现 -23.5 尖峰，再阶梯回到约 1.1
      let pts = ()
      for m in range(0, 241) {
        let t = m * 9 / 240
        let v = if t < 1.0 { 0.0 } else if t < 1.33 {
          -23.5 * (t - 1.0) / 0.33
        } else if t < 1.45 {
          -23.5 + 29.0 * (t - 1.33) / 0.12
        } else if t < 1.52 {
          5.5 - 3.0 * (t - 1.45) / 0.07
        } else {
          1.1 + 2.5 * calc.exp(-(t - 1.52) / 0.18) * (1 - step01(t, 1.62, 0.02)) + 0.35 * calc.exp(-calc.pow((t - 1.75) / 0.25, 2))
        }
        pts.push((xt(t), yvb(v)))
      }
      pl(pts, stroke: st(clblue, 2.0pt))
      // 图例
      rect(240, 560, 408, 620, fill: white, stroke: st(caxis, 0.8pt), radius: 2pt)
      pl(((252, 579), (306, 579)), stroke: st(cpur, 1.8pt, dash: (1.6pt, 2.2pt)))
      draw.content(P(318, 579), anchor: "west", text(size: 9.4pt, fill: ink)[$u_("manual")$])
      ln((252, 603), (306, 603), stroke: st(clblue, 2.0pt))
      draw.content(P(318, 603), anchor: "west", text(size: 9.4pt, fill: ink)[$u(t)$])
    } else if ci == 1 {
      let yb = 625
      let ypb = 80.0
      let yvb(v) = yb - ypb * v
      frame(x0, xp, yb, ypb, (0, 0.5, 1, 1.5, 2), top: false)
      pl(((x0, yvb(1)), (xt(9), yvb(1))), stroke: st(cpur, 1.8pt, dash: (1.6pt, 2.2pt)))
      let pts = ()
      for m in range(0, 241) {
        let t = m * 9 / 240
        let v = if t < 1.0 { 0.0 } else if t < 1.12 {
          2.03 * (t - 1.0) / 0.12
        } else if t < 1.3 {
          2.03 - 0.58 * (t - 1.12) / 0.18
        } else if t < 1.55 {
          1.45 - 0.35 * (t - 1.3) / 0.25
        } else if t < 1.8 {
          1.1 - 0.1 * (t - 1.55) / 0.25
        } else {
          1.0 + 0.055 * calc.exp(-calc.pow((t - 2.4) / 0.55, 2))
        }
        pts.push((xt(t), yvb(v)))
      }
      pl(pts, stroke: st(clgreen, 2.0pt))
      rect(735, 560, 885, 620, fill: white, stroke: st(caxis, 0.8pt), radius: 2pt)
      pl(((747, 579), (801, 579)), stroke: st(cpur, 1.8pt, dash: (1.6pt, 2.2pt)))
      draw.content(P(813, 579), anchor: "west", text(size: 9.4pt, fill: ink)[$u_("manual")$])
      ln((747, 603), (801, 603), stroke: st(clgreen, 2.0pt))
      draw.content(P(813, 603), anchor: "west", text(size: 9.4pt, fill: ink)[$u(t)$])
    } else {
      let yb = 625
      let ypb = 80.0
      let yvb(v) = yb - ypb * v
      frame(x0, xp, yb, ypb, (0, 0.5, 1, 1.5, 2), top: false)
      pl(((x0, yvb(1)), (xt(9), yvb(1))), stroke: st(cpur, 1.8pt, dash: (1.6pt, 2.2pt)))
      let pts = ()
      for m in range(0, 241) {
        let t = m * 9 / 240
        let v = 1.0 * step01(t, 1.0, 0.015)
        pts.push((xt(t), yvb(v)))
      }
      pl(pts, stroke: st(csalmon, 2.0pt))
      rect(1200, 560, 1360, 620, fill: white, stroke: st(caxis, 0.8pt), radius: 2pt)
      pl(((1212, 579), (1266, 579)), stroke: st(cpur, 1.8pt, dash: (1.6pt, 2.2pt)))
      draw.content(P(1278, 579), anchor: "west", text(size: 9.4pt, fill: ink)[$u_("manual")$])
      ln((1212, 603), (1266, 603), stroke: st(csalmon, 2.0pt))
      draw.content(P(1278, 603), anchor: "west", text(size: 9.4pt, fill: ink)[$u(t)$])
    }
  }
})
