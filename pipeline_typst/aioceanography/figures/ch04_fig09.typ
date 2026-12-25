// =====================================================================
// 图 ch04_fig09 —— 三个时刻卫星观测与模型预测的 IW 波峰位置对比
// 原图 925×443：a/b/c 三幅南海区域地图（92°E~98°E，5.5°N~15.5°N），
// 背景地形/水深以灰蓝色块示意近似，红=卫星结果，黑=模型结果
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 925
#let H = 443
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 地图面板：白色底 + 灰蓝水深色块（示意近似）
#let panel(x0, y0, x1, y1) = {
  rect(x0, y0, x1, y1, fill: rgb("#e8eef0"), stroke: 0.8pt)
  // 中央深色海盆（多层椭圆叠合模拟水深渐变）
  ell((x0 + x1) / 2, (y0 + y1) / 2, (x1 - x0) * 0.26, (y1 - y0) * 0.42, fill: rgb("#b8c8d0"), stroke: none)
  ell((x0 + x1) / 2, (y0 + y1) / 2 + 8, (x1 - x0) * 0.18, (y1 - y0) * 0.34, fill: rgb("#9fb4be"), stroke: none)
  ell((x0 + x1) / 2, (y0 + y1) / 2 + 10, (x1 - x0) * 0.11, (y1 - y0) * 0.24, fill: rgb("#7e96a4"), stroke: none)
  ell((x0 + x1) / 2, (y0 + y1) / 2 + 12, (x1 - x0) * 0.05, (y1 - y0) * 0.12, fill: rgb("#667e8e"), stroke: none)
  // 右上浅滩
  ell(x0 + (x1 - x0) * 0.82, y0 + (y1 - y0) * 0.72, (x1 - x0) * 0.12, (y1 - y0) * 0.14, fill: rgb("#dce6ea"), stroke: none)
  // 图例框
  rect(x0 + 16, y0 + 6, x0 + 150, y0 + 40, fill: white, stroke: 0.5pt)
  ln(((x0 + 22, y0 + 16), (x0 + 46, y0 + 16)), stroke: (paint: rgb("#c02020"), thickness: 1.4pt))
  txt(x0 + 50, y0 + 16, [卫星结果], size: 7pt, anchor: "west")
  ln(((x0 + 22, y0 + 30), (x0 + 46, y0 + 30)), stroke: (paint: black, thickness: 1.4pt))
  txt(x0 + 50, y0 + 30, [模型结果], size: 7pt, anchor: "west")
}
// 梁状波峰曲线（二次贝塞尔近似为若干折点）
#let crest(x0, y0, cx, cy, x1, y1, col) = {
  let pts = ()
  for i in range(9) {
    let t = i / 8
    let x = (1 - t) * (1 - t) * x0 + 2 * (1 - t) * t * cx + t * t * x1
    let y = (1 - t) * (1 - t) * y0 + 2 * (1 - t) * t * cy + t * t * y1
    pts.push((x, y))
  }
  ln(pts, stroke: (paint: col, thickness: 1.3pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三个面板位置
  let X0 = (38, 302, 566)
  let Y0 = 22
  let PW = 228
  let PH = 344
  for i in range(3) {
    panel(X0.at(i), Y0, X0.at(i) + PW, Y0 + PH)
    // 坐标轴刻度
    let lons = (92, 94, 96, 98)
    for j in range(4) {
      let v = lons.at(j)
      let x = X0.at(i) + (v - 91.4) / 7.2 * PW
      ln(((x, Y0 + PH), (x, Y0 + PH + 4)), stroke: 0.5pt)
      txt(x, Y0 + PH + 12, str(v), size: 6.5pt)
    }
    let lats = (6, 7, 8, 9, 10, 11, 12, 13, 14, 15)
    for j in range(10) {
      let v = lats.at(j)
      let y = Y0 + PH - (v - 5.5) / 10 * PH
      ln(((X0.at(i), y), (X0.at(i) + 4, y)), stroke: 0.5pt)
      txt(X0.at(i) - 3, y, str(v), size: 6.5pt, anchor: "east")
    }
    txt(X0.at(i) + PW / 2, Y0 + PH + 26, [经度（°E）], size: 7.5pt)
  }
  // 左侧纬度标题（仅第一幅）
  draw.content(P(10, Y0 + PH / 2), anchor: "center", text(size: 8pt, rotate(-90deg, reflow: true)[纬度（°N）]))

  // ===== 面板 a：波峰位于东南部 =====
  let ax = X0.at(0); let ay = Y0; let w = PW; let h = PH
  // 红（卫星）三条，黑（模型）三条，位置相近
  crest(ax + 0.67 * w, ay + 0.88 * h, ax + 0.69 * w, ay + 0.76 * h, ax + 0.68 * w, ay + 0.62 * h, rgb("#c02020"))
  crest(ax + 0.74 * w, ay + 0.88 * h, ax + 0.77 * w, ay + 0.74 * h, ax + 0.76 * w, ay + 0.58 * h, rgb("#c02020"))
  crest(ax + 0.81 * w, ay + 0.86 * h, ax + 0.84 * w, ay + 0.70 * h, ax + 0.83 * w, ay + 0.50 * h, rgb("#c02020"))
  crest(ax + 0.69 * w, ay + 0.87 * h, ax + 0.72 * w, ay + 0.70 * h, ax + 0.71 * w, ay + 0.55 * h, black)
  crest(ax + 0.77 * w, ay + 0.86 * h, ax + 0.80 * w, ay + 0.66 * h, ax + 0.79 * w, ay + 0.48 * h, black)
  crest(ax + 0.85 * w, ay + 0.82 * h, ax + 0.88 * w, ay + 0.62 * h, ax + 0.87 * w, ay + 0.42 * h, black)
  txt(ax + 0.72 * w, ay + 0.92 * h, [12.42h], size: 6pt)
  txt(ax + 0.88 * w, ay + 0.90 * h, [24.84h], size: 6pt)
  txt(ax + 12, ay + h - 10, [a], size: 10pt, weight: "bold")

  // ===== 面板 b：波峰位于中东部 =====
  let bx = X0.at(1)
  crest(bx + 0.58 * w, ay + 0.52 * h, bx + 0.62 * w, ay + 0.42 * h, bx + 0.64 * w, ay + 0.34 * h, rgb("#c02020"))
  crest(bx + 0.66 * w, ay + 0.64 * h, bx + 0.71 * w, ay + 0.46 * h, bx + 0.74 * w, ay + 0.30 * h, rgb("#c02020"))
  crest(bx + 0.75 * w, ay + 0.66 * h, bx + 0.80 * w, ay + 0.44 * h, bx + 0.82 * w, ay + 0.20 * h, rgb("#c02020"))
  crest(bx + 0.63 * w, ay + 0.60 * h, bx + 0.68 * w, ay + 0.44 * h, bx + 0.72 * w, ay + 0.28 * h, black)
  crest(bx + 0.72 * w, ay + 0.62 * h, bx + 0.77 * w, ay + 0.42 * h, bx + 0.80 * w, ay + 0.22 * h, black)
  crest(bx + 0.80 * w, ay + 0.60 * h, bx + 0.84 * w, ay + 0.40 * h, bx + 0.85 * w, ay + 0.20 * h, black)
  // 虚线（时间间隔标记）
  ln(((bx + 0.62 * w, ay + 0.55 * h), (bx + 0.62 * w, ay + 0.36 * h)), stroke: (paint: black, thickness: 0.6pt), dash: "dashed")
  txt(bx + 0.68 * w, ay + 0.74 * h, [12.42h], size: 6pt)
  txt(bx + 0.86 * w, ay + 0.74 * h, [24.84h], size: 6pt)
  txt(bx + 12, ay + h - 10, [b], size: 10pt, weight: "bold")

  // ===== 面板 c：波峰位于北部 =====
  let cx = X0.at(2)
  crest(cx + 0.30 * w, ay + 0.30 * h, cx + 0.33 * w, ay + 0.20 * h, cx + 0.36 * w, ay + 0.12 * h, rgb("#c02020"))
  crest(cx + 0.42 * w, ay + 0.28 * h, cx + 0.46 * w, ay + 0.16 * h, cx + 0.50 * w, ay + 0.08 * h, rgb("#c02020"))
  crest(cx + 0.56 * w, ay + 0.26 * h, cx + 0.60 * w, ay + 0.14 * h, cx + 0.64 * w, ay + 0.06 * h, rgb("#c02020"))
  crest(cx + 0.34 * w, ay + 0.30 * h, cx + 0.38 * w, ay + 0.18 * h, cx + 0.42 * w, ay + 0.10 * h, black)
  crest(cx + 0.46 * w, ay + 0.28 * h, cx + 0.50 * w, ay + 0.16 * h, cx + 0.54 * w, ay + 0.08 * h, black)
  crest(cx + 0.58 * w, ay + 0.26 * h, cx + 0.62 * w, ay + 0.14 * h, cx + 0.66 * w, ay + 0.06 * h, black)
  txt(cx + 0.52 * w, ay + 0.28 * h, [12.42h], size: 6pt)
  txt(cx + 0.54 * w, ay + 0.32 * h, [24.84h], size: 6pt)
  txt(cx + 12, ay + h - 10, [c], size: 10pt, weight: "bold")

  // 右侧色标（-8000 ~ 0）
  let cbx = 822; let cby0 = 16; let cby1 = 420
  for i in range(40) {
    let t = i / 39
    let col = rgb((1 - t) * 98%, (1 - t) * 98%, (1 - t) * 98%)
    let y = cby1 - t * (cby1 - cby0)
    rect(cbx, y, cbx + 22, y + (cby1 - cby0) / 39 + 1, fill: col, stroke: none)
  }
  for i in range(9) {
    let v = -i * 1000
    let y = cby0 + (cby1 - cby0) * i / 8
    ln(((cbx + 22, y), (cbx + 26, y)), stroke: 0.5pt)
    txt(cbx + 30, y, if v == 0 { "0" } else { str(v) }, size: 6.5pt, anchor: "west")
  }
})
