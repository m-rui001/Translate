// 单侧忽略症患者画图：上排时钟（MODEL vs PATIENT'S COPY），下排房屋
#set page(width: 14cm, height: 18.89cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(1157, 1561, wcm: 14.0)
#let (P, txt, ln, circle, curve, rect) = (K.P, K.txt, K.ln, K.circle, K.curve, K.rect)
#context canvas({
  draw.rect(P(0,0), P(1157,1561), fill: white, stroke: none)
  // ===== 上排：时钟 =====
  txt(250, 30, [模型], size: 10pt)
  txt(760, 30, [患者临摹], size: 10pt)
  // 模型时钟：完整圆周与 1-12
  circle(250, 250, 130, fill: white, stroke: st(ink, 2.0pt))
  for i in range(12) {
    let a = 2 * calc.pi * i / 12
    txt(250 + 108 * calc.sin(a), 250 - 108 * calc.cos(a), [#(if i == 0 { 12 } else { i })], size: 10pt)
  }
  ln((250, 250), (250, 150), stroke: st(ink, 2.4pt))
  ln((250, 250), (310, 300), stroke: st(ink, 2.4pt))
  // 患者时钟：右侧半圆缺失，数字只到 12,1,2 等，指针偏向
  curve(((770, 320), (800, 180), (900, 120), (990, 160), (1010, 260), (980, 360), (860, 390)), stroke: st(ink, 1.8pt), close: false)
  for (t, x, y) in (("12", 840, 140), ("1", 900, 150), ("2", 940, 190), ("3", 960, 250), ("4", 950, 310), ("5", 920, 350), ("6", 880, 360)) {
    txt(x, y, [#t], size: 10pt)
  }
  ln((860, 300), (900, 160), stroke: st(ink, 2.2pt))
  ln((860, 300), (940, 340), stroke: st(ink, 2.2pt))
  // ===== 下排：房屋 =====
  txt(250, 520, [模型], size: 10pt)
  txt(760, 520, [患者临摹], size: 10pt)
  // 模型房屋：五边形屋体 + 烟囱 + 门 + 窗 + 地面
  ln((120, 470), (380, 470), stroke: st(ink, 1.8pt))
  ln((150, 470), (150, 360), stroke: st(ink, 1.8pt)); ln((330, 470), (330, 360), stroke: st(ink, 1.8pt))
  ln((150, 360), (240, 300), stroke: st(ink, 1.8pt)); ln((330, 360), (240, 300), stroke: st(ink, 1.8pt))
  rect(290, 280, 312, 330, stroke: st(ink, 1.6pt))
  rect(210, 390, 270, 470, stroke: st(ink, 1.6pt))
  rect(165, 380, 205, 420, stroke: st(ink, 1.4pt)); ln((185, 380), (185, 420), stroke: st(ink, 1.0pt)); ln((165, 400), (205, 400), stroke: st(ink, 1.0pt))
  rect(290, 390, 318, 420, stroke: st(ink, 1.4pt))
  ln((120, 510), (380, 510), stroke: st(ink, 1.0pt)); ln((150, 530), (350, 530), stroke: st(ink, 1.0pt))
  // 患者房屋：左半缺失，轮廓歪斜，只画右侧窗与部分门
  curve(((770, 510), (820, 480), (890, 470), (960, 480), (1000, 520)), stroke: st(ink, 1.8pt))
  ln((790, 480), (820, 350), stroke: st(ink, 1.8pt))
  ln((980, 490), (960, 360), stroke: st(ink, 1.8pt))
  ln((820, 350), (890, 320), stroke: st(ink, 1.8pt)); ln((960, 360), (890, 320), stroke: st(ink, 1.8pt))
  ln((880, 330), (875, 260), stroke: st(ink, 1.6pt)); ln((900, 325), (895, 250), stroke: st(ink, 1.6pt))
  rect(900, 400, 940, 440, stroke: st(ink, 1.4pt)); ln((920, 400), (920, 440), stroke: st(ink, 1.0pt))
  ln((880, 480), (880, 530), stroke: st(ink, 1.6pt)); ln((880, 530), (930, 520), stroke: st(ink, 1.4pt))
  // 地面草线
  for i in range(8) { ln((800 + i * 24, 545), (806 + i * 24, 520), stroke: st(ink, 1.0pt)) }
})
