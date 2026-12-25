// =====================================================================
// 图 5.13 —— 成形过程（机架/驱动/夹具刀具/工件/产品）的层次与状态量框图
// 原图：figures/fig05-13.png（871×837）
// 说明：灰度示意各结构层；下方方框为初始状态量、过程量与模型输入输出。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 871
#let H = 837
#let wcm = 13.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 6.2pt, anchor: "center", fill: black, rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let arr(a, b, t: 1.1pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.45),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 机架（顶部黑带）----------
  draw.rect(P(130, 14), P(736, 46), fill: rgb("#111111"), stroke: none)
  txt(433, 30, [机架], size: 8pt, fill: white)

  // ---------- 驱动装置（深灰带，上下 V 形折线）----------
  draw.line(
    P(130, 46), P(736, 46), P(736, 78), P(620, 100), P(470, 78), P(360, 100), P(130, 78),
    close: true, fill: rgb("#5b5b5b"), stroke: st(0.6pt, rgb("#333333")),
  )
  txt(433, 62, [驱动装置], size: 6.5pt, fill: white)
  // 驱动装置下缘 V 形斜坡（深灰）
  draw.line(
    P(300, 100), P(470, 78), P(620, 100), P(620, 118), P(470, 96), P(300, 118), close: true,
    fill: rgb("#4a4a4a"), stroke: none,
  )

  // ---------- 夹具 / 导向（浅灰）----------
  draw.rect(P(131, 120), P(385, 182), fill: rgb("#b0b0b0"), stroke: st(0.6pt, rgb("#444444")))
  draw.rect(P(490, 120), P(735, 182), fill: rgb("#b0b0b0"), stroke: st(0.6pt, rgb("#444444")))
  draw.line(P(385, 130), P(490, 112), P(490, 182), P(385, 182), close: true, fill: rgb("#c2c2c2"), stroke: none)
  txt(210, 152, [夹具], size: 8pt, fill: white)
  txt(645, 150, [导向], size: 8pt, fill: white)
  // 夹具与刀具间黑色接触线
  draw.line(P(350, 150), P(420, 138), P(480, 156), stroke: st(3pt, black))

  // ---------- 刀具（中灰）----------
  draw.line(
    P(130, 182), P(390, 182), P(490, 162), P(735, 196), P(735, 258), P(490, 238),
    P(360, 256), P(130, 256), close: true, fill: rgb("#8a8a8a"), stroke: st(0.6pt, rgb("#333333")),
  )
  txt(175, 214, [刀具], size: 8pt, fill: white)
  // 刀具中部 V 形刃口
  draw.line(P(388, 178), P(482, 196), P(482, 214), P(388, 196), close: true, fill: rgb("#d4d4d4"), stroke: st(0.6pt, rgb("#555555")))

  // ---------- 工件/产品（渐变灰块，底边波浪）----------
  draw.rect(P(130, 285), P(735, 400), fill: rgb("#b9b9b9"), stroke: st(0.6pt, rgb("#444444")))
  // 底边波浪区
  draw.line(
    P(130, 400), P(735, 400), P(735, 464),
    P(710, 452), P(675, 476), P(630, 450), P(585, 474), P(540, 450),
    P(495, 476), P(450, 448), P(405, 476), P(360, 450), P(315, 474),
    P(270, 450), P(225, 476), P(180, 452), P(130, 462), close: true,
    fill: rgb("#9c9c9c"), stroke: st(0.6pt, rgb("#444444")),
  )
  // 状态分区虚线
  for x in (285, 333, 425, 497) {
    draw.line(P(x, 285), P(x, 400), stroke: (paint: white, thickness: 0.8pt, dash: "dashed"))
  }
  txt(160, 318, [半], size: 8pt, anchor: "west")
  txt(160, 345, [成品], size: 8pt, anchor: "west")
  txt(160, 372, [工件], size: 8pt, anchor: "west")
  txt(405, 345, [过程], size: 8pt, rot: 90deg)
  txt(462, 345, [恢复], size: 8pt, fill: white, rot: 90deg)
  txt(640, 345, [产品], size: 8pt)

  // 时间轴
  draw.line(P(735, 360), P(858, 360), stroke: st(1.1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  txt(790, 382, [时间 t], size: 7.5pt)

  // ---------- 下方状态量框 ----------
  draw.rect(P(14, 480), P(325, 650), fill: white, stroke: st(0.9pt, black))
  let left-rows = ([板厚（分布）], [直径/尺寸], [体积/质量], [（局部）强度], [表面质量])
  for (i, s) in left-rows.enumerate() {
    txt(30, 508 + i * 30, [•], size: 7pt, anchor: "west")
    txt(55, 508 + i * 30, s, size: 7.5pt, anchor: "west")
  }
  draw.rect(P(475, 480), P(796, 650), fill: white, stroke: st(0.9pt, black))
  let right-rows = ([几何（尺寸/角度）], [残余应力], [硬度], [局部强度], [表面质量])
  for (i, s) in right-rows.enumerate() {
    txt(490, 508 + i * 30, [•], size: 7pt, anchor: "west")
    txt(515, 508 + i * 30, s, size: 7.5pt, anchor: "west")
  }

  // 中下两框
  draw.rect(P(138, 675), P(395, 730), fill: white, stroke: st(0.9pt, black))
  txt(155, 692, [•  驱动力], size: 7pt, anchor: "west")
  txt(155, 716, [•  驱动力矩], size: 7pt, anchor: "west")
  draw.rect(P(415, 675), P(665, 725), fill: white, stroke: st(0.9pt, black))
  txt(432, 700, [•  输出运动], size: 7pt, anchor: "west")

  // 底部模型框
  draw.rect(P(265, 765), P(565, 825), fill: white, stroke: st(0.9pt, black))
  txt(415, 784, [模型：计算/], size: 7.5pt)
  txt(415, 808, [目标值预测], size: 7.5pt)

  // ---------- 箭头连接 ----------
  arr((300, 476), (300, 480))
  arr((550, 476), (550, 480))
  arr((175, 650), (175, 675))
  arr((550, 650), (550, 675))
  arr((390, 400), (390, 765))
  arr((432, 400), (432, 765))
  arr((390, 730), (390, 765))
  arr((432, 725), (432, 765))
  arr((300, 730), (300, 765))
  arr((540, 725), (540, 765))
})
