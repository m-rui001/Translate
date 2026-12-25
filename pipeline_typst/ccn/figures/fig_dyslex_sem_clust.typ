// 语义聚类树（TrainPats Semantics）: 树状图与坐标轴 X/Y
#set page(width: 14cm, height: 12.09cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1443
#let H = 1246
#let K = kit(W, H, wcm: 14.0)
#let (P, txt, ln, rect, arr, pl) = (K.P, K.txt, K.ln, K.rect, K.arr, K.pl)
// 递归画树：简化 dendrogram
#let leaf(x, y, name) = { txt(x + 4, y, name, size: 5pt, anchor: "start") }
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  txt(640, 60, [训练模式语义聚类图], size: 9pt)
  // 坐标轴
  arr((100, 1140), (1380, 1140), scale: 0.5)
  arr((100, 1140), (100, 160), scale: 0.5)
  txt(530, 1200, [X], size: 9pt)
  txt(50, 520, [Y], size: 9pt)
  for v in (0, 10, 20, 30) {
    let y = 1140 - v * 28
    ln((96, y), (104, y), stroke: st(ink, 0.6pt))
    txt(88, y, [#v], size: 6pt, anchor: "end")
  }
  for v in (0, 4, 8) {
    let x = 100 + v * 145
    ln((x, 1136), (x, 1144), stroke: st(ink, 0.6pt))
    txt(x, 1160, [#v], size: 6pt)
  }
  // 树：左侧大主干，分上两簇（face/tent 等）与下簇（look/boy 等）
  let spine = ((100, 760), (170, 760), (170, 500), (230, 500), (230, 320), (300, 320), (300, 200), (420, 200))
  pl(spine, stroke: st(ink, 0.8pt))
  // 顶部大簇（30 附近）的分支和叶子标签
  let top = (("face", 200), ("eye", 228), ("mouth", 256), ("chair", 284), ("stay", 312), ("fact", 340), ("ease", 368), ("hint", 396),
             ("plan", 424), ("wine", 452), ("role", 480), ("coin", 508), ("seat", 536), ("past", 564), ("gain", 592), ("box", 620),
             ("cost", 648), ("tube", 676), ("sink", 704), ("tent", 732), ("face", 760), ("girl", 788), ("hair", 816), ("leaf", 844),
             ("soup", 872), ("boot", 900), ("song", 928), ("wave", 956), ("rest", 984), ("fast", 1012))
  for (i, item) in top.enumerate() {
    let x0 = 300 + i * 16
    let y = 180 + i * 28
    pl(((x0 - 16, 180 + (i - 1) * 28), (x0, y)), stroke: st(ink, 0.6pt))
    leaf(420 + i * 16, y, item.at(0))
  }
  // 底部簇（5-15 附近）
  let bottom = (("look", 0), ("boy", 1), ("girl", 2), ("star", 3), ("cat", 4), ("rat", 5), ("dog", 6), ("cage", 7), ("coat", 8), ("rope", 9), ("mall", 10), ("grow", 11), ("seed", 12))
  pl(((100, 1060), (230, 1060), (230, 980), (500, 980)), stroke: st(ink, 0.8pt))
  for (i, item) in bottom.enumerate() {
    let y = 840 + i * 24
    pl(((500, 840 + i * 24), (560, y)), stroke: st(ink, 0.6pt))
    leaf(570, y, item.at(0))
  }
  // 右上方 Y 轴图例小横线
  txt(1100, 130, [Y —], size: 7pt)
})
