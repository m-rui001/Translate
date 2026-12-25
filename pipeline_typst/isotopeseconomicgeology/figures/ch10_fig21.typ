// 图 10.21 围岩绿泥石化/白云母化与断层阀沸腾-冷凝循环模型
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1473 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1473
#let u = 15cm / W

#let dot(x, y, fill, r: 11) = dk(u, x, y, r, fill: fill, stroke: black, sw: 1.1pt)

#context canvas({
  bg(u, W, H)

  // ==================== A：围岩绿泥石化-白云母化 ====================
  txt(u, 350, 40, [绿泥石化-白云母化], size: 14pt)
  txt(u, 70, 115, [A], size: 14pt, weight: "bold")
  // 倒锥：外绿内蓝灰
  pg(u, ((300, 150), (460, 150), (380, 800)), fill: rgb("#b7d6b0"), stroke: black, sw: 1.2pt)
  pg(u, ((322, 150), (438, 150), (380, 800)), fill: rgb("#8fb0b8"), stroke: none, sw: 0pt)
  // 锥体边刻度
  for i in range(1, 7) {
    let t = i / 7
    let yl = 150 + t * 650
    let xl = 300 + t * 80
    ln(u, xl, yl, xl + 14, yl, w: 0.6pt)
    ln(u, 460 - t * 80, yl, 446 - t * 80, yl, w: 0.6pt)
  }
  txt(u, 290, 135, [残余流体：0%], size: 8.5pt, anchor: "east")
  txt(u, 470, 135, [绿泥石化/白云母化：100%], size: 8.5pt, anchor: "west")
  txt(u, 350, 478, [绿泥石化], size: 8pt, rot: -76deg)
  txt(u, 408, 478, [绢云母化], size: 8pt, rot: -76deg)
  ar(u, 378, 630, 455, 490, c: black, w: 1pt)
  txt(u, 465, 478, [$F_(40%)$], size: 9pt, anchor: "west")
  txt(u, 365, 828, [残余流体：100%], size: 8.5pt, anchor: "east")
  txt(u, 365, 860, [初始流体], size: 8.5pt, anchor: "east")
  txt(u, 390, 800, [$F_0$], size: 9pt, anchor: "west")

  // ==================== B：沸腾-冷凝 ====================
  txt(u, 1120, 40, [沸腾-冷凝], size: 14pt)
  txt(u, 865, 195, [B], size: 14pt, weight: "bold")
  let pts = ((1000, 800), (1070, 700), (1140, 620), (1220, 470), (1290, 370))
  for i in range(pts.len() - 1) {
    ar(u, pts.at(i).at(0), pts.at(i).at(1), pts.at(i + 1).at(0), pts.at(i + 1).at(1), w: 1.4pt)
  }
  ar(u, 966, 780, 1256, 372, c: black, w: 0.8pt, dash: "dotted")
  for (x, y) in pts { dot(x, y, rgb("#4aa3d8")) }
  txt(u, 982, 782, [$F_0$], size: 9pt, anchor: "east")
  txt(u, 1054, 690, [$F_1$], size: 9pt, anchor: "east")
  txt(u, 1124, 610, [$F_2$], size: 9pt, anchor: "east")
  txt(u, 1204, 462, [$F_(n-1)$], size: 9pt, anchor: "east")
  txt(u, 1272, 356, [$F_n$], size: 9pt, anchor: "east")
  txt(u, 1008, 722, [$V_1$], size: 9pt, anchor: "east")
  txt(u, 1082, 640, [$V_2$], size: 9pt, anchor: "east")
  txt(u, 1178, 500, [$V_n$], size: 9pt, anchor: "east")
  txt(u, 1310, 335, [断层], size: 10pt, style: "italic")
  txt(u, 1195, 590, [未缩放], size: 10pt, style: "italic")
  txt(u, 1000, 835, [初始流体], size: 9pt)
  txt(u, 1060, 800, [蒸气 1 (10% 或 40%)], size: 8.2pt, anchor: "west")
  txt(u, 1095, 742, [冷凝 1 (100%)], size: 8.2pt, anchor: "west")

  // ==================== C：演化流体 δ18O-δD ====================
  txt(u, 70, 960, [C], size: 14pt, weight: "bold")
  let cx0 = 500
  let cy0 = 950
  let cw = 750
  let ch = 450
  let XC(v) = cx0 + (v + 3) / 6 * cw
  let YC(v) = cy0 + ch - v / 25 * ch
  ln(u, cx0, cy0 + ch, cx0 + cw, cy0 + ch, w: 1pt)
  ln(u, cx0, cy0, cx0, cy0 + ch, w: 1pt)
  for v in (-3, -2, -1, 0, 1, 2, 3) {
    ln(u, XC(v), cy0 + ch, XC(v), cy0 + ch - 8, w: 0.7pt)
    txt(u, XC(v), cy0 + ch + 22, str(v), size: 8pt)
  }
  for v in (0, 5, 10, 15, 20, 25) {
    ln(u, cx0, YC(v), cx0 + 8, YC(v), w: 0.7pt)
    txt(u, cx0 - 8, YC(v), str(v), size: 8pt, anchor: "east")
  }
  txt(u, cx0 + cw / 2, 1454, [$δ^(18)"O"_("LIQ")$ VSMOW (‰)], size: 9.5pt)
  txt(u, 432, cy0 + ch / 2, [$δ "D"_("LIQ")$ VSMOW (‰)], size: 9.5pt, rot: -90deg)

  // 10% 蒸气演化线（× 与空心圆近重合）
  for i in range(16) {
    let vx = -2.0 + i * 0.14
    let vy = -10.55 * vx
    if vy >= 0 and vy <= 25 {
      ln(u, XC(vx) - 6, YC(vy) - 6, XC(vx) + 6, YC(vy) + 6, w: 0.9pt)
      ln(u, XC(vx) - 6, YC(vy) + 6, XC(vx) + 6, YC(vy) - 6, w: 0.9pt)
    }
  }
  for i in range(15) {
    let vx = -1.93 + i * 0.14
    let vy = -10.55 * vx
    if vy >= 0 and vy <= 25 {
      dk(u, XC(vx), YC(vy), 7, fill: white, stroke: black, sw: 1pt)
    }
  }
  // 白云母化蓝点
  for (vx, vy) in ((-0.68, 19.0), (-0.67, 15.3), (-0.66, 11.8), (-0.65, 8.4), (-0.44, 4.2)) {
    dk(u, XC(vx), YC(vy), 7, fill: rgb("#2a4a9b"), stroke: black, sw: 0.8pt)
  }
  // 50–90% 绿色空心圆
  for (i, (vx, vy)) in ((0.42, 23.6), (0.50, 18.2), (0.56, 12.9), (0.62, 8.3), (0.70, 4.5)).enumerate() {
    dk(u, XC(vx), YC(vy), 7, fill: rgb("#8fc0a0"), stroke: black, sw: 1pt)
    txt(u, XC(vx) + 14, YC(vy), str(50 + i * 10) + "%", size: 8.5pt, anchor: "west")
  }
  // 左侧说明
  dk(u, 75, 1035, 7, fill: rgb("#8fc0a0"), stroke: black, sw: 0.8pt)
  lines(u, 95, 1010, ([350°C 绿泥石化], [残余流体 (%)：≈40], [$δ "D" = 53 × δ^(18)"O" - 1.3$]), size: 9pt, lh: 30, anchor: "west")
  dk(u, 75, 1210, 7, fill: rgb("#2a4a9b"), stroke: black, sw: 0.8pt)
  lines(u, 95, 1185, ([350°C 白云母化], [残余流体 (%)：≈40], [$δ "D" = -31 × δ^(18)"O" - 1.6$]), size: 9pt, lh: 30, anchor: "west")
  // 右侧说明
  dk(u, 1268, 1015, 6, fill: white, stroke: black, sw: 1pt)
  txt(u, 1284, 1005, [40% 蒸气], size: 8.5pt, anchor: "west")
  txt(u, 1284, 1037, [n = ≈ 20 次循环], size: 8pt, anchor: "west")
  txt(u, 1266, 1100, [×], size: 11pt, weight: "bold")
  txt(u, 1284, 1100, [10% 蒸气], size: 8.5pt, anchor: "west")
  txt(u, 1284, 1132, [n = ≈ 11 次循环], size: 8pt, anchor: "west")
  txt(u, 1260, 1210, [$δ "D" = -10.55 × δ^(18)"O"$], size: 8.5pt, anchor: "west")
})
