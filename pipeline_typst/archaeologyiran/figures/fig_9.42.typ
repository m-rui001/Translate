// =====================================================================
// 图 9.42 —— 陶器口沿/腹部剖面与纹饰图（SIS 编号）
// 原图：figures/fig_9.42.jpg（1041×484）
// 四列陶器残片剖面：左半为器形轮廓、右半为带黑色彩绘纹饰的剖面；
// 每件下方标注 SIS 编号；底部 0–10 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 484
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let thin = (paint: ink, thickness: 0.6pt)
#let lw = (paint: ink, thickness: 1.2pt)

// 绘制一件陶片：cx 中线，y 口沿，w 半宽，h 高；kind = bowl/jar 等；纹饰类型
#let piece(cx, y, w, h, kind: "碗", deco: "带", label: "") = {
  // 左半轮廓
  if kind == "碗" {
    draw.line(P(cx - w, y), P(cx - w * 0.9, y + h * 0.45), P(cx - w * 0.4, y + h), stroke: lw)
    draw.line(P(cx + w, y), P(cx + w * 0.9, y + h * 0.45), P(cx + w * 0.4, y + h), stroke: lw)
  } else if kind == "罐" {
    draw.line(P(cx - w * 0.55, y), P(cx - w * 0.8, y + h * 0.25), P(cx - w, y + h * 0.6), P(cx - w * 0.7, y + h), stroke: lw)
    draw.line(P(cx + w * 0.55, y), P(cx + w * 0.8, y + h * 0.25), P(cx + w, y + h * 0.6), P(cx + w * 0.7, y + h), stroke: lw)
  } else {
    draw.line(P(cx - w * 0.9, y), P(cx - w, y + h * 0.4), P(cx - w * 0.8, y + h), stroke: lw)
    draw.line(P(cx + w * 0.9, y), P(cx + w, y + h * 0.4), P(cx + w * 0.8, y + h), stroke: lw)
  }
  // 中线（断口）
  draw.line(P(cx, y), P(cx, y + h), stroke: (paint: ink, thickness: 0.5pt, dash: (4pt, 3pt)))
  // 右半彩绘
  if deco == "带" {
    draw.line(P(cx, y + h * 0.12), P(cx + w * 0.88, y + h * 0.12), stroke: (paint: ink, thickness: 3pt))
    draw.line(P(cx, y + h * 0.3), P(cx + w * 0.95, y + h * 0.3), stroke: (paint: ink, thickness: 2pt))
  } else if deco == "锯齿" {
    for i in range(3) { let x = cx + w * (0.2 + i * 0.25); draw.line(P(x - w * 0.12, y + h * 0.42), P(x, y + h * 0.15), P(x + w * 0.12, y + h * 0.42), stroke: lw) }
    draw.line(P(cx, y + h * 0.05), P(cx + w * 0.95, y + h * 0.05), stroke: (paint: ink, thickness: 3pt))
  } else if deco == "排线" {
    draw.line(P(cx + w * 0.15, y + h * 0.12), P(cx + w * 0.9, y + h * 0.12), P(cx + w * 0.9, y + h * 0.75), P(cx + w * 0.15, y + h * 0.75), close: true, fill: ink, stroke: none)
    for i in range(3) { draw.line(P(cx + w * (0.25 + i * 0.2), y + h * 0.16), P(cx + w * (0.3 + i * 0.2), y + h * 0.7), stroke: (paint: white, thickness: 1.4pt)) }
  } else if deco == "arg" {
    draw.line(P(cx + w * 0.1, y + h * 0.18), P(cx + w * 0.9, y + h * 0.18), stroke: (paint: ink, thickness: 3pt))
    for i in range(3) { let x = cx + w * (0.25 + i * 0.24); draw.line(P(x, y + h * 0.25), P(x + w * 0.1, y + h * 0.5), P(x, y + h * 0.72), P(x - w * 0.1, y + h * 0.5), close: true, stroke: lw) }
  } else if deco == "diag" {
    for i in range(3) { draw.line(P(cx + w * (0.18 + i * 0.22), y + h * 0.2), P(cx + w * (0.38 + i * 0.22), y + h * 0.7), stroke: (paint: ink, thickness: 4pt)) }
  }
  if label != "" { draw.content(P(cx, y + h + 18), text(size: 8.4pt)[#label], anchor: "center") }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 第一列 =================
  piece(110, 24, 100, 42, kind: "碗", deco: "带", label: "SIS64")
  piece(110, 96, 104, 66, kind: "碗", deco: "排线", label: "SIS16")
  piece(110, 204, 108, 68, kind: "碗", deco: "arg", label: "SIS14")
  piece(110, 300, 108, 72, kind: "碗", deco: "带", label: "SIS11")
  piece(100, 396, 96, 76, kind: "碗", deco: "带", label: "SIS72")

  // ================= 第二列 =================
  piece(370, 16, 54, 34, kind: "罐", deco: "锯齿", label: "SIS85")
  piece(370, 92, 56, 58, kind: "罐", deco: "锯齿", label: "SIS82")
  piece(380, 180, 66, 66, kind: "罐", deco: "带", label: "SIS84")
  piece(380, 274, 74, 76, kind: "罐", deco: "排线", label: "SIS15")

  // ================= 第三列 =================
  // SIS09 大型罐（左上）
  draw.line(P(500, 8), P(480, 14), P(472, 48), P(480, 120), P(500, 236), P(520, 250), stroke: lw)
  draw.line(P(640, 8), P(660, 4), P(680, 12), P(690, 22), P(680, 130), P(640, 178), P(610, 250), stroke: lw)
  // 彩绘纹（几何方格/三角）
  for i in range(4) { draw.line(P(520 + i * 26, 30), P(530 + i * 26, 70), P(540 + i * 26, 30), stroke: lw) }
  for i in range(3) { for j in range(3) { draw.rect(P(530 + i * 28, 80 + j * 24), P(550 + i * 28, 96 + j * 24), stroke: lw) } }
  draw.line(P(520, 168), P(650, 168), stroke: (paint: ink, thickness: 4pt))
  for i in range(4) { draw.line(P(530 + i * 24, 180), P(542 + i * 24, 210), P(554 + i * 24, 180), stroke: lw) }
  draw.line(P(500, 24), P(640, 24), stroke: (paint: ink, thickness: 4pt))
  draw.content(P(590, 244), text(size: 8.4pt)[SIS09], anchor: "center")
  // SIS41
  piece(590, 278, 56, 44, kind: "碗", deco: "排线", label: "SIS41")
  // SIS37
  piece(590, 356, 72, 56, kind: "碗", deco: "排线", label: "SIS37")
  // SIS33
  piece(590, 432, 78, 40, kind: "碗", deco: "排线", label: "SIS33")

  // ================= 第四列 =================
  // SIS03 大口罐
  draw.line(P(820, 20), P(834, 14), P(846, 26), P(880, 44), P(950, 44), P(1000, 52), P(1020, 68), stroke: lw)
  for i in range(5) { draw.line(P(872 + i * 26, 42), P(880 + i * 26, 62), stroke: (paint: ink, thickness: 4pt)) }
  draw.content(P(920, 84), text(size: 8.4pt)[SIS03], anchor: "center")
  // SIS35
  piece(900, 130, 72, 50, kind: "碗", deco: "排线", label: "SIS35")
  // SIS52
  piece(900, 214, 84, 62, kind: "碗", deco: "带", label: "SIS52")
  // SIS26
  piece(900, 322, 92, 80, kind: "罐", deco: "arg", label: "SIS26")

  // ================= 比例尺 0–10 cm =================
  draw.line(P(370, 430), P(450, 430), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(370, 425), P(370, 435), stroke: thin); draw.line(P(410, 425), P(410, 435), stroke: thin); draw.line(P(450, 425), P(450, 435), stroke: thin)
  draw.content(P(370, 442), text(size: 6.4pt)[0], anchor: "center")
  draw.content(P(410, 442), text(size: 6.4pt)[5], anchor: "center")
  draw.content(P(450, 442), text(size: 6.4pt)[10 cm], anchor: "center")
})