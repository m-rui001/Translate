// =====================================================================
// 图 ch09_fig09 —— 1998~2018 年 pCO2 长期变化（a 月平均，b 年平均）
// 原图 923×310：a 绿色月序列（季节振荡 + 上升趋势）；b 蓝色年序列（2000~2018）
// 数据曲线按原图趋势与幅度以解析式生成近似重绘
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 310
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

// 面板 a 月序列：1998~2018，共 252 个月；基准 354，线性趋势 +8.5/年 到 378，季节振幅 ~1.5
#let X(a, x0, x1, yr) = x0 + (yr - 1998) / 20 * (x1 - x0)
#let Ya(y0, y1, v) = y1 - (v - 354) / 26 * (y1 - y0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 a：月 =================
  let ax0 = 56; let ax1 = 430; let ay0 = 26; let ay1 = 258
  rect(ax0, ay0, ax1, ay1, fill: white, stroke: 0.7pt)
  for v in (355, 360, 365, 370, 375) {
    let y = Ya(ay0, ay1, v)
    ln(((ax0, y), (ax1, y)), stroke: (paint: rgb("#dddddd"), thickness: 0.5pt))
    txt(ax0 - 6, y, str(v), size: 7pt, anchor: "east")
  }
  for yr in (1999, 2004, 2009, 2014) {
    let x = X(ax0, ax0, ax1, yr)
    ln(((x, ay1), (x, ay1 + 4)), stroke: 0.6pt)
    txt(x, ay1 + 12, str(yr), size: 7pt)
  }
  draw.content(P(18, (ay0 + ay1) / 2), anchor: "center", text(size: 8.5pt, rotate(-90deg, reflow: true)[$"pCO"_2$(μatm)]))
  txt((ax0 + ax1) / 2, ay1 + 30, [年份], size: 8.5pt)
  // 月序列折线
  let pts = ()
  for m in range(252) {
    let yr = 1998 + m / 12
    let base = 354.5 + 1.12 * (yr - 1998) + 0.05 * (yr - 1998) * (yr - 1998) * 0.08
    // 每年峰值在 8 月附近
    let season = 1.3 * calc.sin((m / 12 * 360 - 220) * 1deg) + 0.5 * calc.sin((m / 12 * 720) * 1deg)
    let v = base + season + 0.25 * calc.sin(m * 1.7deg)
    pts.push((X(ax0, ax0, ax1, yr), Ya(ay0, ay1, v)))
  }
  ln(pts, stroke: (paint: rgb("#2e8b2e"), thickness: 0.9pt))
  // 图例
  ln(((ax0 + 12, ay0 + 14), (ax0 + 40, ay0 + 14)), stroke: (paint: rgb("#2e8b2e"), thickness: 1pt))
  txt(ax0 + 46, ay0 + 14, [月], size: 7.5pt, anchor: "west")
  txt(20, 14, [a], size: 10pt, weight: "bold")

  // ================= 面板 b：年 =================
  let bx0 = 520; let bx1 = 900; let by0 = 26; let by1 = 258
  rect(bx0, by0, bx1, by1, fill: white, stroke: 0.7pt)
  for v in (357.5, 360, 362.5, 365, 367.5, 370, 372.5, 375) {
    let y = by1 - (v - 357.5) / 18.5 * (by1 - by0)
    ln(((bx0, y), (bx1, y)), stroke: (paint: rgb("#dddddd"), thickness: 0.5pt))
    txt(bx0 - 6, y, str(v), size: 6.5pt, anchor: "east")
  }
  for yr in (2000, 2005, 2010, 2015) {
    let x = bx0 + (yr - 1998) / 20 * (bx1 - bx0)
    ln(((x, by1), (x, by1 + 4)), stroke: 0.6pt)
    txt(x, by1 + 12, str(yr), size: 7pt)
  }
  draw.content(P(482, (by0 + by1) / 2), anchor: "center", text(size: 8.5pt, rotate(-90deg, reflow: true)[$"pCO"_2$(μatm)]))
  txt((bx0 + bx1) / 2, by1 + 30, [年份], size: 8.5pt)
  // 年序列折线（1999~2018）
  let annual = (357.0, 357.6, 358.2, 359.2, 360.3, 361.6, 362.4, 362.8, 363.0, 363.3, 363.4, 363.7, 364.1, 364.8, 365.8, 367.0, 368.3, 369.6, 370.9, 372.2, 373.2, 373.4, 373.6, 374.6, 375.6)
  let bpts = ()
  for i in range(annual.len()) {
    let yr = 1999 + i
    bpts.push((bx0 + (yr - 1998) / 20 * (bx1 - bx0), by1 - (annual.at(i) - 357.5) / 18.5 * (by1 - by0)))
  }
  ln(bpts, stroke: (paint: rgb("#1f77b4"), thickness: 1.1pt))
  // 图例
  ln(((bx0 + 12, by0 + 10), (bx0 + 40, by0 + 10)), stroke: (paint: rgb("#1f77b4"), thickness: 1pt))
  txt(bx0 + 46, by0 + 10, [年], size: 7.5pt, anchor: "west")
  txt(478, 14, [b], size: 10pt, weight: "bold")
})
