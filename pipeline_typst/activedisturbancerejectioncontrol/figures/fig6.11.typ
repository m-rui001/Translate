// =====================================================================
// 图 6.11 —— 线性 ADRC (LADRC) 与三种非线性 ADRC (NADRC) 的阶跃响应与扰动抑制
// 原图：figures/fig6.11.png（1343×500）
// 左：y(t) 对参考阶跃的跟踪及 t=5 处扰动阶跃的抑制；右：控制器输出 u(t)。
// 曲线：LADRC（绿实线）、NADRC1（蓝点线）、NADRC2（绿点线）、NADRC3（蓝实线）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1343
#let kit = kit(1343, 500, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 500 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgray = rgb("#9a9a9a")
#let cgreen = rgb("#5dbb63")
#let cblue = rgb("#1f4e9c")
#let cgdot = rgb("#47a45a")

// 高斯凸起
#let gb(t, t0, w) = calc.exp(-calc.pow((t - t0) / w, 2))

// 左面板 y(t) 曲线（LADRC=0, NADRC1=1, NADRC2=2, NADRC3=3）
#let ycurve(kind, t) = {
  if t < 1.0 { 0.9 } else {
    let v = if kind == 2 {
      1 - calc.exp(-calc.pow(calc.max(0, (t - 1.28) / 0.5), 1.5))
    } else if kind == 0 {
      1 - calc.exp(-calc.pow(calc.max(0, (t - 1.32) / 0.3), 1.25))
    } else if kind == 1 {
      1 - calc.exp(-calc.pow(calc.max(0, (t - 1.27) / 0.19), 1.2))
    } else {
      1 - calc.exp(-calc.pow(calc.max(0, (t - 1.3) / 0.165), 1.2))
    }
    let ov = if kind == 0 { 0.039 } else if kind == 1 { 0.044 } else if kind == 3 { 0.047 } else { 0.0 }
    let tp = if kind == 0 { 1.82 } else if kind == 1 { 1.62 } else if kind == 3 { 1.66 } else { 1.9 }
    let w = if kind == 2 { 0.45 } else { 0.15 }
    v = v + ov * gb(t, tp, w)
    v = v - (if kind == 1 { 0.0008 } else { 0.0004 }) * gb(t, 2.25, 0.25)
    // 参考不变性：扰动前回到 1
    v = v + (1 - v) * calc.exp(-calc.pow((t - 2.55) / 0.45, 2)) * (if kind == 2 { 0.85 } else { 0.75 })
    // t=5 扰动阶跃后的凸起
    let db = if kind == 0 { 0.0060 } else if kind == 1 { 0.0027 } else if kind == 2 { 0.0032 } else { 0.0026 }
    let td = if kind == 0 { 5.45 } else if kind == 1 { 5.36 } else if kind == 2 { 5.38 } else { 5.35 }
    let wd = if kind == 0 { 0.6 } else { 0.24 }
    v = v + db * gb(t, td, wd) * (if t > 4.9 { 1 } else { 0 })
    v
  }
}

