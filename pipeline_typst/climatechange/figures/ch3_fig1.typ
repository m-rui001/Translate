// =====================================================================
// 图 3-1 —— 过去约 2000 年的气候强迫机制
// 原图：figures/ch3_fig1.png（1200×815）
// A 火山强迫（灰色 GVF 冰芯记录 + 紫色 NSSS）
// B 太阳强迫（橙色 TSI + 黑色 太阳黑子数，标注五段极小期）
// C 温室气体强迫（蓝色 CH₄ + 绿色 CO₂，标注工业革命起点）
// 三条曲线均为按原图形态逐段构造的确定性折线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 815
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.07cm, height: 11.03cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.2pt, lang: "zh", region: "cn")

#let c-gray = rgb("#7c7c7c")
#let c-purple = rgb("#6a3d8f")
#let c-orange = rgb("#e07b28")
#let c-blue = rgb("#2c5fa8")
#let c-green = rgb("#3a9a4a")
#let frame = rgb("#555555")
#let x0 = 100
#let x1 = 1155
#let X(t) = x0 + t * (x1 - x0) / 2000.0

// 由 (年份, 数值) 事件表叠加确定性涨落生成时间序列
#let pulse(t, list) = {
  let v = 0.0
  for p in list {
    // 高斯型脉冲
    v += p.at(1) * calc.exp(-0.5 * calc.pow((t - p.at(0)) / p.at(2), 2))
  }
  v
}
#let wiggle(t, seed1, seed2) = {
  0.55 * calc.sin(t * 0.037 + seed1) + 0.35 * calc.sin(t * 0.093 + seed2) + 0.22 * calc.sin(t * 0.191 + seed1 * 2)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ======================= 面板 A：火山强迫 =======================
  let a-top = 38
  let a-bot = 268
  ln((x0, a-top), (x0, a-bot), stroke: st(frame, 0.9pt))
  ln((x0, a-bot), (x1, a-bot), stroke: st(frame, 0.9pt))
  ln((x1, a-top), (x1, a-bot), stroke: st(frame, 0.9pt))
  ln((x0, a-top), (x1, a-top), stroke: st(frame, 0.9pt))
  let YA(v) = a-top + (-v) * (a-bot - a-top) / 70.0
  let YR(v) = a-bot - v * (a-bot - a-top) / 180.0
  for v in range(0, -71, step: -10) {
    ln((x0, YA(v)), (x0 - 5, YA(v)), stroke: st(frame, 0.6pt))
    txt(x0 - 9, YA(v), str(v), size: 6.0pt, anchor: "east")
  }
  for v in range(0, 181, step: 20) {
    ln((x1, YR(v)), (x1 + 5, YR(v)), stroke: st(frame, 0.6pt))
    txt(x1 + 9, YR(v), str(v), size: 6.0pt, anchor: "west")
  }
  for t in range(0, 2001, step: 200) {
    ln((X(t), a-bot), (X(t), a-bot + 5), stroke: st(frame, 0.5pt))
    txt(X(t), a-bot + 15, str(t), size: 5.8pt)
  }
  txt(34, (a-top + a-bot) / 2, [GVF（W/m²）], size: 6.8pt, angle: 90deg)
  txt(1182, (a-top + a-bot) / 2, [NSSS（NG/G）], size: 6.8pt, fill: c-purple, angle: 90deg)
  txt(105, 16, [A. 火山强迫], size: 9.4pt, anchor: "west")

  // 三次著名喷发的高亮黄带
  rect(X(1240), a-top, X(1290), a-bot, fill: rgb("#f2d96b").transparentize(55%), stroke: none)
  rect(X(1435), a-top, X(1475), a-bot, fill: rgb("#f2d96b").transparentize(55%), stroke: none)
  rect(X(1805), a-top, X(1835), a-bot, fill: rgb("#f2d96b").transparentize(55%), stroke: none)
  txt(X(1265), 12, [喀拉喀托火山，], size: 7.2pt)
  txt(X(1265), 28, [13 世纪], size: 7.2pt)
  txt(X(1455), 12, [喀拉喀托火山，], size: 7.2pt)
  txt(X(1455), 28, [15 世纪], size: 7.2pt)
  txt(X(1820), 12, [坦博拉火山，], size: 7.2pt)
  txt(X(1820), 28, [1815], size: 7.2pt)

  // GVF 灰色曲线（冰芯火山气溶胶）：-2 为基线，脉冲向下
  let gvf-events = ((340, -8, 12), (560, -9, 10), (700, -12, 12), (820, -8, 8), (900, -13, 14), (1130, -9, 12), (1180, -8, 10), (1258, -30, 14), (1280, -10, 10), (1450, -30, 12), (1600, -9, 10), (1690, -15, 12), (1783, -14, 9), (1815, -28, 8), (1883, -12, 7), (1902, -8, 6), (1963, -8, 6), (1982, -12, 6), (1991, -13, 6))
  let gpts = ()
  for t in range(0, 2000, step: 4) {
    let v = -2 - pulse(t, gvf-events) + 1.4 * calc.sin(t * 0.21) + 0.9 * calc.sin(t * 0.47 + 1)
    gpts.push((X(t), YA(v)))
  }
  pl(gpts, stroke: st(c-gray, 1.0pt))

  // NSSS 紫色曲线：0–15 基线，喷发时向上脉冲
  let nss-events = ((1175, 40, 6), (1258, 130, 10), (1280, 24, 8), (1450, 110, 9), (1815, 120, 7), (1202, 20, 5), (1235, 20, 5), (1300, 22, 6))
  let npts = ()
  for t in range(0, 2000, step: 2) {
    let v = 8 + 3 * calc.sin(t * 0.13) + 2.5 * calc.sin(t * 0.41 + 2) + pulse(t, nss-events)
    npts.push((X(t), YR(v)))
  }
  pl(npts, stroke: st(c-purple, 1.0pt))

  // 图例
  ln((112, 112), (142, 112), stroke: st(c-gray, 1.2pt))
  txt(150, 112, [冰芯中的全球火山强迫（GVF；火山气溶胶）], size: 7.4pt, anchor: "west")
  ln((112, 140), (142, 140), stroke: st(c-purple, 1.2pt))
  txt(150, 140, [南极冰芯中的非海盐硫酸盐（NSSS）], size: 7.4pt, anchor: "west")

  // ======================= 面板 B：太阳强迫 =======================
  let b-top = 338
  let b-bot = 567
  ln((x0, b-top), (x0, b-bot), stroke: st(frame, 0.9pt))
  ln((x0, b-bot), (x1, b-bot), stroke: st(frame, 0.9pt))
  ln((x1, b-top), (x1, b-bot), stroke: st(frame, 0.9pt))
  ln((x0, b-top), (x1, b-top), stroke: st(frame, 0.9pt))
  let YB(v) = b-bot - (v + 3) * (b-bot - b-top) / 3.5
  let YS(v) = b-bot - v * (b-bot - b-top) / 140.0
  for i in range(0, 8) {
    let v = i * 0.5 - 3.0
    if i > 0 { ln((x0, YB(v)), (x0 - 5, YB(v)), stroke: st(frame, 0.6pt)) }
    txt(x0 - 9, YB(v), if v == 0.0 { "0" } else { str(calc.round(v, digits: 1)) }, size: 6.0pt, anchor: "east")
  }
  for v in range(0, 141, step: 20) {
    ln((x1, YS(v)), (x1 + 5, YS(v)), stroke: st(frame, 0.6pt))
    txt(x1 + 9, YS(v), str(v), size: 6.0pt, anchor: "west")
  }
  txt(34, (b-top + b-bot) / 2, [TSI（W/m²）], size: 6.8pt, fill: c-orange, angle: 90deg)
  txt(1182, (b-top + b-bot) / 2, [太阳黑子数], size: 6.8pt, angle: 90deg)
  txt(105, 316, [B. 太阳强迫], size: 9.4pt, anchor: "west")

  // 五段太阳活动极小期（蓝色竖带）
  let minima = ((1050, 1080, "Oort,", "1050"), (1300, 1330, "Wolf,", "1320"), (1400, 1540, "Spoerer,", "1400–1540"), (1645, 1715, "Maunder,", "1645–1715"), (1790, 1830, "Dalton,", "1790–1830"))
  for m in minima {
    rect(X(m.at(0)), b-top, X(m.at(1)), b-bot, fill: rgb("#a9bfd8").transparentize(45%), stroke: none)
    let cx = (X(m.at(0)) + X(m.at(1))) / 2
    txt(cx, b-top - 16, m.at(2), size: 6.4pt)
    txt(cx, b-top - 2, m.at(3), size: 6.4pt)
  }
  // TSI 橙色曲线：约 -1.0 基准的缓慢波动
  let tsi-pts = ()
  for t in range(0, 2000, step: 4) {
    let v = -0.8 + 0.42 * calc.sin(t * 0.012 + 0.4) + 0.28 * calc.sin(t * 0.031 + 1.2) - 0.32 * pulse(t, ((1050, 1, 60), (1300, 1, 70), (1460, 1, 70), (1680, 1, 60), (1800, 1, 60)))
    tsi-pts.push((X(t), YB(v)))
  }
  pl(tsi-pts, stroke: st(c-orange, 1.2pt))
  // 太阳黑子数黑色曲线：11 年周期，极小期压到 0
  let sn-pts = ()
  for t in range(0, 2000, step: 1) {
    let cyc = 0.5 + 0.5 * calc.sin(t * 2 * calc.pi / 11.0)
    let amp = 55 + 15 * calc.sin(t * 0.01)
    let v = amp * calc.pow(cyc, 1.8) + 6
    // 五段极小期压低
    for m in minima {
      if t >= m.at(0) and t <= m.at(1) { v = v * 0.15 + 1 }
    }
    // 现代略有记录峰
    sn-pts.push((X(t), YS(v)))
  }
  pl(sn-pts, stroke: st(ink, 1.1pt))

  // 图例
  ln((112, 395), (142, 395), stroke: st(c-orange, 1.2pt))
  txt(150, 395, [太阳总辐照度（TSI）], size: 7.4pt, anchor: "west")
  ln((112, 425), (142, 425), stroke: st(ink, 1.2pt))
  txt(150, 425, [太阳黑子数], size: 7.4pt, anchor: "west")

  // ======================= 面板 C：温室气体强迫 =======================
  let c-top = 600
  let c-bot = 763
  ln((x0, c-top), (x0, c-bot), stroke: st(frame, 0.9pt))
  ln((x0, c-bot), (x1, c-bot), stroke: st(frame, 0.9pt))
  ln((x1, c-top), (x1, c-bot), stroke: st(frame, 0.9pt))
  ln((x0, c-top), (x1, c-top), stroke: st(frame, 0.9pt))
  let YC(v) = c-bot - (v - 550) * (c-bot - c-top) / 1200.0
  let YD(v) = c-bot - (v - 250) * (c-bot - c-top) / 90.0
  for v in range(550, 1751, step: 200) {
    ln((x0, YC(v)), (x0 - 5, YC(v)), stroke: st(frame, 0.6pt))
    txt(x0 - 9, YC(v), str(v), size: 6.0pt, anchor: "east")
  }
  for v in range(250, 341, step: 10) {
    ln((x1, YD(v)), (x1 + 5, YD(v)), stroke: st(frame, 0.6pt))
    txt(x1 + 9, YD(v), str(v), size: 6.0pt, anchor: "west")
  }
  for t in range(0, 2001, step: 200) {
    ln((X(t), c-bot), (X(t), c-bot + 5), stroke: st(frame, 0.5pt))
    txt(X(t), c-bot + 15, str(t), size: 5.8pt)
  }
  txt(X(1000), c-bot + 32, [年份], size: 7.6pt)
  txt(38, (c-top + c-bot) / 2, [CH₄（nmol/mol）], size: 6.4pt, fill: c-blue, angle: 90deg)
  txt(1174, (c-top + c-bot) / 2, [CO₂（ppm）], size: 6.4pt, fill: c-green, angle: 90deg)
  txt(105, 580, [C. 温室气体强迫], size: 9.4pt, anchor: "west")

  // 工业革命起点（1800 年）后的淡橙色填充
  rect(X(1800), c-top, X(2000), c-bot, fill: rgb("#f6d5b8").transparentize(30%), stroke: none)
  ln((X(1800), c-top), (X(1800), c-bot), stroke: st(luma(100), 0.7pt, dash: "dashed"))
  txt(X(1800) + 8, c-top + 14, [开始], size: 6.6pt, anchor: "west")
  txt(X(1800) + 8, c-top + 30, [工业], size: 6.6pt, anchor: "west")
  txt(X(1800) + 8, c-top + 46, [革命], size: 6.6pt, anchor: "west")

  // CH₄ 蓝色曲线（左轴）：约 650，1800 后快速上升至 1750 附近
  let ch4-pts = ()
  for t in range(0, 2000, step: 4) {
    let v = 620 + 24 * calc.sin(t * 0.011 + 0.5) + 12 * calc.sin(t * 0.027) + 8 * calc.sin(t * 0.06 + 1)
    if t > 1750 { v = 620 + 24 * calc.sin(t * 0.011 + 0.5) + 70 * calc.exp((t - 1750) / 60) }
    ch4-pts.push((X(t + 2), YC(v)))
  }
  pl(ch4-pts, stroke: st(c-blue, 1.2pt))
  // CO₂ 绿色曲线（右轴）：约 280 ppm，1800 后升至 330
  let co2-pts = ()
  for t in range(0, 2000, step: 4) {
    let v = 280 + 4 * calc.sin(t * 0.008 + 1) + 2 * calc.sin(t * 0.03)
    if t > 1770 { v = 280 + 55 * calc.pow(calc.max(0, (t - 1770) / 230), 2.2) }
    co2-pts.push((X(t + 2), YD(v)))
  }
  pl(co2-pts, stroke: st(c-green, 1.2pt))

  // 图例
  ln((140, 640), (170, 640), stroke: st(c-blue, 1.2pt))
  txt(178, 640, [甲烷（CH₄）], size: 7.4pt, fill: c-blue, anchor: "west")
  ln((140, 668), (170, 668), stroke: st(c-green, 1.2pt))
  txt(178, 668, [二氧化碳（CO₂）], size: 7.4pt, fill: c-green, anchor: "west")
})
