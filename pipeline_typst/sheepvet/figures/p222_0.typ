// =====================================================================
// p222_0 —— 母羊哺乳期产奶量及羔羊活重随周龄变化（双纵轴折线图）
// 原图：p222_0.jpg（867×607）
// 内容：横轴 Weeks 0–10；左轴 Milk production (kg/week) 0–10；
//       右轴 Lamb liveweight (kg) 0–25；
//       蓝实线 Mo ewes with BL lambs、红实线 Mo ewes with Mo lambs、
//       蓝虚线 BL-Mo lambs、红虚线 Mo lambs；底部图例。
// 说明：坐标按原图像素量取（x 周 0→100，每 1 周 75px；
//       左轴 0→405，每 1 单位 35.5px；右轴 0→400，每 1kg 14px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 867
#let H = 607
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let c-blue = rgb("#1f4fa0")
#let c-red = rgb("#b01020")

// 实线：左轴产奶量（像素坐标）
#let blue-s = ((175, 112), (215, 82), (255, 73), (285, 78), (320, 92), (350, 112), (380, 130), (420, 148), (470, 155), (520, 160), (560, 168), (600, 182), (650, 210), (700, 245), (760, 288))
#let red-s = ((175, 160), (215, 125), (255, 116), (290, 118), (325, 140), (360, 162), (400, 172), (450, 175), (500, 180), (545, 192), (590, 215), (625, 232), (665, 252), (700, 265), (760, 292))
// 虚线：右轴羔羊活重（像素坐标）
#let blue-d = ((100, 360), (175, 342), (250, 312), (325, 272), (400, 238), (475, 200), (550, 165), (625, 130), (700, 95), (760, 68))
#let red-d = ((100, 365), (175, 352), (250, 335), (325, 315), (400, 290), (475, 262), (550, 232), (625, 200), (700, 170), (760, 148))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(100, 400), P(860, 400), stroke: st(ink, 1pt))
  draw.line(P(100, 400), P(100, 48), stroke: st(ink, 1pt))
  draw.line(P(765, 400), P(765, 48), stroke: st(ink, 1pt))
  // x 刻度 0–10
  for i in range(0, 11) {
    let x = 100 + i * 75
    draw.line(P(x, 400), P(x, 407), stroke: st(ink, 0.9pt))
    txt(x, 420, str(i), size: 8pt)
  }
  txt(470, 440, [周], size: 8.6pt, weight: "bold")
  // 左轴刻度 0–10 每 2
  for i in range(0, 6) {
    let v = i * 2
    let y = 405 - v * 35.5
    draw.line(P(93, y), P(100, y), stroke: st(ink, 0.9pt))
    txt(87, y, str(v), size: 8pt, anchor: "east")
  }
  // 右轴刻度 0–25 每 5
  for i in range(0, 6) {
    let v = i * 5
    let y = 400 - v * 14
    draw.line(P(765, y), P(772, y), stroke: st(ink, 0.9pt))
    txt(778, y, str(v), size: 8pt, anchor: "west")
  }
  txt(32, 200, [产奶量（kg/周）], size: 8.6pt, weight: "bold", angle: -90deg)
  txt(835, 200, [羔羊活重（kg）], size: 8.6pt, weight: "bold", angle: -90deg)

  // ---------------- 四条曲线 ----------------
  pl(blue-d, stroke: st(c-blue, 2pt, dash: (array: (4pt, 2.6pt))))
  pl(red-d, stroke: st(c-red, 2pt, dash: (array: (4pt, 2.6pt))))
  pl(blue-s, stroke: st(c-blue, 2.2pt))
  pl(red-s, stroke: st(c-red, 2.2pt))

  // ---------------- 图例 ----------------
  let ly1 = 558
  draw.line(P(330, ly1), P(395, ly1), stroke: st(c-blue, 2.2pt))
  txt(405, ly1, [带 BL 羔羊的 Mo 母羊], size: 7.6pt, anchor: "west")
  draw.line(P(540, ly1), P(605, ly1), stroke: st(c-red, 2.2pt))
  txt(615, ly1, [带 Mo 羔羊的 Mo 母羊], size: 7.6pt, anchor: "west")
  let ly2 = 583
  draw.line(P(130, ly2), P(195, ly2), stroke: st(c-blue, 2.2pt, dash: (array: (4pt, 2pt))))
  txt(205, ly2, [BL–Mo 羔羊], size: 7.6pt, anchor: "west")
  draw.line(P(330, ly2), P(395, ly2), stroke: st(c-red, 2.2pt, dash: (array: (4pt, 2pt))))
  txt(405, ly2, [Mo 羔羊], size: 7.6pt, anchor: "west")
})
