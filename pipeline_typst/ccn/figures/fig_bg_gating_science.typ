// 基底节门控机制：A 维持信息（门关闭，NoGo）、B 工作记忆更新（门打开，Go）
#set page(width: 15cm, height: 8.80cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 803
#let H = 471
#let K = kit(W, H, wcm: 15.0)
#let (P, txt, arr, pl, dash, rect, ln, circle) = (K.P, K.txt, K.arr, K.pl, K.dash, K.rect, K.ln, K.circle)
#let blue = rgb("#1e6fd9")
#let red = rgb("#d62728")
#let blob(cx, cy, rx, ry, fill, label, fs: 6pt) = {
  circle(cx, cy, rx, fill: fill, stroke: st(rgb("#b8a08a"), 0.5pt))
  txt(cx, cy, label, size: fs)
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  rect(6, 6, 792, 446, fill: rgb("#f7f2ec"), stroke: st(rgb("#d8c8b8"), 0.6pt))
  // ---- 面板 A（左）----
  txt(35, 20, [A], size: 9pt, weight: "bold")
  txt(115, 20, [额叶皮层维持信息], size: 8pt, weight: "bold")
  blob(150, 66, 42, 26, rgb("#d9d9d9"), [后部皮层])
  blob(310, 66, 42, 26, rgb("#d9d9d9"), [额叶皮层])
  for j in range(3) { circle(130 + j * 16, 78, 4, fill: rgb("#e8c34a"), stroke: st(gray, 0.4pt)) }
  for j in range(3) { circle(292 + j * 16, 78, 4, fill: rgb("#e8c34a"), stroke: st(gray, 0.4pt)) }
  arr((192, 66), (268, 66), col: blue, t: 0.7pt, scale: 0.4)
  blob(235, 140, 52, 29, rgb("#e2d4c4"), [纹状体])
  blob(180, 166, 22, 15, rgb("#e8e0d0"), [Go])
  blob(292, 166, 22, 15, rgb("#f0e0a8"), [NoGo])
  blob(235, 232, 24, 18, rgb("#e0e0e0"), [GPe])
  blob(235, 318, 24, 18, rgb("#f5e07a"), [SNr])
  blob(392, 140, 36, 24, rgb("#e0d0c0"), [丘脑], fs: 5.5pt)
  txt(392, 157, [VA、VL、MD], size: 4.5pt)
  txt(370, 104, [未激活], size: 5pt)
  txt(90, 222, [闸门关闭], size: 7pt, anchor: "start")
  txt(90, 234, [(NoGo)], size: 7pt, anchor: "start")
  txt(40, 305, [GPe], size: 6pt)
  txt(40, 332, [SNr], size: 6pt)
  // 连接
  arr((150, 92), (190, 118), col: blue, scale: 0.4); arr((310, 92), (280, 118), col: blue, scale: 0.4)
  arr((160, 154), (200, 250), col: blue, scale: 0.4); arr((292, 180), (248, 300), col: red, scale: 0.4)
  dash((235, 250), (235, 300), col: red, d: (3pt, 2pt))
  arr((384, 156), (400, 180), col: rgb("#9c27b0"), scale: 0.4)
  // 底部图例
  arr((410, 440), (442, 440), col: blue, t: 0.8pt, scale: 0.4)
  txt(448, 440, [兴奋性], size: 7pt, anchor: "start")
  dash((520, 440), (552, 440), col: red, t: 1.0pt, d: (3pt, 2pt))
  txt(558, 440, [抑制性], size: 7pt, anchor: "start")
  // ---- 面板 B（右）----
  txt(415, 20, [B], size: 9pt, weight: "bold")
  txt(470, 20, [额叶皮层更新工作记忆], size: 8pt, weight: "bold")
  blob(480, 66, 42, 26, rgb("#d9d9d9"), [后部皮层])
  blob(645, 66, 42, 26, rgb("#d9d9d9"), [额叶皮层])
  for j in range(3) { circle(460 + j * 16, 78, 4, fill: rgb("#e8c34a"), stroke: st(gray, 0.4pt)) }
  for j in range(3) { circle(615 + j * 16, 78, 4, fill: rgb("#e8c34a"), stroke: st(gray, 0.4pt)) }
  arr((522, 66), (603, 66), col: blue, t: 0.7pt, scale: 0.4)
  blob(570, 140, 52, 29, rgb("#e2d4c4"), [纹状体])
  blob(512, 166, 22, 15, rgb("#f0e0a8"), [Go])
  blob(628, 166, 29, 15, rgb("#f0e0a8"), [NoGo])
  blob(570, 232, 24, 18, rgb("#e0e0e0"), [GPe])
  blob(570, 318, 24, 18, rgb("#f5e07a"), [SNr])
  blob(722, 140, 36, 24, rgb("#f5e07a"), [丘脑], fs: 5.5pt)
  txt(722, 157, [VA、VL、MD], size: 4.5pt)
  txt(720, 104, [激活], size: 5pt)
  txt(428, 222, [闸门开启], size: 7pt, anchor: "start")
  txt(428, 234, [(Go)], size: 7pt, anchor: "start")
  arr((480, 92), (530, 118), col: blue, scale: 0.4); arr((645, 92), (612, 118), col: blue, scale: 0.4)
  arr((500, 154), (530, 250), col: blue, scale: 0.4); arr((628, 180), (590, 300), col: red, scale: 0.4)
  arr((570, 250), (570, 300), col: red, scale: 0.4)
  arr((690, 130), (680, 110), col: rgb("#9c27b0"), scale: 0.4)
  arr((722, 164), (744, 218), col: blue, scale: 0.4)
})
