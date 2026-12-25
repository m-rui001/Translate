// =====================================================================
// 图 9.5 —— 气泡在过热液体中生长的 p-v 图与受力示意
// 原图：figures/fig09-05.png（1790×1494）
// 说明：包含 p-v 状态图（虚线饱和等温线、实线过热等温线、两相区）以及
//       右上方气泡受力（Δp 与表面张力 σ）的两个示意图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1790
#let H = 1494
#let wcm = 12.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt, lang: "zh", region: "cn")

#let ell(cx, cy, rx, ry) = {
  let pts = ()
  for i in range(0, 48) {
    let a = i * 360deg / 48
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  pl(pts, stroke: st(ink, 1.0pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 坐标轴 =================
  arr((308, 1135), (308, 190), t: 1.1pt)          // p 轴
  arr((308, 1135), (1640, 1135), t: 1.1pt)        // v 轴
  txt(290, 185, [$p$], size: 8pt)
  txt(1600, 1160, [$v$], size: 8pt)

  // ================= 两条压力水平线 =================
  pl(((230, 824), (1100, 824)), stroke: st(ink, 0.8pt, dash: (5pt, 3pt)))
  pl(((190, 1029), (1290, 1029)), stroke: st(ink, 0.8pt, dash: (5pt, 3pt)))
  txt(240, 790, [$p_"sat"$ at $T_"sup"$], size: 6.5pt, anchor: "east")
  txt(170, 865, [$= p_"in"$], size: 6.5pt, anchor: "east")
  txt(185, 1030, [$p_"amb" = p_"out"$], size: 6.5pt, anchor: "east")

  // ================= 等温线（p-v 曲线） =================
  // 实线：T_superheated（上凸峰 + 穿过两相区 + 右侧长尾）
  curve(((338, 1135), (335, 800), (340, 520), (365, 415), (445, 371), (540, 430),
    (660, 560), (790, 690), (892, 824), (1010, 905), (1130, 955), (1290, 985), (1420, 995)),
    stroke: st(ink, 1.1pt))
  // 虚线：饱和等温线（大气压下过冷液体的 van der Waals 环）
  // 左侧陡直段
  curve(((330, 1135), (328, 800), (335, 550), (355, 430), (405, 380)), stroke: st(ink, 0.9pt))
  // 下方越过横轴的 S 形环
  curve(((338, 1135), (345, 1230), (365, 1345), (392, 1360), (415, 1270), (430, 1150), (470, 1035)),
    stroke: st(ink, 1.0pt))
  curve(((430, 1100), (462, 830), (500, 720), (560, 700), (650, 730), (760, 790), (880, 850),
    (1000, 890), (1120, 925), (1260, 960), (1400, 990), (1550, 1025)),
    stroke: st(ink, 0.9pt, dash: (7pt, 4pt)))
  // 大峰虚线（p_sat 等温线）
  curve(((360, 980), (390, 700), (415, 500), (450, 380), (520, 360), (620, 420), (760, 580),
    (892, 824), (990, 890), (1100, 935), (1250, 975), (1500, 1030)),
    stroke: st(ink, 0.9pt, dash: (7pt, 4pt)))
  // 小峰虚线（另一饱和环）
  curve(((420, 1130), (450, 950), (490, 800), (560, 720), (660, 730), (800, 810), (950, 890),
    (1100, 950), (1250, 1000)),
    stroke: st(ink, 0.9pt, dash: (7pt, 4pt)))

  // ================= 关键状态点与标注 =================
  draw.circle(P(892, 824), radius: 5 * u, fill: ink, stroke: none)
  draw.circle(P(318, 1029), radius: 5 * u, fill: ink, stroke: none)
  // Vapor in bubble 引线
  pl(((955, 660), (915, 690), (900, 800)), stroke: st(ink, 0.7pt))
  txt(955, 645, [气泡内], size: 6.5pt, anchor: "west")
  txt(955, 685, [蒸气], size: 6.5pt, anchor: "west")
  // Liquid outside 引线
  pl(((530, 950), (460, 950), (360, 1000)), stroke: st(ink, 0.7pt))
  txt(535, 950, [外部液体], size: 6.5pt, anchor: "west")

  // 2σ/R_b 竖直双箭头
  arr((1090, 824), (1090, 1029), t: 0.9pt, both: true)
  txt(1075, 930, [$2 sigma \/ R_b$], size: 6.5pt, anchor: "east")

  // 曲线标签
  txt(1335, 962, [$T_"superheated"$], size: 6.5pt, anchor: "west")
  txt(1460, 1035, [$T_"sat"$ at $p_"ambient"$], size: 6.5pt, anchor: "west")

  // ================= 顶部公式 =================
  txt(830, 245, [$(p_"in" - p_"out") pi R_b^2 = (2 pi R_b) sigma$], size: 7.5pt)
  txt(800, 355, [so: $R_b = (2 sigma) / (p_"in" - p_"out")$], size: 7.5pt)

  // ================= 右上：气泡受力示意（上方） =================
  // 上半球
  let cx1 = 1392
  let cy1 = 215
  let r1 = 160
  draw.arc(P(cx1, cy1), start: 0deg, stop: 180deg, radius: r1 * u, stroke: st(ink, 1.0pt))
  ell(cx1, cy1, r1, 28)
  // 球面散点
  for i in range(0, 26) {
    let a = i * 2.1
    let rr = r1 * (0.25 + 0.62 * calc.rem((i * 7), 11) / 10)
    draw.circle(P(cx1 + rr * calc.cos(a), cy1 - rr * calc.sin(a) * 0.85), radius: 0.7pt, fill: ink, stroke: none)
  }
  // 泡内向上的压力箭头
  for i in range(0, 6) {
    let x = cx1 - 105 + i * 42
    arr((x, cy1 + 58), (x, cy1 - 4), t: 0.8pt)
  }
  // 两侧向下的表面张力箭头 σ
  arr((cx1 - 130, cy1 + 20), (cx1 - 130, cy1 + 85), t: 0.9pt)
  txt(cx1 - 150, cy1 + 72, [$sigma$], size: 7pt, anchor: "east")
  arr((cx1 + 130, cy1 + 20), (cx1 + 130, cy1 + 85), t: 0.9pt)
  txt(cx1 + 150, cy1 + 72, [$sigma$], size: 7pt, anchor: "west")
  txt(cx1 + 10, cy1 + 98, [$Delta p = p_"in" - p_"out"$], size: 7pt)

  // ================= 右下：气泡受力示意（下方） =================
  let cx2 = 1390
  let cy2 = 560
  let r2 = 160
  draw.arc(P(cx2, cy2), start: 180deg, stop: 360deg, radius: r2 * u, stroke: st(ink, 1.0pt))
  ell(cx2, cy2, r2, 28)
  // 内部散点（下半球）
  for i in range(0, 30) {
    let a = i * 2.5
    let rr = r2 * (0.15 + 0.7 * calc.rem((i * 5), 13) / 12)
    draw.circle(P(cx2 + rr * calc.cos(a), cy2 + rr * calc.abs(calc.sin(a)) * 0.9), radius: 0.7pt, fill: ink, stroke: none)
  }
  // 两侧向上的表面张力箭头
  arr((cx2 - 140, cy2 - 20), (cx2 - 140, cy2 - 90), t: 0.9pt)
  txt(cx2 - 158, cy2 - 72, [$sigma$], size: 7pt, anchor: "east")
  arr((cx2 + 140, cy2 - 20), (cx2 + 140, cy2 - 90), t: 0.9pt)
  txt(cx2 + 158, cy2 - 72, [$sigma$], size: 7pt, anchor: "west")
  // 半径 R_b 箭头
  arr((cx2 + 5, cy2 + 10), (cx2 - 95, cy2 + 130), t: 0.8pt)
  txt(cx2 - 125, cy2 + 122, [$R_b$], size: 7pt, anchor: "east")
  txt(cx2 + 235, cy2 + 130, [$(T_"sup")$], size: 7pt)
})
