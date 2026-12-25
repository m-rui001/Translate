// 图 18.23　电子俘获/转移电离反应的反冲离子动量谱（左）与 Q 值谱（右）
// 左：(a) 0.25 MeV He²⁺+He→He¹⁺(n)+He¹⁺(n')；(b) 1 MeV 同反应，p∥R 多峰分解
// 右：Ne¹⁰⁺+He→Ne⁹⁺+He⁺（上）与 Ar¹⁸⁺+He→Ar¹⁷⁺+He⁺（下）的 Q 值谱及 n 分量拟合
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1370
#let H = 926
#let w-cm = 15
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.0pt, lang: "zh", region: "cn")
// 像素坐标 → 画布坐标（左上原点，y 向下）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gray = rgb("#777777")

// 高斯峰（像素坐标：x 中心、像素宽度 sigma、像素高度 amp）
#let gauss-px(x, c, s, a) = a * calc.exp(-0.5 * ((x - c) / s) * ((x - c) / s))

#context canvas({
  // 满幅白色底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 左列 (a)(b)：p∥R 谱 =====================
  // 坐标框：(a) y 10.5–422.5；(b) y 422.5–835.5；x 42.5–663.5
  draw.rect(P(42.5, 10.5), P(663.5, 422.5), stroke: 1.4pt + ink, fill: none)
  draw.rect(P(42.5, 422.5), P(663.5, 835.5), stroke: 1.4pt + ink, fill: none)
  // x 轴映射：p=-3 在 42.5，p=0 在 507，155 px/单位
  let xp(p) = 507 + 155 * p
  // x 刻度与标注（两面板下边与 (a) 顶边）
  for k in range(0, 41) {
    let p = -3 + 0.1 * k
    let x = xp(p)
    if x > 44 and x < 662 {
      let L = if calc.rem(k, 10) == 0 { 12 } else if calc.rem(k, 5) == 0 { 8 } else { 4 }
      draw.line(P(x, 835.5), P(x, 835.5 - L), stroke: 0.8pt + ink)
      draw.line(P(x, 422.5), P(x, 422.5 + L), stroke: 0.8pt + ink)
      draw.line(P(x, 10.5), P(x, 10.5 + L), stroke: 0.8pt + ink)
    }
  }
  for k in range(0, 5) {
    let p = -3 + k
    draw.content(P(xp(p), 846), text(size: 8pt)[#p], anchor: "north")
  }
  // y 轴刻度（左右两侧，无数字）
  for (t, b) in ((10.5, 422.5), (422.5, 835.5)) {
    for k in range(0, 20) {
      let y = t + 14 + k * 21
      if y < b - 4 {
        draw.line(P(42.5, y), P(42.5 + 8, y), stroke: 0.8pt + ink)
        draw.line(P(663.5, y), P(663.5 - 8, y), stroke: 0.8pt + ink)
      }
    }
  }
  // 轴标题
  draw.content(P(20, 285), text(size: 8.4pt, rotate(-90deg, reflow: true)[计数（任意单位）]))
  draw.content(P(20, 690), text(size: 8.4pt, rotate(-90deg, reflow: true)[计数（任意单位）]))
  draw.content(P(505, 858), text(size: 8.6pt)[$p_(parallel R)$ (a.u.)], anchor: "north")

  // ---------------- 面板 (a) ----------------
  let ba = 399
  let ca = (253, 431, 462, 538)
  let sa = (26, 28, 12, 22)
  let aa = (252, 295, 106, 13)
  let total-a(x) = {
    let s = 0
    for i in range(0, 4) { s += gauss-px(x, ca.at(i), sa.at(i), aa.at(i)) }
    s
  }
  // 各分解峰（细实线）
  for i in range(0, 4) {
    let pts = ()
    for k in range(0, 130) {
      let x = 50 + k * 4.7
      pts.push((x, ba - gauss-px(x, ca.at(i), sa.at(i), aa.at(i))))
    }
    if i == 1 {
      // 主峰贯穿整个面板高度，单独绘制
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + ink)
  }
  // 总拟合曲线（粗）
  let tp = ()
  for k in range(0, 130) {
    let x = 50 + k * 4.7
    tp.push((x, ba - total-a(x)))
  }
  draw.line(..tp.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt + ink)
  // 数据点（空心/实心圆）
  for k in range(0, 62) {
    let x = 62 + k * 9.7
    let y = ba - total-a(x) + 2.2 * calc.sin(k * 1.9)
    let filled = (x > 252 and x < 306) or (x > 398 and x < 480)
    draw.circle(P(x, y), radius: 4.0 * u, fill: if filled { ink } else { white }, stroke: 1.2pt + ink)
  }
  // 面板 (a) 文字
  draw.content(P(125, 42), text(size: 8pt)[0.25 MeV  He#super[2+] + He #sym.arrow.r He#super[1+] (n) + He#super[1+] (n')], anchor: "west")
  draw.content(P(638, 40), text(size: 10.5pt)[(a)], anchor: "center")
  draw.content(P(278, 181), text(size: 7.4pt)[(1,2)&(2,1)], anchor: "west")
  draw.content(P(202, 248), text(size: 7.4pt)[(n,n')=], anchor: "west")
  draw.content(P(206, 281), text(size: 7.4pt)[(1,1)], anchor: "west")
  draw.content(P(478, 282), text(size: 7.4pt)[(1,$>= 3$)&($>= 3$,1)], anchor: "west")
  draw.content(P(540, 355), text(size: 7.4pt)[($>= 2$,$>= 2$)], anchor: "west")
  draw.content(P(125, 297), text(size: 7.4pt)[0.26a.u.], anchor: "west")
  draw.content(P(128, 330), text(size: 7.4pt)[FWHM], anchor: "west")
  // FWHM 双箭头
  draw.line(P(240, 303), P(336, 303), stroke: 1.0pt + ink)
  draw.line(P(338, 303), P(326, 298), P(326, 308), stroke: 1.0pt + ink, close: true, fill: ink)
  draw.line(P(418, 322), P(348, 322), stroke: 1.0pt + ink)
  draw.line(P(346, 322), P(358, 317), P(358, 327), stroke: 1.0pt + ink, close: true, fill: ink)
  // 顶部括号（虚线与实线）
  draw.line(P(430, 78), P(586, 78), stroke: 0.9pt + ink, dash: (5pt, 3pt))
  draw.line(P(430, 78), P(443, 73), P(443, 83), stroke: 0.9pt + ink, close: true, fill: ink)
  draw.line(P(588, 66), P(588, 96), stroke: 1.2pt + ink)
  draw.line(P(588, 66), P(752, 66), stroke: 1.2pt + ink)
  draw.line(P(752, 58), P(752, 74), stroke: 1.2pt + ink)
  draw.line(P(598, 96), P(650, 96), stroke: 0.9pt + ink, dash: (4pt, 2pt))
  draw.circle(P(650, 96), radius: 3.0 * u, fill: ink, stroke: none)

  // ---------------- 面板 (b) ----------------
  let bb = 820
  let cb = (209, 283, 309, 378)
  let sb = (21, 19, 13, 27)
  let ab = (305, 265, 85, 42)
  let total-b(x) = {
    let s = 0
    for i in range(0, 4) { s += gauss-px(x, cb.at(i), sb.at(i), ab.at(i)) }
    s
  }
  for i in range(0, 4) {
    let pts = ()
    for k in range(0, 130) {
      let x = 50 + k * 4.7
      pts.push((x, bb - gauss-px(x, cb.at(i), sb.at(i), ab.at(i))))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + ink)
  }
  let tpb = ()
  for k in range(0, 130) {
    let x = 50 + k * 4.7
    tpb.push((x, bb - total-b(x)))
  }
  draw.line(..tpb.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt + ink)
  for k in range(0, 62) {
    let x = 62 + k * 9.7
    let y = bb - total-b(x) + 2.2 * calc.sin(k * 2.1)
    let filled = (x > 196 and x < 248) or (x > 266 and x < 322)
    draw.circle(P(x, y), radius: 4.0 * u, fill: if filled { ink } else { white }, stroke: 1.2pt + ink)
  }
  // 面板 (b) 文字
  draw.content(P(135, 452), text(size: 8pt)[1 MeV  He#super[2+] + He #sym.arrow.r He#super[1+] (n) + He#super[1+] (n')], anchor: "west")
  draw.content(P(638, 452), text(size: 10.5pt)[(b)], anchor: "center")
  draw.content(P(78, 515), text(size: 7.4pt)[(n,n')=(1,1)], anchor: "west")
  draw.content(P(312, 620), text(size: 7.4pt)[(1,$>= 2$)&($>= 2$,1)], anchor: "west")
  draw.content(P(330, 748), text(size: 7.4pt)[(1,$>= 3$)&($>= 3$,1)], anchor: "west")
  draw.content(P(362, 782), text(size: 7.4pt)[($>= 2$,$>= 2$)], anchor: "west")
  // 顶部括号
  draw.line(P(205, 497), P(255, 497), stroke: 0.9pt + ink, dash: (5pt, 3pt))
  draw.line(P(205, 497), P(218, 492), P(218, 502), stroke: 0.9pt + ink, close: true, fill: ink)
  draw.line(P(258, 480), P(258, 515), stroke: 1.2pt + ink)
  draw.line(P(258, 480), P(505, 480), stroke: 1.2pt + ink)
  draw.line(P(505, 472), P(505, 488), stroke: 1.2pt + ink)
  draw.line(P(262, 512), P(350, 512), stroke: 0.9pt + ink, dash: (4pt, 2pt))
  draw.line(P(350, 512), P(337, 507), P(337, 517), stroke: 0.9pt + ink, close: true, fill: ink)
  draw.circle(P(262, 500), radius: 3.0 * u, fill: ink, stroke: none)

  // ===================== 右列：Q 值谱 =====================
  // 坐标框：x 818–1340.5；上 y 26.5–436.5；下 y 436.5–849
  draw.rect(P(818, 26.5), P(1340.5, 436.5), stroke: 1.2pt + ink, fill: none)
  draw.rect(P(818, 436.5), P(1340.5, 849), stroke: 1.2pt + ink, fill: none)
  // Q 映射：Q=-20 在 818.5，3.16 px/eV
  let xq(q) = 818.5 + 3.16 * (q + 20)
  // x 刻度（底部与两面板分界）
  for k in range(-2, 14) {
    let q = 20 * k
    let x = xq(q)
    if x > 820 and x < 1339 {
      draw.line(P(x, 849), P(x, 849 - 12), stroke: 0.8pt + ink)
      draw.line(P(x, 436.5), P(x, 436.5 - 10), stroke: 0.8pt + ink)
      if q >= -20 and q <= 140 {
        draw.content(P(x, 860), text(size: 7.4pt)[#q], anchor: "north")
      }
    }
    // 小刻度
    for j in range(1, 4) {
      let xm = xq(q + 5 * j)
      if xm > 820 and xm < 1339 {
        draw.line(P(xm, 849), P(xm, 849 - 6), stroke: 0.7pt + ink)
        draw.line(P(xm, 436.5), P(xm, 436.5 - 5), stroke: 0.7pt + ink)
      }
    }
  }
  // 上图 y 轴：0（436）–4000（26.5），0.1025 px/count
  for k in range(0, 9) {
    let y = 436 - k * 51.3
    draw.line(P(818, y), P(818 + 11, y), stroke: 0.8pt + ink)
    draw.line(P(1340.5, y), P(1340.5 - 8, y), stroke: 0.8pt + ink)
    draw.content(P(812, y), text(size: 7.4pt)[#(k * 500)], anchor: "east")
    // 小刻度
    draw.line(P(818, y - 25.6), P(818 + 6, y - 25.6), stroke: 0.7pt + ink)
  }
  // 下图 y 轴：0（838）–400，0.915 px/count
  for k in range(0, 5) {
    let y = 838 - k * 91.5
    draw.line(P(818, y), P(818 + 11, y), stroke: 0.8pt + ink)
    draw.line(P(1340.5, y), P(1340.5 - 8, y), stroke: 0.8pt + ink)
    draw.content(P(812, y), text(size: 7.4pt)[#(k * 100)], anchor: "east")
    for j in range(1, 4) {
      draw.line(P(818, y - j * 22.9), P(818 + 6, y - j * 22.9), stroke: 0.7pt + ink)
    }
  }
  // 轴标题
  draw.content(P(762, 232), text(size: 8.4pt, rotate(-90deg, reflow: true)[计数（任意单位）]))
  draw.content(P(762, 642), text(size: 8.4pt, rotate(-90deg, reflow: true)[计数（任意单位）]))
  draw.content(P(1078, 878), text(size: 9pt)[Q 值（eV）], anchor: "north")

  // ---------------- 右上：Ne¹⁰⁺+He ----------------
  let bt = 435
  let ct = (986, 1082, 922, 1230)
  let st = (18, 23, 24, 26)
  let at = (372, 108, 34, 13)
  let total-t(x) = {
    let s = 0
    for i in range(0, 4) { s += gauss-px(x, ct.at(i), st.at(i), at.at(i)) }
    s
  }
  // 分量（灰色虚线）
  for i in range(0, 4) {
    let pts = ()
    for k in range(0, 100) {
      let x = 850 + k * 4.9
      pts.push((x, bt - gauss-px(x, ct.at(i), st.at(i), at.at(i))))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.9pt + gray, dash: (3pt, 2pt))
  }
  // 总曲线
  let tpt = ()
  for k in range(0, 100) {
    let x = 850 + k * 4.9
    tpt.push((x, bt - total-t(x)))
  }
  draw.line(..tpt.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt + ink)
  // 标注
  draw.content(P(1085, 62), text(size: 6.4pt)[Ne#super[10+] + He #sym.arrow.r Ne#super[9+] + He#super[+]], anchor: "west")
  draw.content(P(1012, 118), text(size: 7.4pt)[n=5], anchor: "west")
  draw.content(P(1112, 352), text(size: 7.4pt)[n=4], anchor: "west")
  draw.content(P(882, 392), text(size: 7.4pt)[n=6], anchor: "west")

  // ---------------- 右下：Ar¹⁸⁺+He ----------------
  let bb2 = 838
  let cb2 = (1020, 1088, 978, 1193, 1258)
  let sb2 = (21, 21, 24, 28, 26)
  let ab2 = (360, 310, 52, 30, 7)
  let total-b2(x) = {
    let s = 0
    for i in range(0, 5) { s += gauss-px(x, cb2.at(i), sb2.at(i), ab2.at(i)) }
    s
  }
  for i in range(0, 5) {
    let pts = ()
    for k in range(0, 100) {
      let x = 850 + k * 4.9
      pts.push((x, bb2 - gauss-px(x, cb2.at(i), sb2.at(i), ab2.at(i))))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.9pt + gray, dash: (3pt, 2pt))
  }
  let tpb2 = ()
  for k in range(0, 100) {
    let x = 850 + k * 4.9
    tpb2.push((x, bb2 - total-b2(x)))
  }
  draw.line(..tpb2.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt + ink)
  // 标注
  draw.content(P(1085, 478), text(size: 6.4pt)[Ar#super[18+] + He #sym.arrow.r Ar#super[17+] + He#super[+]], anchor: "west")
  draw.content(P(955, 508), text(size: 7.4pt)[n=8], anchor: "west")
  draw.content(P(1100, 562), text(size: 7.4pt)[n=7], anchor: "west")
  draw.content(P(900, 798), text(size: 7.4pt)[n=9], anchor: "west")
  draw.content(P(1255, 822), text(size: 7.4pt)[n=6], anchor: "west")
})
