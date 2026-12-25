// =====================================================================
// 图 ch14_fig06 —— 潮滩 DEM 空间分布图
// 原图 609×636：经度 50′~121°E~30′，纬度 33°N~36°N，灰白底图为潮滩范围，
// 边缘以蓝-绿-黄高程填色（-2~2 m），右角色标 高程/m
// 注：潮滩轮廓与高程填色为定性近似重绘（矢量轮廓 + 渐变描边）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 609
#let H = 636
#let wcm = 11.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 高程色：v ∈ [-2, 2]（深蓝 → 青 → 绿 → 黄）
#let elev-col(v) = {
  let t = calc.max(-1.0, calc.min(1.0, v / 2))
  if t < 0 {
    let s = -t
    rgb(int(calc.round(60 - 40 * (1 - s))), int(calc.round(140 - 40 * (1 - s))), int(calc.round(200 - 100 * (1 - s))))
  } else {
    rgb(int(calc.round(60 + 190 * t)), int(calc.round(150 + 50 * t)), int(calc.round(90 - 80 * t)))
  }
}

// 不规则区域轮廓（以椭圆/多边形叠加近似）
#let blob(cx, cy, rx, ry, seed, fillc: rgb("#f4f4f4")) = {
  let pts = ()
  for i in range(24) {
    let ang = i * 15deg
    let r = 1 + 0.16 * calc.sin(ang * 3 + seed * 1.3deg) + 0.1 * calc.sin(ang * 5 + seed * 1deg)
    pts.push((cx + rx * r * calc.cos(ang), cy + ry * r * calc.sin(ang)))
  }
  poly(pts, fill: fillc, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 绘图区
  let x0 = 34; let x1 = 536; let y0 = 8; let y1 = 604
  rect(x0, y0, x1, y1, fill: white, stroke: 0.6pt)
  // 网格
  for i in range(4) {
    let x = x0 + (i + 1) * (x1 - x0) / 4
    ln(((x, y0), (x, y1)), stroke: (paint: rgb("#d8d8d8"), thickness: 0.4pt))
  }
  for i in range(4) {
    let y = y0 + (i + 1) * (y1 - y0) / 4
    ln(((x0, y), (x1, y)), stroke: (paint: rgb("#d8d8d8"), thickness: 0.4pt))
  }
  // 坐标刻度
  txt(x0 + 20, y1 + 14, [50′], size: 7.5pt)
  txt(x0 + 150, y1 + 14, [121°E], size: 8pt)
  txt(x0 + 300, y1 + 14, [10′], size: 7.5pt)
  txt(x0 + 400, y1 + 14, [20′], size: 7.5pt)
  txt(x0 + 470, y1 + 14, [30′], size: 7.5pt)
  txt(x0 - 6, y0 + 70, [24′], size: 7.5pt, anchor: "east")
  txt(x0 - 6, y0 + 190, [12′], size: 7.5pt, anchor: "east")
  txt(x0 - 6, y0 + 300, [33°N], size: 8pt, anchor: "east")
  txt(x0 - 6, y0 + 420, [48′], size: 7.5pt, anchor: "east")
  txt(x0 - 6, y0 + 530, [36°], size: 7.5pt, anchor: "east")

  // 潮滩主体（北/中/南三大片 + 若干小岛）
  // 西部狭长岸线带（上左到中下）
  let coast = ((34, 20), (90, 60), (118, 150), (150, 290), (196, 420), (240, 450), (270, 500), (300, 520), (300, 580), (270, 560), (232, 470), (190, 430), (140, 290), (112, 150), (84, 64), (34, 28))
  // 岸线带：蓝色外缘 + 绿色内缘 + 黄色细带
  poly(coast, fill: rgb("#f2f2f2"), stroke: none)
  ln(coast, stroke: (paint: elev-col(-1.4), thickness: 2.2pt))
  // 主潮滩（中北部）：多个 blob 叠合
  // 三大片潮滩轮廓
  // 用灰白填充并描边：外圈蓝，中层绿，局部黄
  for cc in ((250, 190, 52, 88, 1), (268, 320, 62, 96, 2), (262, 470, 60, 78, 3)) {
    blob(cc.at(0), cc.at(1), cc.at(2), cc.at(3), cc.at(4), fillc: rgb("#f6f6f6"))
    // 用 ln 重描边（blob 内已填充）
  }
  // 内部绿色/黄色高程块（rgb 亮色）
  for b in ((244, 150, 18, 22), (258, 250, 16, 18), (280, 380, 20, 22), (250, 470, 16, 16)) {
    ell(b.at(0), b.at(1), b.at(2), b.at(3), fill: elev-col(0.6), stroke: none)
  }
  for b in ((240, 148, 7, 8), (282, 384, 7, 8), (252, 472, 6, 6)) {
    ell(b.at(0), b.at(1), b.at(2), b.at(3), fill: elev-col(1.4), stroke: none)
  }
  // 东侧条状潮滩（数条长条）
  let bars = (
    ((330, 260), (420, 300), (440, 330), (350, 300)),
    ((330, 380), (430, 420), (430, 450), (330, 410)),
    ((310, 470), (400, 510), (400, 540), (310, 500)),
  )
  for b in bars {
    poly(b, fill: rgb("#f4f4f4"), stroke: (paint: elev-col(-1.5), thickness: 1.8pt))
  }
  // 散布小潮滩（东部小岛）
  for s in ((350, 60), (420, 90), (460, 150), (480, 230), (500, 320), (470, 420), (440, 500), (390, 560), (340, 530), (290, 560)) {
    ell(s.at(0), s.at(1), 12, 8, fill: rgb("#f4f4f4"), stroke: (paint: elev-col(-1.0), thickness: 1.4pt))
  }

  // 右侧色标
  let cbx = 548; let cbw = 12
  for i in range(60) {
    let t = 1 - i / 59
    let v = -2 + t * 4
    rect(cbx, y0 + i / 60 * (y1 - y0), cbx + cbw, y0 + (i + 1) / 60 * (y1 - y0) + 1, fill: elev-col(v), stroke: none)
  }
  rect(cbx, y0, cbx + cbw, y1, fill: none, stroke: 0.6pt)
  for v in (-2, -1.5, -1, -0.5, 0, 0.5, 1, 1.5, 2) {
    let y = y1 - (v + 2) / 4 * (y1 - y0)
    ln(((cbx + cbw, y), (cbx + cbw + 4, y)), stroke: 0.6pt)
    txt(cbx + cbw + 6, y, if v == 0 { "0" } else { str(v) }, size: 7.5pt, anchor: "west")
  }
  draw.content(P(596, (y0 + y1) / 2), anchor: "center", text(size: 10pt, rotate(-90deg, reflow: true)[高程/m]))
})
