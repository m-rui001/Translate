// =====================================================================
// 图 3.11 —— 电离辐射诱导 DNA 双链断裂后的 NHEJ 修复通路示意
// 原图：pipeline_typst/radiobiology/figures/fig_3.11.png（933×1350 px）
// 左列为 (I)–(VII) 步骤的分子事件图，右列为对应文字说明与流程箭头。
// 相关因子：KU70/KU80、DNA-PKcs、Artemis、WRN、Ligase IV 复合物。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 933
#set page(width: W * 1cm, height: 1350 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 颜色
#let c-dna = rgb(130, 70, 145)
#let c-ku70 = rgb(90, 190, 110)
#let c-ku80 = rgb(60, 90, 180)
#let c-pkcs = rgb(120, 195, 240)
#let c-p = rgb(220, 40, 40)
#let c-art = rgb(240, 150, 60)
#let c-wrn = rgb(240, 225, 110)
#let c-lig = rgb(85, 80, 160)
#let c-text = rgb(60, 40, 100)
#let c-txt2 = rgb(35, 30, 60)

// 沿任意方向绘制 DNA 双螺旋（cx,cy 为中心，len 长度，ang 为屏幕顺时针角度）
#let dhelix(cx, cy, len, ang, amp: 9, wl: 42) = {
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  for ph in (0deg, 180deg) {
    let pts = ()
    let n = 60
    for i in range(n + 1) {
      let s = -len / 2 + len * i / n
      let off = amp * calc.sin(360deg * s / wl + ph)
      pts.push(P(cx + s * ca - off * sa, cy + s * sa + off * ca))
    }
    draw.line(..pts, stroke: 1.8pt + c-dna)
  }
  let m = int(len / (wl / 4))
  for i in range(m + 1) {
    let s = -len / 2 + len * i / m
    let off = amp * calc.sin(360deg * s / wl)
    draw.line(P(cx + s * ca - off * sa, cy + s * sa + off * ca),
      P(cx + s * ca + off * sa, cy + s * sa - off * ca), stroke: 0.8pt + c-dna)
  }
}

// 椭圆形蛋白团块
#let blob(x, y, rx, ry, col, angle: 0deg) = {
  draw.circle(P(x, y), radius: (rx * u, ry * u), fill: col, stroke: none, angle: angle)
}
// 磷酸化标记（红色圆 + P）
#let phos(x, y) = {
  draw.circle(P(x, y), radius: 9 * u, fill: c-p, stroke: none)
  draw.content(P(x, y), text(size: 6pt, fill: white)[P], anchor: "center")
}
// 步骤编号
#let rom(n, y) = draw.content(P(18, y), text(size: 10pt)[(#n)], anchor: "mid-west")
// 右侧说明文字
#let note(lines, y) = {
  for (i, l) in lines.enumerate() {
    draw.content(P(472, y + i * 26), text(size: 9pt, fill: c-text)[#l], anchor: "mid-west")
  }
}
// 向下的流程箭头
#let down(y0, y1) = {
  draw.line(P(575, y0), P(575, y1), stroke: 1.4pt + c-text)
  draw.line(P(575, y1), P(568, y1 - 10), stroke: 1.4pt + c-text)
  draw.line(P(575, y1), P(582, y1 - 10), stroke: 1.4pt + c-text)
}

