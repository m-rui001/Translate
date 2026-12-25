// 大脑侧面轮廓示意：Broca 区、Wernicke 区与四大脑叶标注
#set page(width: 12cm, height: 9.47cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 489
#let H = 386
#let K = kit(W, H, wcm: 12.0)
#let (P, txt, curve, arr, dash) = (K.P, K.txt, K.curve, K.arr, K.dash)
// 复用椭圆近似
#let ell(cx, cy, rx, ry, fill: none, stroke: none) = {
  draw.circle(P(cx, cy), radius: 1 * K.u, fill: fill, stroke: stroke)
  // 用缩放椭圆
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 大脑轮廓（粗黑闭合曲线）
  curve(((72, 116), (66, 72), (104, 34), (160, 22), (232, 14), (304, 22), (356, 46),
         (390, 92), (398, 148), (386, 196), (356, 228), (330, 250), (300, 282), (262, 300),
         (214, 302), (176, 292), (144, 262), (96, 250), (58, 210), (48, 162)), stroke: st(ink, 2.2pt), close: true)
  // 颞叶/小脑下方轮廓
  curve(((300, 282), (284, 320), (250, 336), (218, 330), (196, 308)), stroke: st(ink, 2.0pt))
  // 中央沟（虚线）与外侧裂
  dash((238, 24), (208, 108), d: (3pt, 2.5pt))
  dash((208, 108), (150, 118), d: (3pt, 2.5pt))
  dash((208, 108), (330, 132), d: (3pt, 2.5pt))
  // 灰质区域（两个浅灰椭圆状斑块）
  curve(((100, 176), (120, 152), (165, 150), (208, 166), (180, 190), (130, 196)), stroke: st(rgb("#555555"), 0.8pt), fill: rgb("#c9c9c9"), close: true)
  curve(((220, 226), (242, 208), (282, 204), (292, 226), (270, 244), (236, 244)), stroke: st(rgb("#555555"), 0.8pt), fill: rgb("#c9c9c9"), close: true)
  // 脑叶文字
  txt(128, 62, [额叶], size: 16pt, weight: "bold", angle: -20deg)
  txt(310, 56, [顶叶], size: 16pt, weight: "bold", angle: 20deg)
  txt(378, 190, [枕叶], size: 15pt, weight: "bold", angle: -82deg)
  txt(210, 268, [颞叶], size: 16pt, weight: "bold", angle: 16deg)
  // Broca / Wernicke
  txt(100, 146, [布罗卡区], size: 12pt)
  arr((120, 154), (140, 168), t: 0.8pt, scale: 0.45)
  txt(306, 182, [韦尼克区], size: 12pt)
  arr((282, 188), (264, 210), t: 0.8pt, scale: 0.45)
})
