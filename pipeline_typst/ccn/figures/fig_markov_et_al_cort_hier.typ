// Markov et al. 皮层层级：1-10 级区域分布与连接束示意
#set page(width: 15cm, height: 13.53cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(2022, 1824, wcm: 15.0)
#let (P, txt, rect, ln, arr) = (K.P, K.txt, K.rect, K.ln, K.arr)
#let blue = rgb("#d8ecfa")
#let grn = rgb("#d8f0d8")
#context canvas({
  draw.rect(P(0,0), P(2022,1824), fill: white, stroke: none)
  // 左侧层级标尺
  ln((100, 60), (100, 1700), stroke: st(ink, 1.2pt))
  for v in range(1, 11) {
    let y = 1700 - v * 164
    ln((90, y), (100, y), stroke: st(ink, 0.8pt))
    txt(76, y, [#v], size: 8pt, anchor: "end")
  }
  txt(60, 1720, [层级], size: 8pt)
  // 两个着色区域：左侧蓝色（腹侧/背侧早期），右侧绿色（顶叶/额叶）
  rect(160, 190, 1080, 1500, fill: blue, stroke: st(rgb("#3a7ec0"), 1.0pt), radius: 20pt)
  rect(1100, 300, 1900, 1300, fill: grn, stroke: st(rgb("#2e8b2e"), 1.0pt), radius: 20pt)
  // 区域框：(name, x, y, w)
  let areas = (
    ("V1", 760, 1420, 130), ("V2", 900, 1340, 100), ("V3", 680, 1200, 90), ("V4", 330, 1100, 90), ("V3A", 1120, 860, 90),
    ("MT", 1220, 1090, 100), ("MST", 1260, 620, 90), ("FST", 1600, 890, 110), ("TEO", 400, 900, 100), ("TEpd", 400, 660, 110),
    ("TH/TF", 230, 470, 120), ("8L", 980, 1120, 80), ("8m", 980, 790, 90), ("LIP", 1280, 800, 90), ("DP", 1280, 940, 80),
    ("7A", 1480, 610, 90), ("STPp", 1380, 470, 100), ("STPc", 1620, 440, 100), ("per", 660, 250, 110),
  )
  for (name, x, y, w) in areas {
    rect(x, y, x + w, y + 62, fill: white, stroke: st(ink, 1.0pt))
    txt(x + w / 2, y + 32, name, size: 8pt)
  }
  // 连接线（多束灰线）
  let links = (((825, 1420), (860, 1340)), ((860, 1340), (720, 1200)), ((720, 1200), (375, 1100)), ((720, 1200), (1160, 860)),
               ((375, 1100), (450, 900)), ((450, 900), (450, 660)), ((450, 660), (290, 470)), ((1160, 860), (1280, 800)),
               ((1280, 800), (1280, 940)), ((1160, 860), (1220, 1090)), ((1020, 1120), (1220, 1090)),
               ((1330, 620), (1380, 470)), ((1330, 620), (1620, 440)), ((1330, 620), (1480, 610)), ((1280, 800), (1330, 620)),
               ((1020, 790), (1280, 800)), ((1020, 790), (1160, 860)), ((1280, 620), (1330, 620)), ((375, 1100), (290, 470)))
  for (a, b) in links { ln(a, b, stroke: st(rgb("#555555"), 1.2pt)) }
})
