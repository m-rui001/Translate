// 图 13.2 —— 基于贝叶斯推断的辅助行动/场景理解模型（原图 807×851）
#import "_kit.typ": *
#let W = 807
#let H = 851
#let K = kit(W, H, wcm: 12.5)
#let (rect, txt, ln, arr, circle, ellipse, pl) = (K.rect, K.txt, K.ln, K.arr, K.circle, K.ellipse, K.pl)
#set page(width: 12.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 深色场景缩略图（上方）
    rect(56, 48, 780, 222, fill: rgb("#3a3a3a"), stroke: st(rgb("#222"), 1.2pt))
    for i in range(5) {
      let x = 90 + i * 140
      rect(x, 74, x + 120, 188, fill: rgb("#4a4a4a"), stroke: st(rgb("#777"), 0.7pt))
      // 简笔人物与物体
      circle(x + 40, 108, 12, fill: rgb("#d8b090")); rect(x + 26, 122, x + 54, 170, fill: rgb("#7a8a9a"))
      (K.pl)(((x + 60, 170), (x + 80, 130), (x + 100, 160)), stroke: st(rgb("#e0d0a0"), 1.2pt))
    }
    // 四个模块
    let bx(x, y, w, h, s) = {
      rect(x, y, x + w, y + h, fill: white, stroke: st(ink, 1.1pt), radius: 6pt)
      txt(x + w / 2, y + h / 2, s, size: 9pt)
    }
    bx(60, 290, 190, 86, [物理学]); bx(330, 290, 220, 86, [意图]); bx(610, 290, 160, 86, [注意])
    bx(60, 450, 210, 86, [场景]); bx(330, 450, 220, 86, [动作]); bx(610, 450, 160, 86, [注视])
    bx(60, 620, 210, 86, [图像]); bx(330, 620, 220, 86, [运动])
    bx(60, 760, 710, 64, [贝叶斯推断在…上生成模型])
    for (a, b) in (((220, 290), (330, 290)), ((330, 332), (220, 332)), ((550, 320), (610, 320)), ((220, 492), (330, 492)), ((550, 492), (610, 492)), ((160, 620), (160, 536)), ((440, 620), (440, 536)), ((160, 376), (160, 450)), ((440, 376), (440, 450)), ((690, 376), (690, 450))) {}
    arr((160, 290), (160, 220), col: ink, t: 1.0pt, scale: 0.45)
    arr((440, 290), (440, 224), col: ink, t: 1.0pt, scale: 0.45)
    arr((690, 290), (690, 224), col: ink, t: 1.0pt, scale: 0.45)
    arr((160, 536), (160, 618), col: ink, t: 1.0pt, scale: 0.45)
    arr((440, 536), (440, 618), col: ink, t: 1.0pt, scale: 0.45)
    arr((440, 706), (440, 758), col: ink, t: 1.0pt, scale: 0.45)
    arr((160, 706), (160, 758), col: ink, t: 1.0pt, scale: 0.45)
  })
}
