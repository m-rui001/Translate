// =====================================================================
// 图 6.6 —— 照射的分次方式、肿瘤微环境与免疫刺激/抑制效应示意
// 原图：fig_6.6.png（1248×847 px）
// 纯 CeTZ 手绘：左上放疗机（线性加速器）与紫色闪电；中央同心圆
// （正常组织/微环境/肿瘤）；四周 4 个说明框（分次、免疫刺激、
// 原发局部效应、免疫抑制）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 847
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 说明框 + 多行左对齐文字
#let textbox(x1, y1, x2, y2, fill, stroke, lines, title: none, lh: 23) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: (paint: stroke, thickness: 1.4pt), radius: 8pt)
  let yy = y1 + 16
  if title != none {
    T(x1 + 14, yy, title, size: 11pt, anchor: "west")
    yy += 28
  }
  for ln in lines {
    T(x1 + 14, yy, ln, size: 9.5pt, anchor: "west")
    yy += lh
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：放疗机 =================
  // 机架外圈
  draw.circle(P(232, 120), radius: 92 * u, fill: rgb("#e8eef4"), stroke: rgb("#8a9aaa"))
  draw.circle(P(232, 120), radius: 72 * u, fill: rgb("#cfe0ec"), stroke: (paint: rgb("#5a7aa0"), thickness: 2pt))
  draw.circle(P(232, 120), radius: 48 * u, fill: rgb("#e8eef4"), stroke: rgb("#5a7aa0"))
  draw.circle(P(232, 120), radius: 26 * u, fill: rgb("#bcd4e8"), stroke: rgb("#5a7aa0"))
  // 机头（斜臂）
  draw.rect(P(118, 78), P(160, 118), fill: rgb("#f2f4f6"), stroke: rgb("#9aa8b8"), radius: 4pt)
  draw.line(P(140, 96), P(180, 116), stroke: (paint: rgb("#e8eef4"), thickness: 26pt))
  draw.line(P(140, 96), P(180, 116), stroke: (paint: rgb("#c8d4e0"), thickness: 18pt))
  // 治疗床
  draw.rect(P(20, 190), P(180, 224), fill: rgb("#5a6470"), stroke: rgb("#3a444e"), radius: 3pt)
  draw.rect(P(30, 224), P(160, 248), fill: rgb("#9aa4b0"), stroke: rgb("#5a6470"))
  draw.line(P(40, 248), P(40, 286), stroke: (paint: rgb("#8a94a0"), thickness: 8pt))
  draw.line(P(150, 248), P(150, 286), stroke: (paint: rgb("#8a94a0"), thickness: 8pt))
  draw.rect(P(20, 282), P(170, 292), fill: rgb("#b8c0c8"), stroke: none)
  T(112, 330, [照射], size: 13pt)

  // ================= 中央同心圆 =================
  let cx = 760
  let cy = 480
  draw.circle(P(cx, cy), radius: 292 * u, fill: rgb("#efdcb8"), stroke: (paint: rgb("#9a7a50"), thickness: 1.6pt))
  draw.circle(P(cx, cy), radius: 212 * u, fill: rgb("#dbe9e6"), stroke: (paint: rgb("#5a8a80"), thickness: 1.6pt))
  // 肿瘤团块（蓝色）
  let pts = ()
  for i in range(36) {
    let a = i / 36 * 360deg
    let rr = 62 * (1 + 0.12 * calc.sin(5 * a + 20deg))
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: rgb("#5a9ab8"), stroke: rgb("#2a6a8a"))
  for (dx, dy, r) in ((-18, -16, 16), (14, -22, 14), (24, 4, 15), (-8, 8, 18), (-28, 14, 12), (10, 28, 13), (-4, -6, 10)) {
    draw.circle(P(cx + dx, cy + dy), radius: r * u, fill: rgb("#6faac8"), stroke: rgb("#3a7a9a"))
  }
  T(cx, cy - 2, [肿瘤], size: 12pt)
  T(cx, cy + 80, [微环境], size: 12pt)
  T(cx, cy + 248, [正常组织], size: 12pt)

  // 紫色闪电（放射→肿瘤）
  draw.line(P(310, 250), P(382, 344), P(356, 348), P(450, 452), P(410, 366), P(440, 360), P(348, 250), close: true, fill: rgb("#5a2a7a"), stroke: none)

  // ================= 四个说明框 =================
  textbox(356, 10, 798, 220, rgb("#ececec"), rgb("#555555"), (
    [常规：每次 2 Gy 单次剂量],
    [→ 免疫细胞浸润],
    [],
    [大分次],
    [→ 诱导免疫原性细胞死亡（ICD）],
    [],
    [单次高剂量（放射外科）],
    [→ 注意：肿瘤细胞免疫原性丧失],
  ), title: [分次方式], lh: 24)

  textbox(804, 106, 1236, 268, rgb("#e2f2e2"), rgb("#3a8a3a"), (
    [- 诱导免疫原性癌细胞死亡（ICD）],
    [],
    [- MHCI、CD80、应激配体及],
    [  死亡受体表达增加],
    [],
    [- 释放危险信号（DAMPs）、细胞因子、],
    [  趋化因子和外泌体],
  ), title: [免疫刺激效应], lh: 22)

  textbox(186, 450, 486, 592, rgb("#dbe4f2"), rgb("#5a6a8a"), (
    [- 抑制肿瘤细胞增殖],
    [],
    [- 杀伤肿瘤细胞],
    [],
    [- 干扰肿瘤血管],
  ), title: [原发局部效应], lh: 23)

  textbox(804, 690, 1196, 842, rgb("#f6e2e8"), rgb("#a04a6a"), (
    [- 诱导肿瘤细胞凋亡],
    [],
    [- 免疫检查点配体表达],
    [],
    [- 释放 TGF-β],
  ), title: [免疫抑制效应], lh: 23)
})