#context canvas({
  draw.rect(P(0, 0), P(933, 1350), fill: white, stroke: none)

  // ---------- 顶部：细胞群与细胞核受照示意 ----------
  draw.rect(P(270, 15), P(700, 160), fill: white, stroke: 0.8pt + rgb(120, 120, 120))
  // 左侧细胞团
  for (i, j) in ((0, 0), (1, 0), (2, 0), (0, 1), (1, 1), (2, 1), (0, 2), (1, 2), (2, 2)) {
    draw.circle(P(310 + i * 27 + calc.rem(j, 2) * 8, 60 + j * 24), radius: 13 * u, fill: rgb(215, 180, 220), stroke: rgb(170, 130, 180) + 0.5pt)
  }
  // 黄色 IR 闪电
  draw.line(P(360, 40), P(390, 48), P(370, 58), P(400, 72), fill: rgb(245, 190, 30), stroke: 1pt + rgb(210, 150, 20), close: true)
  draw.content(P(415, 48), text(size: 9pt)[IR], anchor: "mid-west")
  // 虚线连接到细胞核
  draw.line(P(400, 88), P(470, 88), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  // 细胞核（虚线圈）
  draw.circle(P(565, 95), radius: 48 * u, fill: white, stroke: (paint: rgb(120, 110, 150), thickness: 1.2pt, dash: "dashed"))
  dhelix(565, 95, 70, 35deg, amp: 7, wl: 34)
  draw.line(P(590, 55), P(615, 62), P(598, 70), P(625, 80), fill: rgb(245, 190, 30), stroke: 1pt + rgb(210, 150, 20), close: true)
  draw.content(P(648, 52), text(size: 9pt)[IR], anchor: "mid-west")
  draw.content(P(640, 112), text(size: 9pt, style: "italic")[细胞核], anchor: "mid-west")

  // ---------- (I) 辐射诱导 DNA 双链断裂 ----------
  rom("I", 225)
  dhelix(195, 228, 150, 0deg, amp: 10, wl: 55)
  dhelix(315, 228, 120, 0deg, amp: 10, wl: 55)  // 两段断开的 DNA（示意 DSB）
  note(([IR 诱导的 DNA 双链断裂],), 222)
  down(250, 290)

  // ---------- (II) KU70/KU80 在 DNA 上移动 ----------
  rom("II", 305)
  dhelix(195, 305, 150, 0deg, amp: 10, wl: 55)
  dhelix(315, 305, 120, 0deg, amp: 10, wl: 55)
  blob(175, 310, 20, 22, c-ku70)
  blob(215, 322, 24, 18, c-ku80)
  blob(330, 318, 22, 24, c-ku80)
  blob(355, 305, 14, 14, c-ku70)
  draw.content(P(172, 275), text(size: 8pt, fill: rgb(50, 150, 60))[KU70], anchor: "center")
  draw.content(P(348, 275), text(size: 8pt, fill: rgb(40, 80, 170))[KU80], anchor: "center")
  // 运动小箭头
  draw.line(P(195, 350), P(235, 350), stroke: 1pt + black)
  draw.line(P(235, 350), P(226, 346), stroke: 1pt + black)
  draw.line(P(235, 350), P(226, 354), stroke: 1pt + black)
  draw.line(P(360, 350), P(320, 350), stroke: 1pt + black)
  draw.line(P(320, 350), P(329, 346), stroke: 1pt + black)
  draw.line(P(320, 350), P(329, 354), stroke: 1pt + black)
  note(([KU70/KU80 在 DNA 上移动],), 322)
  down(360, 410)

  // ---------- (III) KU70/KU80 复合物定位到断端 ----------
  rom("III", 440)
  dhelix(210, 440, 170, 0deg, amp: 10, wl: 55)
  blob(255, 438, 30, 26, c-ku80)
  blob(285, 430, 20, 22, c-ku70)
  note(([KU70/KU80 复合物定位于], [DSB 处的 DNA 末端]), 428)
  down(490, 545)

  // ---------- (IV) DNA-PKcs 结合形成全酶 ----------
  rom("IV", 575)
  dhelix(255, 585, 190, 38deg, amp: 10, wl: 50)
  blob(200, 575, 42, 36, c-pkcs)
  blob(240, 560, 38, 32, c-pkcs)
  blob(268, 580, 26, 24, c-ku80)
  blob(288, 570, 18, 20, c-ku70)
  draw.line(P(165, 600), P(230, 640), stroke: 1pt + black)
  draw.line(P(230, 640), P(222, 630), stroke: 1pt + black)
  draw.line(P(230, 640), P(234, 629), stroke: 1pt + black)
  draw.content(P(120, 640), text(size: 8pt, fill: rgb(50, 140, 200))[DNA-PKcs], anchor: "center")
  note(([DNA-PKcs 与 KU 复合物结合], [形成全酶]), 575)
  down(660, 715)

  // ---------- (V) DNA-PKcs 自磷酸化并改变构象 ----------
  rom("V", 750)
  dhelix(245, 755, 190, 35deg, amp: 10, wl: 50)
  blob(205, 750, 42, 36, c-pkcs)
  blob(250, 730, 40, 34, c-pkcs)
  blob(275, 748, 26, 24, c-ku80)
  blob(295, 738, 18, 20, c-ku70)
  phos(230, 690)
  phos(165, 735)
  note(([DNA-PKcs 自磷酸化], [并发生构象改变]), 748)
  down(830, 885)

  // ---------- (VI) 招募 Artemis 与 WRN ----------
  rom("VI", 910)
  dhelix(255, 910, 190, 35deg, amp: 10, wl: 50)
  blob(205, 910, 42, 36, c-pkcs)
  blob(250, 890, 40, 34, c-pkcs)
  blob(275, 908, 26, 24, c-ku80)
  blob(295, 898, 18, 20, c-ku70)
  phos(230, 850)
  phos(150, 945)
  blob(125, 915, 20, 18, c-art)
  blob(370, 885, 28, 26, c-wrn)
  draw.content(P(125, 955), text(size: 8pt, fill: rgb(200, 120, 30))[ARTEMIS], anchor: "center")
  draw.content(P(360, 865), text(size: 8pt, fill: rgb(190, 160, 30))[WRN], anchor: "center")
  note(([DNA-PKcs 调控蛋白进入], [使 DNA 末端得以加工], [例如 Artemis 和 WRN]), 888)
  down(1010, 1070)

  // ---------- (VII) Ligase IV 复合物封口 ----------
  rom("VII", 1130)
  dhelix(235, 1130, 190, 35deg, amp: 10, wl: 50)
  blob(180, 1110, 52, 34, c-lig)
  blob(290, 1080, 44, 34, c-lig)
  blob(240, 1080, 34, 30, c-pkcs)
  phos(280, 1050)
  phos(210, 1090)
  draw.line(P(230, 1150), P(275, 1125), stroke: 1pt + black)
  draw.line(P(275, 1125), P(263, 1124), stroke: 1pt + black)
  draw.line(P(275, 1125), P(268, 1135), stroke: 1pt + black)
  draw.content(P(150, 1195), text(size: 8pt, fill: c-lig)[连接酶 IV], anchor: "center")
  draw.content(P(138, 1218), text(size: 8pt, fill: c-lig)[复合物], anchor: "center")
  note(([连接酶 IV 复合物结合], [以封闭断裂]), 1128)
})
