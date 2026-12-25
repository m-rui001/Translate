// =====================================================================
// 图 ch05_fig07 —— 两层海洋深度-纬度剖面的异常场（a/b 两幅）
// 原图 921×993：横轴 纬度（-50~50），纵轴 深度（m） 0~1000，
// 填色为异常值（-3~3，蓝-白-红），叠加等值线；右角色标
// 注：连续色场按原图分布以粗网格 + 色阶函数定性重绘，等值线为示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 921
#let H = 993
#let wcm = 12.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 发散色标：v ∈ [-3,3]（蓝→白→红）
#let dcol(v) = {
  let t = calc.max(-1.0, calc.min(1.0, v / 3.0))
  if t >= 0 {
    // 白 → 深红
    rgb((95 + 5 * t) * 1%, (100 - 80 * t) * 1%, (100 - 80 * t) * 1%)
  } else {
    let s = -t
    // 白 → 深蓝
    rgb((95 - 80 * s) * 1%, (100 - 80 * s) * 1%, (100 - 5 * s) * 1%)
  }
}

// 高度场近似函数：南纬暖、赤道附近强冷暖对、深层衰减
#let field(lat, dep, panel) = {
  let s = calc.sin(lat * 4deg)
  let d = calc.exp(-dep / 380)
  if panel == 1 {
    // 表层赤道南北 1 对强中心 + 南纬负异常
    let core = (3.0 * calc.exp(-((lat + 1) / 6) * ((lat + 1) / 6)) * d
      - 3.2 * calc.exp(-((lat - 10) / 7) * ((lat - 10) / 7)) * d
      + 0.7 * calc.exp(-((lat - 40) / 10) * ((lat - 40) / 10)) * calc.exp(-dep / 650)
      - 0.6 * calc.exp(-((lat + 48) / 10) * ((lat + 48) / 10)) * calc.exp(-dep / 500)
      - 0.35 * s * calc.exp(-dep / 900))
    core
  } else {
    let core = (2.2 * calc.exp(-((lat + 2) / 5) * ((lat + 2) / 5)) * calc.exp(-dep / 220)
      - 2.8 * calc.exp(-((lat - 8) / 6) * ((lat - 8) / 6)) * calc.exp(-dep / 180)
      + 0.6 * calc.exp(-((lat - 42) / 14) * ((lat - 42) / 14)) * calc.exp(-dep / 800)
      - 0.5 * calc.exp(-((lat + 48) / 8) * ((lat + 48) / 8)) * calc.exp(-dep / 500)
      + 0.3 * s * calc.exp(-dep / 1000))
    core
  }
}

// 绘制一幅剖面面板
#let section(y0, panel, 标签) = {
  let x0 = 228; let x1 = 838; let ph = 420
  let y1 = y0 + ph
  // 色块网格（lat 步长 5°，depth 步长 56m）
  let nlat = 21
  let ndep = 18
  for i in range(ndep) {
    for j in range(nlat) {
      let lat = -52.5 + (j + 0.5) * 5
      let dep = (i + 0.5) / ndep * 1000
      let v = field(lat, dep, panel)
      let cx0 = x0 + j / nlat * (x1 - x0)
      let cx1 = x0 + (j + 1) / nlat * (x1 - x0)
      let cy0 = y0 + i / ndep * ph
      let cy1 = y0 + (i + 1) / ndep * ph
      rect(cx0, cy0, cx1, cy1, fill: dcol(v), stroke: none)
    }
  }
  // 等值线（若干层：0, ±0.5, ±1, ±2 的等值近似用平缓曲线示意）
  for lv in (-2, -1, -0.5, 0, 0.5, 1, 2) {
    let pts = ()
    for j in range(nlat + 1) {
      let lat = -52 + j * 5
      // 找到场值最接近该等值线的深度，近似深度映射
      let dep = calc.min(980, calc.max(8, 60 + (lv + 3) * 80 + (if panel == 2 { 90 } else { 0 }) + 14 * calc.sin(lat * 9deg)))
      pts.push((x0 + j / nlat * (x1 - x0), y0 + dep / 1000 * ph))
    }
    ln(pts, stroke: (paint: rgb("#333333"), thickness: 0.35pt))
  }
  // 坐标轴
  rect(x0, y0, x1, y1, fill: none, stroke: 0.8pt)
  for v in (0, 200, 400, 600, 800, 1000) {
    let y = y0 + v / 1000 * ph
    txt(x0 - 8, y, str(v), size: 9pt, anchor: "east")
    ln(((x0 - 4, y), (x0, y)), stroke: 0.6pt)
  }
  draw.content(P(36, y0 + ph / 2), anchor: "center", text(size: 10pt, rotate(-90deg, reflow: true)[深度（m）]))
  for v in (-50, -40, -30, -20, -10, 0, 10, 20, 30, 40, 50) {
    let x = x0 + (v + 55) / 110 * (x1 - x0)
    ln(((x, y1), (x, y1 + 4)), stroke: 0.6pt)
    txt(x, y1 + 14, str(v), size: 9pt)
  }
  txt((x0 + x1) / 2, y1 + 36, [纬度], size: 10pt)
  txt((x0 + x1) / 2, y1 + 62, [标签], size: 11pt, weight: "bold")

  // 右侧色标
  let cbx = 868; let cbw = 14
  for i in range(60) {
    let t = 1 - i / 59
    let v = -3 + t * 6
    let yy0 = y0 + i / 60 * ph
    rect(cbx, yy0, cbx + cbw, yy0 + ph / 60 + 1, fill: dcol(v), stroke: none)
  }
  rect(cbx, y0, cbx + cbw, y1, fill: none, stroke: 0.6pt)
  for v in (-3, -2, -1, 0, 1, 2, 3) {
    let y = y1 - (v + 3) / 6 * ph
    ln(((cbx + cbw, y), (cbx + cbw + 4, y)), stroke: 0.6pt)
    txt(cbx + cbw + 8, y, str(v), size: 8.5pt, anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  section(24, 1, "a")
  section(500, 2, "b")
})
