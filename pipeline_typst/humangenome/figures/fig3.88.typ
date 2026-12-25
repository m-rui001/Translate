// 图 3.88 —— 丹尼索瓦人相关支系的三棵系统发育树 A/B/C（Baishiya、Denisova 与 Sima）
// 原图 1568×328
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 328
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#222222")
  let w = 2.2pt
  let tl(x, y, s, anchor: "west", style: "normal") = txt(x, y, s, size: 8.7pt, anchor: anchor, style: style)
  txt(15, 25, "A", size: 12.7pt, weight: "bold", anchor: "west")
  txt(530, 25, "B", size: 12.7pt, weight: "bold", anchor: "west")
  txt(1080, 25, "C", size: 12.7pt, weight: "bold", anchor: "west")
  // 通用矩形树绘制：给叶列表 (label, 行 y, 横线起点 x)
  // A
  let ax = 0
  // Sima 底支
  ln((ax + 30, 260), (ax + 430, 260), stroke: st(o, w)); tl(ax + 435, 260, "Sima", style: "italic")
  // 根竖线
  ln((ax + 30, 60), (ax + 30, 260), stroke: st(o, w))
  // 上部 clade
  ln((ax + 30, 60), (ax + 330, 60), stroke: st(o, w)); tl(ax + 335, 60, "Baishiya_Layer2", style: "italic")
  ln((ax + 75, 90), (ax + 75, 200), stroke: st(o, w)); ln((ax + 30, 90), (ax + 75, 90), stroke: st(o, w))
  // Baishiya_Layer4
  ln((ax + 75, 120), (ax + 150, 120), stroke: st(o, w)); tl(ax + 155, 120, "Baishiya_Layer4", style: "italic")
  ln((ax + 90, 150), (ax + 90, 220), stroke: st(o, w)); ln((ax + 75, 150), (ax + 90, 150), stroke: st(o, w))
  ln((ax + 90, 180), (ax + 125, 180), stroke: st(o, w)); tl(ax + 130, 180, "Denisova4", style: "italic")
  ln((ax + 90, 210), (ax + 120, 210), stroke: st(o, w)); tl(ax + 125, 210, "Denisova3", style: "italic")
  // Denisova2/8
  ln((ax + 30, 220), (ax + 75, 220), stroke: st(o, w))
  ln((ax + 75, 230), (ax + 80, 230), stroke: st(o, w)); ln((ax + 80, 230), (ax + 80, 246), stroke: st(o, w))
  ln((ax + 80, 238), (ax + 120, 238), stroke: st(o, w)); tl(ax + 125, 238, "Denisova2", style: "italic")
  ln((ax + 80, 252), (ax + 120, 252), stroke: st(o, w)); tl(ax + 125, 252, "Denisova8", style: "italic")
  // 支持度与比例尺
  txt(ax + 235, 50, "0.94", size: 8.7pt); txt(ax + 65, 92, "1", size: 8.7pt); txt(ax + 55, 240, "1", size: 8.7pt); txt(ax + 85, 173, "1", size: 8.7pt)
  ln((ax + 200, 310), (ax + 250, 310), stroke: st(o, 1.6pt)); txt(ax + 225, 325, "0.001", size: 7.5pt)
  // B
  let bx = 540
  ln((bx + 10, 270), (bx + 360, 270), stroke: st(o, w)); tl(bx + 365, 270, "Sima", style: "italic")
  ln((bx + 10, 60), (bx + 10, 270), stroke: st(o, w))
  // 上部
  ln((bx + 10, 60), (bx + 300, 60), stroke: st(o, w))
  ln((bx + 10, 60), (bx + 10, 112), stroke: st(o, w))
  ln((bx + 10, 112), (bx + 200, 112), stroke: st(o, w))
  ln((bx + 10, 190), (bx + 10, 190), stroke: st(o, w))
  ln((bx + 10, 195), (bx + 140, 195), stroke: st(o, w))
  tl(bx + 145, 195, "Denisova2", style: "italic"); tl(bx + 145, 225, "Denisova8", style: "italic")
  ln((bx + 10, 195), (bx + 10, 225), stroke: st(o, w)); ln((bx + 10, 225), (bx + 140, 225), stroke: st(o, w))
  // Baishiya Layer4/3
  ln((bx + 180, 112), (bx + 180, 65), stroke: st(o, w))
  ln((bx + 180, 65), (bx + 300, 65), stroke: st(o, w)); tl(bx + 305, 65, "Baishiya_Layer4", style: "italic")
  ln((bx + 180, 112), (bx + 360, 112), stroke: st(o, w)); tl(bx + 365, 112, "Baishiya_Layer3", style: "italic")
  // Denisova3/4
  ln((bx + 180, 130), (bx + 180, 160), stroke: st(o, w)); ln((bx + 180, 130), (bx + 210, 130), stroke: st(o, w))
  ln((bx + 210, 130), (bx + 210, 265), stroke: st(o, w)) // 临时
  ln((bx + 210, 145), (bx + 245, 145), stroke: st(o, w)); tl(bx + 250, 145, "Denisova3", style: "italic")
  ln((bx + 210, 170), (bx + 245, 170), stroke: st(o, w)); tl(bx + 250, 170, "Denisova4", style: "italic")
  txt(bx + 170, 95, "1", size: 8.7pt); txt(bx + 205, 195, "1", size: 8.7pt); txt(bx + 160, 150, "1", size: 8.7pt)
  ln((bx + 170, 320), (bx + 240, 320), stroke: st(o, 1.6pt)); txt(bx + 205, 335, "0.002", size: 7.5pt)
  // C
  let cx = 1090
  ln((cx + 10, 270), (cx + 340, 270), stroke: st(o, w)); tl(cx + 345, 270, "Sima", style: "italic")
  ln((cx + 10, 110), (cx + 10, 270), stroke: st(o, w))
  // Denisova 8/2
  ln((cx + 10, 230), (cx + 90, 230), stroke: st(o, w))
  ln((cx + 90, 195), (cx + 90, 240), stroke: st(o, w))
  ln((cx + 90, 205), (cx + 150, 205), stroke: st(o, w)); tl(cx + 155, 205, "Denisova8", style: "italic")
  ln((cx + 90, 235), (cx + 150, 235), stroke: st(o, w)); tl(cx + 155, 235, "Denisova2", style: "italic")
  txt(cx + 70, 225, "1", size: 8.7pt)
  // 上部
  ln((cx + 10, 110), (cx + 60, 110), stroke: st(o, w))
  ln((cx + 60, 60), (cx + 60, 180), stroke: st(o, w))
  // Baishiya Layer7
  ln((cx + 60, 180), (cx + 300, 180), stroke: st(o, w)); tl(cx + 305, 180, "Baishiya_Layer7", style: "italic")
  ln((cx + 60, 60), (cx + 200, 60), stroke: st(o, w))
  ln((cx + 200, 60), (cx + 200, 130), stroke: st(o, w))
  ln((cx + 200, 130), (cx + 300, 130), stroke: st(o, w)); tl(cx + 305, 130, "Baishiya_Layer4", style: "italic")
  ln((cx + 200, 40), (cx + 200, 60), stroke: st(o, w))
  ln((cx + 170, 40), (cx + 230, 40), stroke: st(o, w))
  ln((cx + 170, 40), (cx + 170, 30), stroke: st(o, w)); tl(cx + 175, 30, "Denisova4", style: "italic")
  ln((cx + 230, 40), (cx + 230, 65), stroke: st(o, w)); tl(cx + 235, 65, "Denisova3", style: "italic")
  txt(cx + 45, 100, "1", size: 8.7pt); txt(cx + 185, 35, "0.99", size: 8.7pt); txt(cx + 190, 55, "1", size: 8.7pt)
  ln((cx + 170, 320), (cx + 240, 320), stroke: st(o, 1.6pt)); txt(cx + 205, 335, "0.002", size: 7.5pt)
})
