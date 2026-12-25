// 图 7.1 —— 两个判断任务：分类树与预测树（原图 981×376）
#import "_kit.typ": *
#let W = 981
#let H = 376
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let node(x, y, s) = {
      rect(x - 36, y - 16, x + 36, y + 16, fill: white, stroke: st(ink, 1.0pt))
      txt(x, y, s, size: 8pt)
    }
    let edge(a, b) = ln(a, b, stroke: st(ink, 0.9pt))
    txt(24, 34, [(一只) 分类], size: 9pt)
    node(480, 54, [是它一只狗?])
    edge((444, 54), (250, 112)); edge((516, 54), (720, 112))
    node(250, 128, [是它友好?]); node(720, 128, [是它一只猫?])
    edge((216, 128), (110, 190)); edge((284, 128), (390, 190))
    edge((686, 128), (600, 190)); edge((754, 128), (870, 190))
    node(110, 206, [狗]); node(390, 206, [不狗]); node(600, 206, [猫]); node(870, 206, [不猫])
    txt(24, 270, [(b) 预测], size: 9pt)
    node(480, 288, [是它一只狗?])
    edge((444, 288), (250, 336)); edge((516, 288), (720, 336))
    node(250, 348, [友好?]); node(720, 348, [猫?])
    txt(160, 300, [可能: yes], size: 7.5pt); txt(790, 300, [可能: 无], size: 7.5pt)
  })
}
