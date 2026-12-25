// 图 1.29 从不同角度向感兴趣的二维图像投影多束 X 射线（照片型背景以矢量示意近似）
#set page(width: 12cm, height: 10.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 801
#let Hpx = 717
#let u = 12cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cx = 350
  let cy = 360

  // 灰阶照片背景（猫脸）——用分层几何轮廓近似）
  box-rect(130, 58, 578, 520, fill: rgb("#8b8b8b"), stroke-color: rgb("#5a5a5a"), thick: 0.8pt, radius: 10)
  // 头部与耳朵
  poly(((205, 430), (250, 170), (345, 150), (420, 145), (505, 165), (640, 410), (600, 540), (480, 560), (350, 555), (220, 520)),
       fill: rgb("#3f3f3f"), stroke-color: rgb("#252525"), thick: 0.8pt)
  poly(((230, 405), (265, 195), (335, 170), (350, 285), (300, 390)), fill: rgb("#5c5c5c"), stroke-color: none)
  poly(((535, 390), (490, 185), (430, 168), (430, 285), (480, 385)), fill: rgb("#5c5c5c"), stroke-color: none)
  // 口鼻与脸颊
  oval(355, 360, 185, 120, fill: rgb("#c3c3c3"), stroke-color: rgb("#9a9a9a"), thick: 0.6pt)
  oval(315, 335, 95, 80, fill: rgb("#e2e2e2"), stroke-color: none)
  // 眼睛
  oval(462, 225, 60, 65, fill: rgb("#1d1d1d"), stroke-color: rgb("#cfcfcf"), thick: 3pt)
  oval(545, 405, 55, 52, fill: rgb("#1d1d1d"), stroke-color: rgb("#cfcfcf"), thick: 3pt)
  oval(468, 220, 14, 30, fill: rgb("#e8e8e8"), stroke-color: none)
  oval(550, 398, 12, 26, fill: rgb("#e8e8e8"), stroke-color: none)
  // 鼻与嘴
  poly(((325, 360), (375, 355), (350, 392)), fill: rgb("#2a2a2a"), stroke-color: none)
  seg(350, 392, 350, 425, color: rgb("#2a2a2a"), thick: 2pt)
  seg(310, 440, 350, 422, color: rgb("#2a2a2a"), thick: 2pt)
  seg(390, 440, 350, 422, color: rgb("#2a2a2a"), thick: 2pt)

  // 背景细条纹（照片纹理示意）
  for i in range(0, 18) {
    let xx = 140 + i * 31
    seg(xx, 70, xx + 22, 570, color: rgb(92, 92, 92, 90), thick: 0.5pt)
  }

  // 30 条灰色径向虚线（不同角度投影）
  for k in range(0, 30) {
    let a = calc.pi * 2 * k / 30 + 0.12
    let x2 = cx + 480 * calc.cos(a)
    let y2 = cy + 480 * calc.sin(a)
    // 限制在画面周边
    let xx2 = calc.max(40, calc.min(765, x2))
    let yy2 = calc.max(15, calc.min(700, y2))
    seg(cx, cy, xx2, yy2, color: rgb("#9a9a9a"), thick: 1.8pt, dash: "dashed")
  }
  // 若干紫色射线（额外角度的多束 X 射线）
  for k in range(0, 12) {
    let a = calc.pi * 2 * k / 12 + 0.28
    let x2 = cx + 450 * calc.cos(a)
    let y2 = cy + 450 * calc.sin(a)
    let xx2 = calc.max(45, calc.min(760, x2))
    let yy2 = calc.max(20, calc.min(695, y2))
    seg(cx, cy, xx2, yy2, color: rgb("#7656c8"), thick: 1.3pt)
  }
})
