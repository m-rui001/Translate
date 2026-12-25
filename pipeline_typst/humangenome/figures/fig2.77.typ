// 图 2.77 —— 作者手写笔记：一棵带 A/B/C/D 标记的树与草书旁注
// 原图 655×1140
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 655
#let H = 1140
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6.8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#121212")
  let w = 5pt
  // 顶部手写
  txt(40, 40, "我认为", size: 6pt, anchor: "west")
  // 树主干
  curve(((200, 440), (205, 470), (210, 500), (215, 550), (220, 600), (225, 640)), stroke: st(o, w))
  // 根支
  curve(((225, 640), (200, 680), (185, 720), (175, 760)), stroke: st(o, w))
  curve(((225, 640), (280, 660), (330, 680), (360, 720), (390, 760), (420, 780)), stroke: st(o, w))
  curve(((330, 680), (350, 700), (380, 705), (420, 715)), stroke: st(o, w))
  // 根处标记（圈 2）
  circle(185, 790, 20, fill: white, stroke: st(o, 4pt))
  curve(((175, 775), (190, 790), (180, 805)), stroke: st(o, 4pt))
  // 右侧 A 支
  curve(((420, 780), (425, 800), (440, 800)), stroke: st(o, w)); curve(((430, 820), (440, 840), (460, 855)), stroke: st(o, w))
  txt(480, 790, "A", size: 9.1pt)
  // 中上部主枝
  curve(((220, 500), (190, 480), (160, 460), (120, 445)), stroke: st(o, w))
  curve(((220, 500), (250, 470), (290, 440), (330, 420)), stroke: st(o, w))
  curve(((200, 470), (180, 460), (130, 400)), stroke: st(o, w))
  curve(((130, 400), (100, 390), (70, 380)), stroke: st(o, w))
  curve(((130, 400), (120, 420), (110, 440)), stroke: st(o, 3pt))
  curve(((130, 400), (150, 380), (170, 360)), stroke: st(o, 3pt))
  // D 支
  curve(((140, 360), (140, 330), (125, 310), (100, 300), (70, 295)), stroke: st(o, w))
  curve(((140, 330), (130, 320), (120, 315)), stroke: st(o, 3pt))
  txt(50, 260, "D", size: 8.7pt)
  // B 支（顶部）
  curve(((220, 350), (240, 300), (250, 270), (260, 230), (270, 220)), stroke: st(o, w))
  curve(((250, 270), (235, 250), (215, 235), (185, 225)), stroke: st(o, w))
  curve(((250, 270), (270, 250), (290, 240), (310, 230)), stroke: st(o, w))
  curve(((215, 235), (200, 230), (175, 224)), stroke: st(o, 3pt))
  curve(((310, 230), (325, 250), (340, 262)), stroke: st(o, 3pt))
  txt(270, 210, "B", size: 9.1pt)
  // C 支
  curve(((160, 330), (170, 310), (180, 300), (200, 290)), stroke: st(o, w))
  curve(((200, 290), (240, 280), (280, 290), (310, 280)), stroke: st(o, w))
  curve(((200, 290), (190, 280), (180, 270)), stroke: st(o, 3pt))
  txt(300, 290, "C", size: 8.7pt)
  // 右侧圈内草书
  curve(((290, 390), (300, 320), (340, 250), (380, 190), (440, 120), (500, 110), (540, 150), (560, 220), (550, 310), (520, 360), (480, 400), (430, 420), (380, 410), (340, 395), (300, 390)), stroke: st(o, 3pt))
  let notes = ("关于", "黑猩猩", "和", "大猩猩", "以及", "人类", "的", "一些", "非常", "精彩", "的", "内容", "就在", "这里！")
  for (i, t) in notes.enumerate() {
    txt(420 + calc.sin(i * 0.7) * 30, 150 + i * 18, t, size: 6.1pt, angle: 78deg)
  }
  // 下方草书正文
  let lines = ("然后在 A 与 B 变体之间", "在白色百分比中。C 与 B。", "最适选择，B 与 D", "而不是［更适者］", "比人所能传递的", "选择传递。")
  for (i, t) in lines.enumerate() {
    txt(20, 880 + i * 46, t, size: 6.5pt, anchor: "west")
  }
  txt(630, 20, "158", size: 6.5pt, anchor: "east", angle: 90deg)
})
