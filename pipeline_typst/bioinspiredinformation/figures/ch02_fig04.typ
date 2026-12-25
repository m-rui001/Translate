// =====================================================================
//  图 ch02_fig04 —— 239 份唾液样本分组：COPD 79（54/25）与 HC 160（58/102），
//  再按性别（Male/Female）及吸烟状态（Ex-smoker/Smoker/Non-smoker）细分饼图
//  原图：figures/ch02_fig04.png（685×376），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, teal

#let W = 685
#let kit = kit(685, 376, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 376 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let c-male = rgb("#0b7cb5")
#let c-female = rgb("#f2b705")
#let c-ex = rgb("#40566a")
#let c-smoke = rgb("#e07b39")
#let c-non = rgb("#8fb8dd")

// 饼图：从起始角（度，数学角逆时针）顺时针依次绘制各扇区
#let pie(cx, cy, r, start-deg, slices) = {
  let a0 = start-deg
  for (val, col) in slices {
    let da = val * 360 / 54.0
    a0 = a0
    let a1 = a0 - da
    let n = calc.max(8, int(calc.abs(da) / 3))
    let pts = ((cx, cy),)
    for k in range(n + 1) {
      let a = (a0 - da * k / n) * 1deg
      pts.push((cx + r * calc.cos(a), cy - r * calc.sin(a)))
    }
    pl(pts, close: true, fill: col, stroke: st(white, 1.2pt))
    a0 = a1
  }
}

// 饼图（总数自适应）
#let pie2(cx, cy, r, start-deg, slices, total) = {
  let a0 = start-deg
  for (val, col) in slices {
    let da = val * 360 / total
    let n = calc.max(8, int(calc.abs(da) / 3))
    let pts = ((cx, cy),)
    for k in range(n + 1) {
      let a = (a0 - da * k / n) * 1deg
      pts.push((cx + r * calc.cos(a), cy - r * calc.sin(a)))
    }
    pl(pts, close: true, fill: col, stroke: st(white, 1.2pt))
    a0 = a0 - da
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 376), fill: white, stroke: none)

  // ---------------- 顶部总数与两大组 ----------------
  txt(318, 12, [239 份唾液样本], size: 11pt)
  rect(195, 30, 278, 90, fill: rgb("#8bc24a"), stroke: st(white, 1.0pt))
  txt(236, 54, [COPD], size: 10pt)
  txt(236, 74, [79], size: 10pt, weight: "bold")
  rect(278, 30, 443, 90, fill: rgb("#5b3a8a"), stroke: st(white, 1.0pt))
  txt(360, 52, [HC], size: 10pt)
  txt(360, 74, [160], size: 10pt, weight: "bold")

  // ---------------- 图例 ----------------
  rect(515, 6, 682, 110, stroke: st(ink, 0.9pt), fill: white)
  let lg(y, col, label) = {
    txt(520, y, label, size: 8.5pt, anchor: "west")
    draw.rect(P(652, y - 13), P(668, y + 3), fill: col, stroke: st(ink, 0.4pt))
  }
  lg(20, c-male, [男性])
  lg(38, c-female, [女性])
  lg(56, c-ex, [戒烟者])
  lg(74, c-smoke, [吸烟者])
  lg(92, c-non, [不吸烟者])

  // ---------------- 分支箭头与第二层方框 ----------------
  // COPD -> 54 / 25
  pl(((236, 90), (236, 106), (128, 106), (128, 126)), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  pl(((330, 90), (330, 106), (430, 106), (430, 126)), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  arr((214, 106), (150, 106), t: 0.9pt, scale: 0.0)
  // 54（蓝）与 25（黄）
  pl(((236, 106), (62, 106), (62, 126)), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  rect(62, 128, 178, 172, fill: c-male, stroke: st(white, 1.0pt))
  txt(120, 150, [54], size: 12pt, fill: white, weight: "bold")
  rect(178, 128, 262, 172, fill: c-female, stroke: st(white, 1.0pt))
  txt(220, 150, [25], size: 12pt, fill: white, weight: "bold")
  // HC -> 58（蓝）/ 102（黄）
  pl(((360, 90), (360, 106), (408, 106), (408, 126)), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  pl(((360, 90), (360, 106), (520, 106), (520, 126)), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  rect(350, 128, 466, 172, fill: c-male, stroke: st(white, 1.0pt))
  txt(408, 150, [58], size: 12pt, fill: white, weight: "bold")
  rect(466, 128, 575, 172, fill: c-female, stroke: st(white, 1.0pt))
  txt(520, 150, [102], size: 12pt, fill: white, weight: "bold")

  // 第二层到饼图的箭头
  arr((120, 172), (62, 190), t: 1.2pt, scale: 0.45)
  arr((220, 172), (222, 190), t: 1.2pt, scale: 0.45)
  arr((408, 172), (420, 190), t: 1.2pt, scale: 0.45)
  arr((520, 172), (560, 190), t: 1.2pt, scale: 0.45)

  // ---------------- 四个饼图 ----------------
  let r = 68
  // 饼图 1：54 = 6 烟 + 2 非烟 + 46 戒烟
  pie2(62, 260, r, 78, ((2, c-non), (6, c-smoke), (46, c-ex)), 54)
  txt(62, 196, [2], size: 8.5pt, fill: ink)
  txt(44, 222, [6], size: 10pt, fill: white)
  txt(72, 298, [46], size: 11pt, fill: white)
  // 饼图 2：25 = 3 非烟 + 4 烟 + 18 戒烟
  pie2(222, 260, r, 88, ((3, c-non), (4, c-smoke), (18, c-ex)), 25)
  txt(232, 202, [3], size: 9pt, fill: ink)
  txt(190, 232, [4], size: 10pt, fill: white)
  txt(258, 300, [18], size: 11pt, fill: white)
  // 饼图 3：58 = 13 戒烟 + 12 烟 + 33 非烟
  pie2(420, 260, r, 90, ((13, c-ex), (12, c-smoke), (33, c-non)), 58)
  txt(436, 214, [13], size: 11pt, fill: white)
  txt(466, 280, [12], size: 11pt, fill: white)
  txt(358, 280, [33], size: 11pt, fill: ink)
  // 饼图 4：102 = 22 戒烟 + 20 烟 + 60 非烟
  pie2(560, 260, r, 90, ((22, c-ex), (20, c-smoke), (60, c-non)), 102)
  txt(576, 208, [22], size: 11pt, fill: white)
  txt(610, 278, [20], size: 11pt, fill: white)
  txt(500, 278, [60], size: 11pt, fill: ink)
})
