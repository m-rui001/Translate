// 图 33.4　石锛 BS-RL-2 A-23 四视图与比例尺（原图 948×888，照片矢量示意近似）
// 语义：白底上的长条形石锛，上下为端视/底视，中间四个立视；左上有黑色墨书，右下 100mm 比例尺。
#import "_kit_pp.typ": *

#fig(948, 888, wcm: 14.0, h => {
  let (rect, ellipse, pl, ln, txt, curve) = (h.rect, h.ellipse, h.pl, h.ln, h.txt, h.curve)
  rect(0, 0, 948, 888, fill: white)
  let dk = rgb("#4e5448")
  let md = rgb("#7d7a5e")
  let lt = rgb("#a99a70")
  let rust = rgb("#a0602e")
  let edge = rgb("#3a3c34")

  // 顶部横置端视图
  curve(((14, 82), (80, 40), (170, 24), (252, 40), (256, 86), (210, 118), (110, 122), (36, 110)), fill: dk, stroke: st(edge, 1pt), close: true)
  curve(((30, 88), (120, 72), (230, 64), (248, 82)), stroke: st(rgb("#8a8a7a"), 2pt))
  curve(((40, 104), (130, 96), (220, 96)), stroke: st(rgb("#22261f"), 3pt))

  // 第一立视（正面）
  let f1 = ((26, 250), (60, 196), (160, 180), (246, 196), (258, 420), (240, 600), (212, 686), (166, 704), (104, 690), (74, 640), (62, 480), (30, 360))
  curve(f1, fill: md, stroke: st(edge, 1.2pt), close: true)
  curve(((60, 250), (80, 350), (120, 320), (160, 360), (140, 560), (110, 650), (84, 600), (64, 440)), fill: dk, stroke: none, close: true)
  curve(((120, 360), (150, 360), (160, 560), (140, 632), (112, 640), (120, 520)), fill: rust, stroke: none, close: true)
  // 墨书 BS-RL-2 / A-23
  txt(160, 240, [BS-RL-2], size: 10pt, fill: rgb("#1d1d1d"), font: "Courier New")
  txt(172, 264, [A-23], size: 10pt, fill: rgb("#1d1d1d"), font: "Courier New")

  // 第二立视（侧）
  curve(((352, 190), (396, 196), (432, 250), (436, 470), (430, 640), (396, 706), (362, 684), (344, 600), (340, 380), (344, 260)),
        fill: md, stroke: st(edge, 1.1pt), close: true)
  curve(((370, 250), (392, 300), (396, 480), (384, 620), (364, 640), (358, 420)), fill: lt, stroke: none, close: true)
  curve(((378, 340), (392, 360), (394, 480), (386, 560), (374, 540)), fill: rust, stroke: none, close: true)

  // 第三立视（背面）
  let f3 = ((505, 212), (560, 188), (664, 190), (734, 236), (730, 440), (690, 600), (628, 686), (566, 674), (520, 560), (500, 380))
  curve(f3, fill: md, stroke: st(edge, 1.2pt), close: true)
  curve(((520, 230), (600, 204), (700, 226), (724, 300), (640, 330), (540, 330), (505, 290)), fill: dk, stroke: none, close: true)
  curve(((560, 480), (620, 460), (660, 520), (630, 620), (580, 640)), fill: lt, stroke: none, close: true)

  // 第四立视（侧/背）
  curve(((800, 198), (852, 194), (894, 242), (902, 470), (888, 630), (844, 680), (806, 646), (790, 480), (790, 300)),
        fill: dk, stroke: st(edge, 1.1pt), close: true)
  curve(((816, 230), (860, 224), (886, 300), (884, 480), (852, 600), (824, 560), (814, 400)), fill: md, stroke: none, close: true)
  curve(((820, 420), (860, 400), (882, 460), (870, 560), (830, 580)), fill: lt, stroke: none, close: true)

  // 底部横置端视图
  curve(((18, 790), (70, 748), (160, 736), (244, 762), (260, 800), (220, 836), (120, 846), (40, 832)), fill: dk, stroke: st(edge, 1pt), close: true)
  curve(((40, 780), (130, 760), (230, 774)), stroke: st(lt, 3pt))
  curve(((40, 820), (130, 832), (220, 820)), stroke: st(rgb("#22261f"), 3pt))

  // 100mm 比例尺 + 编号
  ln((488, 824), (710, 824), stroke: st(rgb("#222222"), 2pt))
  ln((488, 816), (488, 832), stroke: st(rgb("#222222"), 1.2pt))
  ln((710, 816), (710, 832), stroke: st(rgb("#222222"), 1.2pt))
  txt(598, 844, [100 毫米], size: 7pt, fill: rgb("#333333"))
  txt(736, 850, [BS-RL-2], size: 7.5pt, fill: rgb("#222222"), anchor: "west", font: "Courier New")
  txt(736, 868, [A-23], size: 7.5pt, fill: rgb("#222222"), anchor: "west", font: "Courier New")
})
