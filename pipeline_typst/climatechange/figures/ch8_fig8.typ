// =====================================================================
// 图 8-8 —— 古新世—始新世界线附近的 δ¹³C 记录（Phenacodus 与古土壤）
// 原图：figures/ch8_fig8.png（1181×1078）
// 左列：年代（阶）、哺乳动物带、地磁异常；中：Phenacodus 牙釉质
// 磷灰石 δ¹³C（黑点）；右：古土壤碳酸盐 δ¹³C（黑方块）。
// 灰色带为平滑趋势/变化范围，在 1500 m 层位附近出现负偏。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1181
#let H = 1078
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, ln, txt, pl, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.circle)
#let u = kit.u

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.4pt, lang: "zh", region: "cn")

#let Y(lv) = 930 - (lv - 500) * (930 - 250) / 1600.0

// 趋势带中心与半宽（按层位高度）
#let band1 = ((500, -12.3), (700, -12.4), (900, -12.0), (1100, -11.6), (1300, -11.8), (1460, -11.5), (1500, -15.6), (1540, -11.6), (1600, -11.2), (1720, -10.8), (1840, -11.2), (1960, -12.0), (2100, -12.6))
#let band2 = ((500, -8.0), (700, -8.1), (900, -8.0), (1100, -8.0), (1300, -8.6), (1460, -9.6), (1500, -13.4), (1540, -9.8), (1600, -10.0), (1720, -10.2), (1840, -10.4), (1960, -10.6), (2100, -10.8))
#let interp(pts, lv) = {
  let v = pts.at(0).at(1)
  for i in range(pts.len() - 1) {
    let (a0, v0) = pts.at(i)
    let (a1, v1) = pts.at(i + 1)
    if lv >= a0 and lv <= a1 { v = v0 + (v1 - v0) * (lv - a0) / (a1 - a0) }
  }
  v
}

#let X1(v) = 300 + (v + 17.5) * (600 - 300) / 11.5
#let X2(v) = 650 + (v + 15.5) * (960 - 650) / 10.5

