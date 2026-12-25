// =====================================================================
// 图 ch05_fig08 —— 两层海洋深度-纬度剖面差场（a/b 两幅）
// 原图 921×988：横轴 纬度（-50~50），纵轴 深度（m） 0~1000，
// 填色范围 -0.8~0.8，叠加 ±0.003/±0.1 等值线；右角色标
// 注：连续色场以粗网格 + 色阶函数定性重绘近似
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 921
#let H = 988
#let wcm = 12.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 色标：v ∈ [-0.8, 0.8]
#let dcol(v) = {
  let t = calc.max(-1.0, calc.min(1.0, v / 0.8))
  if t >= 0 {
    rgb((95 + 5 * t) * 1%, (100 - 80 * t) * 1%, (100 - 80 * t) * 1%)
  } else {
    let s = -t
    rgb((95 - 80 * s) * 1%, (100 - 80 * s) * 1%, (100 - 5 * s) * 1%)
  }
}

// 差场高度函数
#let field(lat, dep, panel) = {
  let d = calc.exp(-dep / 260)
  if panel == 1 {
    (-0.75 * calc.exp(-((lat - 2) / 5) * ((lat - 2) / 5)) * d
      + 0.2 * calc.exp(-((lat + 18) / 8) * ((lat + 18) / 8)) * d
      + 0.12 * calc.exp(-((lat - 35) / 12) * ((lat - 35) / 12)) * calc.exp(-dep / 600)
      - 0.08 * calc.exp(-((lat + 45) / 6) * ((lat + 45) / 6)) * calc.exp(-dep / 600))
  } else {
    (-0.65 * calc.exp(-((lat - 2) / 5) * ((lat - 2) / 5)) * calc.exp(-dep / 150)
      + 0.15 * calc.exp(-((lat - 10) / 8) * ((lat - 10) / 8)) * calc.exp(-dep / 200)
      + 0.10 * calc.exp(-((lat + 2) / 10) * ((lat + 2) / 10)) * calc.exp(-dep / 500)
      - 0.06 * calc.exp(-((lat + 45) / 10) * ((lat + 45) / 10)) * calc.exp(-dep / 700))
  }
}

#let section(y0, panel, 标签) = {
  let x0 = 228; let x1 = 838; let ph = 418
  let y1 = y0 + ph
  let nlat = 21
  let ndep = 18
  for i in range(ndep) {
    for j in range(nlat) {
      let lat = -52.5 + (j + 0.5) * 5
      let dep = (i + 0.5) / ndep * 1000
      let v = field(lat, dep, panel)
      rect(x0 + j / nlat * (x1 - x0), y0 + i / ndep * ph, x0 + (j + 1) / nlat * (x1 - x0), y0 + (i + 1) / ndep * ph, fill: dcol(v), stroke: none)
    }
  }
  // 等值线（示意）
  for lv in (-0.4, -0.2, 0, 0.2, 0.4) {
    let pts = ()
    for j in range(nlat + 1) {
      let lat = -52 + j * 5
      let dep = calc.min(970, calc.max(10, 90 + (lv + 0.8) * 280 + 16 * calc.sin(lat * 11deg) + (if panel == 2 { 120 } else { 0 })))
      pts.push((x0 + j / nlat * (x1 - x0), y0 + dep / 1000 * ph))
    }
    ln(pts, stroke: (paint: rgb("#333333"), thickness: 0.35pt))
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.8pt)
  for v in (0, 200, 400, 600, 800, 1000) {
    let y = y0 + v / 1000 * ph
    txt(x0 - 8, y, str(v), size: 9pt, anchor: "east")
  }
  draw.content(P(36, y0 + ph / 2), anchor: "center", text(size: 10pt, rotate(-90deg, reflow: true)[深度（m）]))
  for v in (-50, -40, -30, -20, -10, 0, 10, 20, 30, 40, 50) {
    let x = x0 + (v + 55) / 110 * (x1 - x0)
    ln(((x, y1), (x, y1 + 4)), stroke: 0.6pt)
    txt(x, y1 + 14, str(v), size: 9pt)
  }
  txt((x0 + x1) / 2, y1 + 36, [纬度], size: 10pt)
  txt((x0 + x1) / 2, y1 + 60, [标签], size: 11pt, weight: "bold")

  // 色标
  let cbx = 868; let cbw = 14
  for i in range(60) {
    let t = 1 - i / 59
    rect(cbx, y0 + i / 60 * ph, cbx + cbw, y0 + (i + 1) / 60 * ph + 1, fill: dcol(-0.8 + t * 1.6), stroke: none)
  }
  rect(cbx, y0, cbx + cbw, y1, fill: none, stroke: 0.6pt)
  for v in (-0.8, -0.6, -0.4, -0.2, 0, 0.2, 0.4, 0.6, 0.8) {
    let y = y1 - (v + 0.8) / 1.6 * ph
    txt(cbx + cbw + 8, y, str(v), size: 8pt, anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  section(20, 1, "a")
  section(500, 2, "b")
})
