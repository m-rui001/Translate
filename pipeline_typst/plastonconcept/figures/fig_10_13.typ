// =====================================================================
// 图 10.13 —— IF 钢与 Fe-0.017C 钢的应力-应变曲线及 ΔKth 与维氏硬度关系
// 原图：figures/fig_10_13.png（1007×328）
// (a)(b) 不同应变速率下的名义应力-应变曲线；(c) 阈值应力强度因子范围随硬度变化
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1007
#let H = 328
#let wcm = 15.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt, lang: "en")

// 绘制一条应力-应变曲线：pts 为 (应变, 应力) 像素化前的数据坐标
#let stress-curve(x0, x1, y0, y1, emax, smax, pts, col: black, th: 0.7pt, dash: "solid") = {
  let px(e) = x0 + e / emax * (x1 - x0)
  let py(s) = y1 - s / smax * (y1 - y0)
  let ppts = pts.map(p => (px(p.at(0)), py(p.at(1))))
  let st = if dash == "solid" { col + th } else { (paint: col, thickness: th, dash: dash) }
  draw.line(..ppts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// 给定断裂应变生成一条应力-应变曲线
#let make-curve(f: 0.55, peak: 233, off: 0pt) = {
  let base = (
    (0.0, 0.0), (0.003, 60), (0.006, 110), (0.012, 150), (0.02, 172),
    (0.04, 193), (0.07, 209), (0.12, 221), (0.2, 229), (0.3, peak),
    (0.38, peak - 3), (0.45, peak - 13), (0.5, peak - 28),
  )
  base.push((f * 0.96, peak - 40))
  base.push((f * 0.99, peak - 95))
  base.push((f, peak - 140))
  base.push((f + 0.004, 0))
  base
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) IF steel =================
  rect(53, 16, 317, 281, fill: none, stroke: black + 0.7pt)
  let pxA(e) = 53 + e / 0.6 * 264
  let pyA(s) = 281 - s / 300 * 265
  for s in (0, 100, 200, 300) {
    draw.line(P(53, pyA(s)), P(59, pyA(s)), stroke: black + 0.5pt)
    txt(48, pyA(s), str(s), size: 6.5pt, anchor: "east")
  }
  for e in (0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6) {
    draw.line(P(pxA(e), 281), P(pxA(e), 275), stroke: black + 0.5pt)
    txt(pxA(e), 294, str(e), size: 6.5pt)
  }
  txt(35, 148, [名义应力（MPa）], size: 7pt, rot: 90deg)
  txt(185, 312, [名义应变], size: 7pt)
  txt(260, 38, [(a)], size: 9.5pt)
  txt(247, 66, [IF 钢], size: 8pt)

  let dashA = "dashed"
  stress-curve(53, 317, 16, 281, 0.6, 300, make-curve(f: 0.545, peak: 230), th: 0.65pt)
  stress-curve(53, 317, 16, 281, 0.6, 300, make-curve(f: 0.553, peak: 226), th: 0.65pt, dash: "dashed")
  stress-curve(53, 317, 16, 281, 0.6, 300, make-curve(f: 0.563, peak: 222), th: 0.65pt, dash: "dash-dotted")
  let c4 = make-curve(f: 0.578, peak: 215)
  stress-curve(53, 317, 16, 281, 0.6, 300, c4, th: 0.65pt)
  // 第 4 条曲线上的空心圆标记
  for e in (0.13, 0.31, 0.52) {
    let s = 208 - (e - 0.13) * 30
    circ(pxA(e), pyA(s), 2.4, fill: white, stroke: black + 0.6pt)
  }

  // 应变速率图例
  rect(68, 210, 168, 262, fill: white, stroke: black + 0.5pt)
  txt(84, 219, [应变速率], size: 5.8pt)
  txt(137, 219, [颜色], size: 5.8pt)
  let rates = ([$1.0 times 10^(-2)$], [$1.0 times 10^(-3)$], [$1.0 times 10^(-4)$], [$2.5 times 10^(-5)$])
  let yls = (230, 239, 248, 257)
  for i in range(4) {
    txt(92, yls.at(i), rates.at(i), size: 5.2pt)
    if i == 0 { draw.line(P(130, yls.at(i)), P(164, yls.at(i)), stroke: black + 0.5pt) }
    if i == 1 { draw.line(P(130, yls.at(i)), P(164, yls.at(i)), stroke: (paint: black, thickness: 0.5pt, dash: "dashed")) }
    if i == 2 { draw.line(P(130, yls.at(i)), P(164, yls.at(i)), stroke: (paint: black, thickness: 0.5pt, dash: "dash-dotted")) }
    if i == 3 { draw.line(P(130, yls.at(i)), P(164, yls.at(i)), stroke: black + 0.5pt); circ(147, yls.at(i), 2, fill: white, stroke: black + 0.5pt) }
  }

  // ================= (b) Fe-0.017C steel =================
  rect(388, 16, 653, 281, fill: none, stroke: black + 0.7pt)
  let pxB(e) = 388 + e / 0.6 * 265
  let pyB(s) = 281 - s / 400 * 265
  for s in (0, 100, 200, 300, 400) {
    draw.line(P(388, pyB(s)), P(394, pyB(s)), stroke: black + 0.5pt)
    txt(383, pyB(s), str(s), size: 6.5pt, anchor: "east")
  }
  for e in (0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6) {
    draw.line(P(pxB(e), 281), P(pxB(e), 275), stroke: black + 0.5pt)
    txt(pxB(e), 294, str(e), size: 6.5pt)
  }
  txt(370, 148, [名义应力（MPa）], size: 7pt, rot: 90deg)
  txt(520, 312, [名义应变], size: 7pt)
  txt(593, 42, [(b)], size: 9.5pt)
  txt(575, 62, [Fe-0.017C 钢], size: 8pt)

  let mkB(f: 0.22, peak: 350) = {
    let pts = (
      (0.0, 0.0), (0.002, 100), (0.005, 180), (0.01, 230), (0.02, 255),
      (0.04, 285), (0.07, 315), (0.10, 338), (0.13, peak), (0.16, peak - 5),
      (0.18, peak - 22), (0.19, peak - 55),
    )
    pts.push((f * 0.96, peak - 95))
    pts.push((f, peak - 160))
    pts.push((f + 0.004, 0))
    pts
  }
  stress-curve(388, 653, 16, 281, 0.6, 400, mkB(f: 0.215, peak: 345), th: 0.65pt)
  stress-curve(388, 653, 16, 281, 0.6, 400, mkB(f: 0.225, peak: 350), th: 0.65pt, dash: "dashed")
  stress-curve(388, 653, 16, 281, 0.6, 400, mkB(f: 0.235, peak: 355), th: 0.65pt, dash: "dash-dotted")
  let cB4 = mkB(f: 0.285, peak: 352)
  stress-curve(388, 653, 16, 281, 0.6, 400, cB4, th: 0.65pt)
  for e in (0.13, 0.22) {
    let s = 340 - (e - 0.13) * 400
    circ(pxB(e), pyB(s), 2.4, fill: white, stroke: black + 0.6pt)
  }

  // 图例
  rect(396, 210, 492, 262, fill: white, stroke: black + 0.5pt)
  txt(411, 219, [应变速率], size: 5.8pt)
  txt(462, 219, [颜色], size: 5.8pt)
  for i in range(4) {
    txt(418, yls.at(i), rates.at(i), size: 5.2pt)
    if i == 0 { draw.line(P(456, yls.at(i)), P(489, yls.at(i)), stroke: black + 0.5pt) }
    if i == 1 { draw.line(P(456, yls.at(i)), P(489, yls.at(i)), stroke: (paint: black, thickness: 0.5pt, dash: "dashed")) }
    if i == 2 { draw.line(P(456, yls.at(i)), P(489, yls.at(i)), stroke: (paint: black, thickness: 0.5pt, dash: "dash-dotted")) }
    if i == 3 { draw.line(P(456, yls.at(i)), P(489, yls.at(i)), stroke: black + 0.5pt); circ(473, yls.at(i), 2, fill: white, stroke: black + 0.5pt) }
  }

  // ================= (c) ΔKth 与维氏硬度 =================
  rect(713, 22, 985, 282, fill: none, stroke: black + 0.6pt)
  let pxC(v) = 713 + (v - 50) / 80 * 272
  let pyC(v) = 282 - (v - 3) / 7 * 260
  for i in range(0, 9) {
    let v = 50 + i * 10
    draw.line(P(pxC(v), 282), P(pxC(v), 288), stroke: black + 0.5pt)
    txt(pxC(v), 298, str(v), size: 6pt)
  }
  for i in range(0, 8) {
    let v = 3 + i
    draw.line(P(713, pyC(v)), P(719, pyC(v)), stroke: black + 0.5pt)
    txt(708, pyC(v), str(v), size: 6pt, anchor: "east")
  }
  txt(698, 152, [$Delta K_t h$ [MPa $sqrt(m)$]], size: 7pt, rot: 90deg)
  txt(850, 314, [维氏硬度], size: 7pt)

  // 预测线：±10% 虚线与中心实线
  let dash = (paint: black, thickness: 0.6pt, dash: "dashed")
  draw.line(P(pxC(50), pyC(4.25)), P(pxC(130), pyC(6.2)), stroke: dash)
  draw.line(P(pxC(50), pyC(3.55)), P(pxC(130), pyC(5.15)), stroke: dash)
  draw.line(P(pxC(50), pyC(3.9)), P(pxC(130), pyC(5.68)), stroke: black + 0.7pt)
  txt(960, pyC(6.5), [+10%], size: 5.5pt)
  txt(755, pyC(3.6), [-10%], size: 5.5pt)

  // 数据点（空心：未断裂；实心：断裂）
  let open-tri(x, y, up: true, s: 5) = {
    if up { draw.line(P(x, y - s), P(x + s, y + s * 0.8), P(x - s, y + s * 0.8), close: true, fill: white, stroke: black + 0.7pt) }
    else { draw.line(P(x, y + s), P(x + s, y - s * 0.8), P(x - s, y - s * 0.8), close: true, fill: white, stroke: black + 0.7pt) }
  }
  let fill-tri(x, y, up: true, s: 5) = {
    if up { draw.line(P(x, y - s), P(x + s, y + s * 0.8), P(x - s, y + s * 0.8), close: true, fill: black, stroke: none) }
    else { draw.line(P(x, y + s), P(x + s, y - s * 0.8), P(x - s, y - s * 0.8), close: true, fill: black, stroke: none) }
  }
  let open-dia(x, y, s: 5) = draw.line(P(x, y - s), P(x + s, y), P(x, y + s), P(x - s, y), close: true, fill: white, stroke: black + 0.7pt)
  let fill-dia(x, y, s: 5) = draw.line(P(x, y - s), P(x + s, y), P(x, y + s), P(x - s, y), close: true, fill: black, stroke: none)

  // x=61：IF 钢
  circ(pxC(61), pyC(3.9), 3.2, fill: black, stroke: none)
  circ(pxC(61.6), pyC(3.6), 3.2, fill: white, stroke: black + 0.7pt)
  // x=73：Fe-C(0.0021%)
  rect(pxC(73) - 3.3, pyC(5.55) - 3.3, pxC(73) + 3.3, pyC(5.55) + 3.3, fill: black, stroke: none)
  rect(pxC(73.5) - 3.3, pyC(5.25) - 3.3, pxC(73.5) + 3.3, pyC(5.25) + 3.3, fill: white, stroke: black + 0.7pt)
  // x=83：Fe-C(0.0063%)
  fill-dia(pxC(83), pyC(6.22))
  open-dia(pxC(83), pyC(5.82))
  // x=105：Fe-C(0.0112%)
  fill-tri(pxC(105), pyC(7.08), up: true)
  open-tri(pxC(105), pyC(6.85), up: true)
  // x=127：Fe-C(0.017%)
  fill-tri(pxC(127), pyC(8.12), up: false)
  open-tri(pxC(127), pyC(7.9), up: false)

  // 图例框
  rect(727, 28, 947, 122, fill: white, stroke: black + 0.6pt)
  txt(760, 47, [IF 钢], size: 6.2pt)
  txt(740, 62, [Fe-C(0.0021%)], size: 6.2pt, anchor: "west")
  txt(740, 77, [Fe-C(0.0063%)], size: 6.2pt, anchor: "west")
  txt(740, 92, [Fe-C(0.0112%)], size: 6.2pt, anchor: "west")
  txt(740, 107, [Fe-C(0.017%)], size: 6.2pt, anchor: "west")
  txt(808, 34, [未断裂], size: 6.2pt)
  txt(908, 34, [断裂], size: 6.2pt)
  let lx1 = 834
  let lx2 = 915
  let lys = (48, 64, 79, 94, 109)
  circ(lx1, lys.at(0), 3.2, fill: white, stroke: black + 0.7pt)
  circ(lx2, lys.at(0), 3.2, fill: black, stroke: none)
  rect(959, 30, 982, 50, fill: white, stroke: none)
  txt(968, 42, [(c)], size: 10pt)
  for i in range(1, 5) {
    let y = lys.at(i)
    if i == 1 {
      rect(lx1 - 3, y - 3, lx1 + 3, y + 3, fill: white, stroke: black + 0.7pt)
      rect(lx2 - 3, y - 3, lx2 + 3, y + 3, fill: black, stroke: none)
    }
    if i == 2 { open-dia(lx1, y); fill-dia(lx2, y) }
    if i == 3 { open-tri(lx1, y, up: true); fill-tri(lx2, y, up: true) }
    if i == 4 { open-tri(lx1, y, up: false); fill-tri(lx2, y, up: false) }
  }
  txt(790, 270, [Murakami 预测：], size: 6pt)
  draw.line(P(898, 270), P(942, 270), stroke: black + 0.7pt)
})