#let band(ctrl, xmap, half) = {
  let a = ()
  let b = ()
  for i in range(0, 321) {
    let lv = 500 + i * 5
    let c = interp(ctrl, lv)
    a.push((xmap(c - half), Y(lv)))
    b.push((xmap(c + half), Y(lv)))
  }
  pl(a + b.rev(), fill: rgb("#d8d8d8"), stroke: st(luma(80), 0.8pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标题
  txt(64, 150, [K/T 界面以上高度（m）], size: 9pt, angle: 90deg)
  txt(100, 150, [世], size: 9pt, angle: 90deg)
  txt(150, 150, [哺乳动物带], size: 9pt, angle: 90deg)
  txt(205, 160, [磁异常], size: 9pt, angle: 90deg)
  txt(450, 78, [派纳科兽], size: 11pt, weight: "bold", style: "italic")
  txt(450, 110, [牙釉质磷灰石], size: 11pt, weight: "bold")
  txt(810, 78, [古土壤], size: 11pt, weight: "bold")
  txt(810, 110, [碳酸盐], size: 11pt, weight: "bold")

  // 左侧三列
  let colt = 190
  let colb = 930
  rect(62, colt, 84, colb, stroke: st(ink, 1.0pt))
  rect(84, colt, 124, colb, stroke: st(ink, 1.0pt))
  rect(124, colt, 174, colb, stroke: st(ink, 1.0pt))
  rect(174, colt, 226, colb, stroke: st(ink, 1.0pt))

  // 层位刻度（每 100 m 小刻度，每 200 标签）
  for lv in range(500, 2101, step: 100) {
    let len = if calc.rem(lv - 500, 200) == 0 { 10 } else { 5 }
    ln((62, Y(lv)), (62 - len, Y(lv)), stroke: st(ink, 0.7pt))
    if calc.rem(lv - 500, 200) == 0 {
      txt(50, Y(lv), str(lv), size: 8.4pt, anchor: "east")
    }
  }
  // 阶（Tiffanian/Clarkforkian/Wasatchian）
  for (lv, lab) in ((500, 905), (905, 1435), (1435, 2100)) {
    // 占位：下方单独写文字
  }
  txt(149, (Y(500) + Y(905)) / 2, [蒂凡尼期], size: 8.6pt, angle: 90deg)
  txt(149, (Y(905) + Y(1435)) / 2, [克拉克福克期], size: 8.6pt, angle: 90deg)
  txt(149, (Y(1435) + Y(2100)) / 2, [瓦萨奇期], size: 8.6pt, angle: 90deg)
  for lv in (905, 1435) {
    ln((124, Y(lv)), (226, Y(lv)), stroke: st(ink, 0.9pt))
  }
  // 年代（三世/两世）
  txt(104, (Y(500) + Y(1435)) / 2, [晚古新世], size: 8.6pt, angle: 90deg)
  txt(104, (Y(1435) + Y(2100)) / 2, [早始新世], size: 8.6pt, angle: 90deg)
  ln((84, Y(1435)), (124, Y(1435)), stroke: st(ink, 0.9pt))

  // 地磁条柱
  rect(174, Y(500), 226, Y(830), fill: white, stroke: st(ink, 0.9pt))
  rect(174, Y(830), 226, Y(1080), fill: ink, stroke: st(ink, 0.9pt))
  rect(174, Y(1080), 226, Y(2030), fill: white, stroke: st(ink, 0.9pt))
  rect(174, Y(2030), 226, Y(2100), fill: ink, stroke: st(ink, 0.9pt))
  txt(200, (Y(500) + Y(830)) / 2, [C 25 R], size: 8.4pt, angle: 90deg)
  txt(200, (Y(830) + Y(1080)) / 2, [C 25 N], size: 8.4pt, fill: white, angle: 90deg)
  txt(200, (Y(1080) + Y(2030)) / 2, [C 24 R], size: 9.0pt, angle: 90deg)
  txt(206, Y(2058), [C 24 N], size: 6.8pt, fill: white, angle: 90deg)
  // 箭头与 ? C 24N
  ln((235, Y(2070)), (275, Y(1960)), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  txt(245, Y(1900), [? C 24N], size: 8.6pt, anchor: "west")

  // 两个绘图框
  rect(290, 190, 610, 930, stroke: st(ink, 1.0pt))
  rect(640, 190, 960, 930, stroke: st(ink, 1.0pt))
  // 左横轴 δ13C 刻度
  for v in (-16, -14, -12, -10, -8, -6) {
    let x = X1(v)
    ln((x, 930), (x, 938), stroke: st(ink, 0.8pt))
    txt(x, 955, str(v), size: 9.0pt)
  }
  txt(450, 995, [δ¹³C], size: 12pt)
  // 右横轴
  for v in (-14, -12, -10, -8, -6) {
    let x = X2(v)
    ln((x, 930), (x, 938), stroke: st(ink, 0.8pt))
    txt(x, 955, str(v), size: 9.0pt)
  }
  txt(800, 995, [δ¹³C], size: 12pt)
  // 右侧年龄轴
  for (lv, age) in ((500, 60), (900, 59), (1300, 58), (1700, 57), (2100, 56)) {
    txt(1040, Y(lv), str(age), size: 9.0pt, anchor: "west")
  }
  txt(1080, 560, [年龄（百万年）], size: 11pt, angle: 90deg)

  // 灰色趋势带
  band(band1, X1, 0.9)
  band(band2, X2, 0.8)

  // 左图散点（黑点）：约 50 个
  for k in range(48) {
    let lv = 540 + k * 32 + 40 * calc.sin(k * 2.3)
    let c = interp(band1, lv)
    let v = c + 2.4 + 1.3 * calc.sin(k * 2.1) + 0.7 * calc.sin(k * 4.7 + 0.6)
    if lv > 1460 and lv < 1560 { v = c + 1.0 + 0.8 * calc.sin(k * 1.7) }
    circle(X1(v), Y(lv), 5.2, fill: ink, stroke: none)
  }
  // 右图散点（黑方块）
  for k in range(30) {
    let lv = 560 + k * 50 + 70 * calc.sin(k * 1.9)
    let c = interp(band2, lv)
    let v = c + 3.2 + 1.3 * calc.sin(k * 2.3 + 0.4) + 0.8 * calc.sin(k * 5.1)
    if lv > 1460 and lv < 1560 { v = c + 1.1 + 0.7 * calc.sin(k * 2.0) }
    rect(X2(v) - 5, Y(lv) - 5, X2(v) + 5, Y(lv) + 5, fill: ink, stroke: none)
  }
})
