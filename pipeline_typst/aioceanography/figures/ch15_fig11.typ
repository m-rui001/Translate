// =====================================================================
// 图 ch15_fig11 —— SSENet 绝对误差与真实船长/船宽关系（a/b）
// 原图 924×401：a 长度（横轴 50~400，纵轴 0~50 m）；b 宽度（横轴 10~60，纵轴 0~20 m）
// 蓝点散点 + 线性拟合线 + 置信带；散点按原图分布以确定性采样近似重绘
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 401
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#3a66b0")
#let rnd(state) = calc.rem(state * 1103515245 + 12345, 2147483648)

// 散点面板
#let panel(x0, y0, pw, ph, title, x标签, y标签, xmin, xmax, ymin, ymax, xt, yt, slope, intercept, kind, sub) = {
  let gx0 = x0 + 44; let gx1 = x0 + pw - 10; let gy0 = y0 + 28; let gy1 = y0 + ph - 34
  rect(gx0, gy0, gx1, gy1, fill: white, stroke: 0.6pt)
  // 网格与刻度
  let nx = calc.round((xmax - xmin) / xt)
  for i in range(int(calc.round(nx)) + 1) {
    let v = xmin + i * xt
    let x = gx0 + (v - xmin) / (xmax - xmin) * (gx1 - gx0)
    ln(((x, gy0), (x, gy1)), stroke: (paint: rgb("#e8e8e8"), thickness: 0.5pt))
    txt(x, gy1 + 12, str(calc.round(v)), size: 7pt)
  }
  let ny = calc.round((ymax - ymin) / yt)
  for i in range(int(calc.round(ny)) + 1) {
    let v = ymin + i * yt
    let y = gy1 - (v - ymin) / (ymax - ymin) * (gy1 - gy0)
    ln(((gx0, y), (gx1, y)), stroke: (paint: rgb("#e8e8e8"), thickness: 0.5pt))
    txt(gx0 - 4, y, if v == 0 { "0.0" } else { str(calc.round(v)) + ".0" }, size: 7pt, anchor: "east")
  }
  txt((gx0 + gx1) / 2, gy1 + 28, x标签, size: 9pt, weight: "bold")
  draw.content(P(x0 + 14, (gy0 + gy1) / 2), anchor: "center", text(size: 9pt, weight: "bold", rotate(-90deg, reflow: true)[y标签]))
  // 标题与图例点
  txt(x0 + pw * 0.36, gy0 + 12, title, size: 11pt, weight: "bold")
  circ(x0 + pw * 0.52, gy0 + 10, 3.2, fill: blue, stroke: none)
  txt(x0 + pw * 0.54, gy0 + 10, title, size: 9pt, anchor: "west")
  // 拟合线 + 置信带
  let px(v) = gx0 + (v - xmin) / (xmax - xmin) * (gx1 - gx0)
  let py(v) = gy1 - (v - ymin) / (ymax - ymin) * (gy1 - gy0)
  let fx0 = xmin + xt; let fx1 = xmax - 4
  for j in range(6) {
    let s = (j - 2.5) / 2.5
    let pts = ()
    for i in range(8) {
      let v = fx0 + i / 7 * (fx1 - fx0)
      pts.push((px(v), py(slope * v + intercept + s * (if kind == 0 { 3.2 } else { 0.8 }) * (0.2 + 0.8 * i / 7))))
    }
    ln(pts, stroke: (paint: rgb("#c8d8f0"), thickness: 2.0pt))
  }
  ln(((px(fx0), py(slope * fx0 + intercept)), (px(fx1), py(slope * fx1 + intercept))), stroke: (paint: blue, thickness: 1.0pt))

  // 散点
  for i in range(560) {
    let r1 = rnd(i * 7 + 3 + kind * 131)
    let r2 = rnd(r1 + 11)
    let r3 = rnd(r2 + 5)
    let t = calc.rem(r1, 1000) / 1000
    let xv = if kind == 0 { xmin + 8 + (xmax - xmin - 20) * (0.25 + 0.75 * t * t) } else { xmin + 1 + (xmax - xmin - 4) * t }
    // 误差随尺寸/速度变化：多数低误差，少量离群高误差
    let out = calc.rem(r2, 100) / 100
    let ev = (if kind == 0 { 3 + 4 * t } else { 1 + 1.5 * t }) + out * out * (if kind == 0 { 26 } else { 14 }) * (0.3 + 0.7 * t)
    if calc.rem(r3, 100) < 55 { ev = ev * 0.45 }
    if ev > ymax - 1 { ev = ymax - 1 }
    circ(px(xv), py(ev), 2.6, fill: blue, stroke: none)
  }
  txt(x0 + pw / 2, gy1 + 48, sub, size: 9pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  panel(14, 6, 444, 380, "长度", "真实长度（m）", "绝对误差（m）", 50, 420, 0, 50, 50, 10, 0.006, 7.0, 0, "a")
  panel(470, 6, 444, 380, "宽度", "真实宽度（m）", "绝对误差（m）", 5, 65, 0, 22.5, 10, 5, 0.045, 0.8, 1, "b")
})