// 右面板 u(t) 曲线
#let ucurve(kind, t) = {
  if t < 0.32 { 1.55 } else if t < 5.0 {
    let sh = if kind == 0 { 0.04 } else if kind == 2 { -0.03 } else { 0 }
    let v = 1.0 + 0.35 * gb(t, 0.55, 0.2) - 0.72 * gb(t, 1.35 + sh, 0.27) + 0.085 * gb(t, 2.12 + sh, 0.24)
    if kind == 2 { v = v + 0.06 * gb(t, 2.1, 0.3) }
    v
  } else {
    let sh = if kind == 0 { 0.02 } else if kind == 2 { 0.02 } else { 0 }
    let v = 0.5 - 0.22 * gb(t, 5.17 + sh, 0.075) + 0.03 * gb(t, 5.62, 0.22)
    if kind == 0 { v = v + 0.05 * gb(t, 5.4, 0.2) }
    v
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 500), fill: white, stroke: none)

  // ================= 左面板：y(t) =================
  let x0 = 77
  let xp = 56.5
  let xt(t) = x0 + xp * t
  let y0 = 175
  let yp = 9100.0
  let yv(v) = y0 - (v - 1) * yp
  ln((x0, 8), (x0, 447), stroke: st(caxis, 0.9pt))
  ln((x0, 447), (xt(10.7), 447), stroke: st(caxis, 0.9pt))
  for t in (0, 2, 4, 6, 8) {
    ln((xt(t), 447), (xt(t), 455), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), 472), text(size: 10pt, fill: ink, str(t)))
  }
  for k in range(6) {
    let val = 0.97 + 0.01 * k
    let yy = yv(val)
    ln((x0, yy), (x0 - 9, yy), stroke: st(caxis, 0.9pt))
    let lab = if k == 0 or k == 2 or k == 4 or k == 5 { ("0.97", "0.98", "0.99", "1", "1.01", "1.02").at(k) } else { "" }
    if lab != "" { draw.content(P(x0 - 14, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab)) }
  }
  txt(355, 490, [时间（s）], size: 10pt)
  // 参考 r(t)：灰色虚线
  pl(((x0, yv(1.0)), (xt(10.7), yv(1.0))), stroke: st(cgray, 1.6pt, dash: (4pt, 3pt)))
  // 四条曲线（绘制顺序：LADRC, NADRC2, NADRC1, NADRC3）
  let kinds = (0, 2, 1, 3)
  let kcol = (cgreen, cgdot, cblue, cblue)
  let kdash = (none, (1.4pt, 1.5pt), (1.4pt, 1.5pt), none)
  for idx in range(kinds.len()) {
    let kind = kinds.at(idx)
    let pts = ()
    for m in range(0, 281) {
      let t = 0.8 + m * 9.9 / 280
      pts.push((xt(t), yv(ycurve(kind, t))))
    }
    pl(pts, stroke: st(kcol.at(idx), 1.9pt, dash: kdash.at(idx)))
  }
  // 扰动标注
  draw.content(P(430, 62), text(size: 9.5pt, fill: cgray)[扰动阶跃])
  arr((490, 82), (462, 162), col: cgray, t: 0.8pt, scale: 0.38)
  // 图例（右侧中部）
  pl(((422, 282), (476, 282)), stroke: st(cgray, 1.6pt, dash: (4pt, 3pt)))
  draw.content(P(486, 282), anchor: "west", text(size: 9.2pt, fill: ink)[参考 $r(t)$])
  ln((422, 317), (476, 317), stroke: st(cgreen, 1.9pt))
  draw.content(P(486, 317), anchor: "west", text(size: 9.2pt, fill: ink)[$y(t)$, LADRC])
  ln((422, 352), (476, 352), stroke: st(cblue, 1.9pt, dash: (1.4pt, 1.5pt)))
  draw.content(P(486, 352), anchor: "west", text(size: 9.2pt, fill: ink)[$y(t)$, NADRC#sub[1]])
  ln((422, 387), (476, 387), stroke: st(cgdot, 1.9pt, dash: (1.4pt, 1.5pt)))
  draw.content(P(486, 387), anchor: "west", text(size: 9.2pt, fill: ink)[$y(t)$, NADRC#sub[2]])
  ln((422, 422), (476, 422), stroke: st(cblue, 1.9pt))
  draw.content(P(486, 422), anchor: "west", text(size: 9.2pt, fill: ink)[$y(t)$, NADRC#sub[3]])

  // ================= 右面板：u(t) =================
  let xr = 778
  let xtr(t) = xr + xp * t
  let yr0 = 415
  let ypr = 230.0
  let yvr(v) = yr0 - ypr * v
  ln((xr, 8), (xr, 415), stroke: st(caxis, 0.9pt))
  ln((xr, 415), (xtr(10.7), 415), stroke: st(caxis, 0.9pt))
  for t in (0, 2, 4, 6, 8) {
    ln((xtr(t), 415), (xtr(t), 423), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(t), 440), text(size: 10pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.5").enumerate() {
    let yy = yvr(1 - 0.5 * k)
    ln((xr, yy), (xr - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 14, yy + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(1050, 465, [时间（s）], size: 10pt)
  for idx in range(kinds.len()) {
    let kind = kinds.at(idx)
    let pts = ()
    for m in range(0, 281) {
      let t = 0.05 + m * 10.65 / 280
      pts.push((xtr(t), yvr(ucurve(kind, t))))
    }
    pl(pts, stroke: st(kcol.at(idx), 1.9pt, dash: kdash.at(idx)))
  }
  draw.content(P(950, 95), text(size: 9.0pt, fill: cgray)[扰动阶跃])
  arr((905, 105), (890, 152), col: cgray, t: 0.8pt, scale: 0.38)
  // 图例（右上）
  ln((1030, 42), (1095, 42), stroke: st(cgreen, 1.9pt))
  draw.content(P(1105, 42), anchor: "west", text(size: 8.8pt, fill: ink)[$u(t)$, LADRC])
  ln((1030, 74), (1095, 74), stroke: st(cblue, 1.9pt, dash: (1.4pt, 1.5pt)))
  draw.content(P(1105, 74), anchor: "west", text(size: 8.8pt, fill: ink)[$u(t)$, NADRC#sub[1]])
  ln((1030, 106), (1095, 106), stroke: st(cgdot, 1.9pt, dash: (1.4pt, 1.5pt)))
  draw.content(P(1105, 106), anchor: "west", text(size: 8.8pt, fill: ink)[$u(t)$, NADRC#sub[2]])
  ln((1030, 138), (1095, 138), stroke: st(cblue, 1.9pt))
  draw.content(P(1105, 138), anchor: "west", text(size: 8.8pt, fill: ink)[$u(t)$, NADRC#sub[3]])
})
