// 图 34.2　陶片三组（正、侧、背视图）与比例尺（原图 948×969，照片矢量示意近似）
// 语义：白底上三排陶片，每排三视图；第一片上有倒写的「AAL 56」墨书，每排下方有比例尺。
#import "_kit_pp.typ": *

#fig(948, 969, wcm: 14.0, h => {
  let (rect, ellipse, pl, ln, txt, curve) = (h.rect, h.ellipse, h.pl, h.ln, h.txt, h.curve)
  rect(0, 0, 948, 969, fill: white)
  let clay = rgb("#c08d62")
  let clay-d = rgb("#8a5f3d")
  let clay-dd = rgb("#6a4730")
  let gray = rgb("#6f6558")
  let sand = rgb("#b6a78a")

  // 通用比例尺（5 段黑白）
  let scale(x0, y0) = {
    for i in range(0, 5) {
      rect(x0 + i * 36, y0, x0 + (i + 1) * 36, y0 + 13,
           fill: if calc.rem(i, 2) == 0 { rgb("#111111") } else { white }, stroke: st(rgb("#111111"), 0.5pt))
    }
  }

  // ---------- 第一排 ----------
  // 正视：近似梯形陶片
  pl(((14, 56), (104, 42), (232, 34), (352, 44), (316, 130), (286, 214), (150, 196), (96, 226), (40, 180)),
     fill: clay, stroke: st(clay-dd, 1pt), close: true)
  pl(((92, 188), (286, 200), (270, 226), (110, 228), (54, 208)), fill: gray, stroke: none, close: true)
  // 裂纹
  curve(((176, 40), (186, 110), (176, 180), (198, 224)), stroke: st(clay-dd, 0.9pt))
  // 倒写墨书 AAL 56（旋转 180°）
  txt(252, 62, rotate(180deg, reflow: true, text(size: 9pt, fill: rgb("#333333"), font: "Courier New")[AAL 56]), size: 9pt)
  // 侧视（窄条）
  curve(((418, 34), (452, 40), (480, 118), (470, 214), (448, 240), (428, 200), (438, 110)), fill: clay, stroke: st(clay-dd, 1pt), close: true)
  curve(((432, 60), (452, 120), (446, 200)), stroke: st(clay-dd, 0.8pt))
  // 背视
  pl(((556, 42), (650, 34), (800, 40), (866, 94), (852, 196), (760, 204), (640, 196), (568, 150), (566, 94)),
     fill: clay, stroke: st(clay-dd, 1pt), close: true)
  for i in range(0, 5) {
    curve(((600, 74 + i * 14), (680, 62 + i * 14), (800, 80 + i * 14), (846, 100 + i * 14)), stroke: st(clay-d, 0.8pt))
  }
  scale(370, 228)

  // ---------- 第二排 ----------
  // 正视
  pl(((56, 330), (300, 316), (326, 472), (320, 566), (184, 590), (70, 566), (56, 450)),
     fill: rgb("#7d6a56"), stroke: st(clay-dd, 1pt), close: true)
  for i in range(0, 4) {
    curve(((80, 380 + i * 38), (180, 360 + i * 36), (300, 378 + i * 38)), stroke: st(rgb("#9d8a72"), 1.2pt))
  }
  // 侧视：月牙形
  curve(((430, 318), (470, 352), (490, 440), (470, 520), (430, 570), (406, 540), (432, 460), (426, 380)), fill: clay, stroke: st(clay-dd, 1pt), close: true)
  curve(((444, 350), (458, 440), (438, 530)), stroke: st(clay-d, 0.8pt))
  // 背视：红褐
  pl(((570, 336), (760, 320), (850, 380), (866, 492), (880, 556), (760, 572), (632, 560), (598, 470)),
     fill: rgb("#a56c4c"), stroke: st(clay-dd, 1pt), close: true)
  for (x, y, w) in ((660, 380, 120), (700, 430, 100), (650, 470, 140)) {
    curve(((x, y), (x + w * 0.5, y - 14), (x + w, y + 6)), stroke: st(clay-d, 0.8pt))
  }
  scale(376, 610)

  // ---------- 第三排 ----------
  // 正视：斜三角形
  pl(((96, 700), (128, 680), (382, 670), (366, 742), (300, 800), (160, 812), (84, 770), (46, 760), (80, 720)),
     fill: sand, stroke: st(clay-dd, 1pt), close: true)
  pl(((110, 690), (350, 682), (340, 720), (124, 730)), fill: rgb("#e0d6c2"), stroke: none, close: true)
  // 侧视
  curve(((438, 682), (470, 686), (502, 730), (490, 786), (456, 828), (428, 842), (410, 818), (452, 770), (448, 716)), fill: clay, stroke: st(clay-dd, 1pt), close: true)
  curve(((458, 704), (474, 760), (442, 814)), stroke: st(clay-d, 0.8pt))
  // 背视
  pl(((576, 678), (820, 672), (880, 740), (906, 830), (820, 856), (690, 830), (610, 790), (574, 714)),
     fill: sand, stroke: st(clay-dd, 1pt), close: true)
  for i in range(0, 3) {
    curve(((620, 720 + i * 26), (730, 708 + i * 24), (850, 744 + i * 26)), stroke: st(clay-d, 0.7pt))
  }
  scale(374, 922)
})
