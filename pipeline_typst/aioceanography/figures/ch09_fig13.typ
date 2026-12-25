// =====================================================================
// 图 ch09_fig13 —— 1998~2018 年各月 ΔfCO2 气候态（7×3 小面板网格）
// 原图 890×1396：每个面板为 12 个月曲线，细灰线为各年，粗彩色线为该年，
// 颜色由浅绿（1998）渐变到深蓝（2018）；y 轴 ΔfCO2（-1.5~0.5）
// 注：各月曲线形态按原图典型位置用解析式生成，单年线为近似重绘
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 890
#let H = 1396
#let wcm = 11.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")

// 年颜色：1998（浅绿）→ 2018（深蓝）
#let ycol(yr) = {
  let t = (yr - 1998) / 20
  rgb(int(calc.round(110 + 10 * t)), int(calc.round(190 - 70 * t)), int(calc.round(140 - 10 * t)))
}

// 单年曲线形状：冬季低、盛夏（6-8 月）高，形态随年份缓慢演化
#let shape(month, yr) = {
  let t = (yr - 1998) / 20
  let m = month
  // 基础季节形态
  let base = -0.75 + 0.75 * calc.exp(-((m - 7) / 3.4) * ((m - 7) / 3.4))
  // 秋冬下降
  let drop = -0.55 * (if m >= 8 { (m - 8) / 4 } else { 0 })
  let winter = -0.35 * (if m <= 2 { 1 - (m - 1) / 3 } else { 0 })
  // 年际演变：1998 峰略高，后期整体略低
  let yrshift = -0.25 * t
  // 夏季 "尖峰" 变化
  let peakshape = 0.55 * calc.exp(-((m - (if yr < 2002 { 6.5 } else if yr < 2007 { 6.2 } else if yr < 2013 { 7.0 } else { 7.0 })) / 1.3) * ((m - (if yr < 2002 { 6.5 } else if yr < 2007 { 6.2 } else if yr < 2013 { 7.0 } else { 7.0 })) / 1.3)) * (0.5 + 0.3 * calc.sin(yr * 1.3deg))
  base + drop + winter + yrshift + peakshape
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 7 行 × 3 列小面板
  let ncol = 3
  let nrow = 7
  let pw = 262
  let ph = 166
  let gapx = 14
  let gapy = 14
  let ox = 56
  let oy = 10
  let months = ("1月", "3月", "5月", "7月", "9月", "11月")
  // 面板 y 映射：-1.5 ~ 0.5
  let Yof(y0, yy) = y0 + ph - (yy + 1.5) / 2.0 * ph
  // 面板 x 映射：1~12 月
  let Xof(x0, m) = x0 + (m - 1) / 11 * pw

  for idx in range(21) {
    let yr = 1998 + idx
    let r = calc.floor(idx / 3)
    let c = calc.rem(idx, 3)
    let x0 = ox + c * (pw + gapx)
    let y0 = oy + r * (ph + gapy)
    // 面板边框与网格
    rect(x0, y0, x0 + pw, y0 + ph, fill: white, stroke: 0.4pt)
    for gv in (-1.5, -1, -0.5, 0, 0.5) {
      ln(((x0, Yof(y0, gv)), (x0 + pw, Yof(y0, gv))), stroke: (paint: rgb("#e8e8e8"), thickness: 0.35pt))
    }
    // 灰色背景线：所有其他年份
    for y2 in range(1998, 2019) {
      if y2 == yr { continue }
      let pts = ()
      for m in range(1, 13) {
        // 加入确定性扰动（不同年差异）
        let noise = 0.22 * calc.sin((y2 * 0.7 + m * 0.9) * 100deg) + 0.16 * calc.sin((y2 * 1.7 - m * 0.5) * 100deg)
        let val = calc.max(-1.5, calc.min(0.45, shape(m, y2) + noise))
        pts.push((Xof(x0, m), Yof(y0, val)))
      }
      ln(pts, stroke: (paint: rgb("#8a8a8a"), thickness: 0.45pt))
    }
    // 粗彩色线：当前年份
    let pts = ()
    for m in range(1, 13) {
      let val = shape(m, yr)
      pts.push((Xof(x0, m), Yof(y0, val)))
    }
    ln(pts, stroke: (paint: ycol(yr), thickness: 2.0pt))
    // 年份标签（右上）
    txt(x0 + pw - 6, y0 + 12, str(yr), size: 6.5pt, weight: "bold", anchor: "east")
    // 左侧 y 轴刻度（仅第一列）
    if c == 0 {
      let yl = ("0.0", "-0.5", "-1.0", "-1.5")
      for i in range(4) {
        let v = -0.5 * i
        txt(x0 - 4, Yof(y0, v), yl.at(i), size: 5.8pt, anchor: "east")
      }
      draw.content(P(10, y0 + ph / 2), anchor: "center", text(size: 8pt, rotate(-90deg, reflow: true)[Δf$"CO"_2$]))
    }
    // 底部月份刻度（仅最后一行）
    if r == nrow - 1 {
      for i in range(6) {
        let m = 1 + i * 2.2
        txt(Xof(x0, m), y0 + ph + 10, months.at(i), size: 5.8pt)
      }
    }
  }
})
