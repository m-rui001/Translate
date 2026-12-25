// =====================================================================
// 图 11.8 —— 降压变换器对象的 Bode 图（幅频与相频）
// 原图：figures/fig11.8.png（1380×560）
// 左：|P(jω)| (dB)；右：∠P(jω) (deg)。
// 绿实线：Base load；绿点线：Full load；橙虚线：b0/(jω)^2 近似；
// 橙圈标出 ω_X 处 0 dB 点（b0 ≈ ω_X^2）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1380
#let kit = kit(1380, 560, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 560 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgrid = rgb("#d0d0d0")
#let cgreen = rgb("#4caf50")
#let corange = rgb("#f08a5d")
#let cgray = rgb("#7a7a7a")

// 幅频特性（dB）：二阶谐振 + 零点 + 高频极点
#let mag(w) = {
  let v = 20.0 - 10 * calc.log(1 + calc.pow(w / 2.9e4, 2), base: 10) + 10 * calc.log(1 + calc.pow(w / 2.3e5, 2), base: 10) - 10 * calc.log(1 + calc.pow(w / 1.1e6, 2), base: 10)
  v
}
#let phase(w) = -90 * (1 + calc.tanh(1.4 * (calc.log(w, base: 10) - 5)))

#context canvas({
  draw.rect(P(0, 0), P(W, 560), fill: white, stroke: none)

  // ================= 左：幅频 =================
  let x0 = 68
  let xp = 184.0
  let xt(w) = x0 + xp * (calc.log(w, base: 10) - 3)
  let y0 = 200
  let yp = 5.5
  let yv(v) = y0 - yp * v
  // 网格
  for d in (3, 4, 5, 6) {
    ln((xt(calc.pow(10, d)), 88), (xt(calc.pow(10, d)), 422), stroke: st(cgrid, 0.6pt))
  }
  for v in (20, 0, -20, -40) {
    ln((x0, yv(v)), (xt(1e6), yv(v)), stroke: st(cgrid, 0.6pt))
  }
  ln((x0, 88), (x0, 422), stroke: st(caxis, 0.9pt))
  ln((x0, 422), (xt(1e6), 422), stroke: st(caxis, 0.9pt))
  for (d, lab) in ((3, [$10^3$]), (4, [$10^4$]), (5, [$10^5$]), (6, [$10^6$])) {
    let xx = xt(calc.pow(10, d))
    ln((xx, 422), (xx, 430), stroke: st(caxis, 0.9pt))
    draw.content(P(xx, 448), text(size: 10pt, fill: ink)[#lab])
  }
  for (v, lab) in ((20, "20"), (0, "0"), (-20, "-20"), (-40, "-40")) {
    ln((x0, yv(v)), (x0 - 8, yv(v)), stroke: st(caxis, 0.9pt))
    draw.content(P(x0 - 13, yv(v) + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(330, 28, [$|P(j omega)|$ (dB)], size: 10.5pt)
  txt(345, 508, [$omega$ (rad/s)], size: 10.5pt)
  // 橙虚线：b0/(jω)^2 近似（ω_X = 1.4e5 处 0 dB）
  let wX = 1.4e5
  pl(((xt(4e4), yv(40 * calc.log(wX / 4e4, base: 10))), (xt(1e6), yv(40 * calc.log(wX / 1e6, base: 10)))), stroke: st(corange, 2.4pt, dash: (8pt, 5pt)))
  // 绿实线：Base load
  let base = ()
  let full = ()
  for m in range(0, 121) {
    let lw = 3 + m * 3 / 120
    let w = calc.pow(10, lw)
    base.push((xt(w), yv(mag(w))))
    full.push((xt(w), yv(mag(w) - 1.2 + 1.7 * (1 - calc.exp(-calc.pow((lw - 3) / 1.1, 2))))))
  }
  pl(base, stroke: st(cgreen, 2.2pt))
  pl(full, stroke: st(cgreen, 2.0pt, dash: (2pt, 2.4pt)))
  // ω_X 圆圈标记
  draw.circle(P(xt(wX), yv(0)), radius: 8 * u, fill: none, stroke: st(corange, 2.2pt))
  // 注释
  draw.content(P(532, 113), anchor: "west", text(size: 11pt, fill: cgray)[$b_0 approx omega_X^2$])
  arr((525, 132), (472, 178), col: cgray, t: 0.7pt, scale: 0.34)
  // 图例
  ln((110, 282), (178, 282), stroke: st(cgreen, 2.2pt))
  draw.content(P(188, 282), anchor: "west", text(size: 10.5pt, fill: ink)[基本负载])
  ln((110, 319), (178, 319), stroke: st(cgreen, 2.0pt, dash: (2pt, 2.4pt)))
  draw.content(P(188, 319), anchor: "west", text(size: 10.5pt, fill: ink)[满载])
  pl(((110, 356), (178, 356)), stroke: st(corange, 2.4pt, dash: (8pt, 5pt)))
  draw.content(P(188, 356), anchor: "west", text(size: 10.5pt, fill: ink)[$b_0 slash (j omega)^2$ 近似])

  // ================= 右：相频 =================
  let xr = 735
  let xpr = 185.0
  let xtr(w) = xr + xpr * (calc.log(w, base: 10) - 3)
  let yr0 = 80
  let ypr = 1.817
  let yrv(v) = yr0 - ypr * v
  for d in (3, 4, 5, 6) {
    ln((xtr(calc.pow(10, d)), 80), (xtr(calc.pow(10, d)), 422), stroke: st(cgrid, 0.6pt))
  }
  for v in (0, -90, -180) {
    ln((xr, yrv(v)), (xtr(1e6), yrv(v)), stroke: st(cgrid, 0.6pt))
  }
  ln((xr, 80), (xr, 422), stroke: st(caxis, 0.9pt))
  ln((xr, 422), (xtr(1e6), 422), stroke: st(caxis, 0.9pt))
  for (d, lab) in ((3, [$10^3$]), (4, [$10^4$]), (5, [$10^5$]), (6, [$10^6$])) {
    let xx = xtr(calc.pow(10, d))
    ln((xx, 422), (xx, 430), stroke: st(caxis, 0.9pt))
    draw.content(P(xx, 448), text(size: 10pt, fill: ink)[#lab])
  }
  for (v, lab) in ((0, "0"), (-90, "-90"), (-180, "-180")) {
    ln((xr, yrv(v)), (xr - 8, yrv(v)), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 13, yrv(v) + 1), anchor: "east", text(size: 10pt, fill: ink, lab))
  }
  txt(1010, 28, [$angle P(j omega)$ (deg)], size: 10.5pt)
  txt(1010, 508, [$omega$ (rad/s)], size: 10.5pt)
  // 相频曲线（绿实线与绿点线几乎重合）
  let pb = ()
  let pf = ()
  for m in range(0, 121) {
    let lw = 3 + m * 3 / 120
    let w = calc.pow(10, lw)
    pb.push((xtr(w), yrv(phase(w))))
    pf.push((xtr(w), yrv(phase(w) + 0.8 * calc.exp(-calc.pow((lw - 5) / 0.6, 2)))))
  }
  pl(pb, stroke: st(cgreen, 2.2pt))
  pl(pf, stroke: st(cgreen, 2.0pt, dash: (2pt, 2.4pt)))
  // 图例
  ln((808, 326), (876, 326), stroke: st(cgreen, 2.2pt))
  draw.content(P(886, 326), anchor: "west", text(size: 10.5pt, fill: ink)[基本负载])
  ln((808, 363), (876, 363), stroke: st(cgreen, 2.0pt, dash: (2pt, 2.4pt)))
  draw.content(P(886, 363), anchor: "west", text(size: 10.5pt, fill: ink)[满载])
})
