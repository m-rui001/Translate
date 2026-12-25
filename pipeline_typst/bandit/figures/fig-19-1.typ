// =====================================================================
// 图 19.1 —— 随机线性赌博机上 UCB 与 LinUCB 的遗憾对比
// 原图：figures/fig-19-1.png（978×364，R 风格绘图）
// 左：k = 2、n = 1000，次优间隙变化（横轴 0..1），纵轴遗憾 0..2000；
// 右：d = 5、n = 5000，动作与参数均匀分布在球面上，横轴 0..1000，
// 纵轴遗憾 0..4000。点线为 LinUCB，粗实线为 UCB。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 978
#let H = 364
#let WCM = 15.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 左图 LinUCB（点线）与 UCB（实线）
#let l-lin = ((26, 342), (32, 300), (40, 250), (48, 195), (55, 160), (70, 104), (85, 71), (100, 50), (115, 41), (130, 40), (145, 44), (160, 51), (175, 60), (190, 72), (205, 84), (220, 97), (250, 116), (280, 132), (310, 144), (350, 160), (390, 172), (410, 180))
#let l-ucb = ((26, 342), (32, 300), (40, 252), (55, 196), (70, 168), (85, 155), (100, 149), (110, 148), (130, 170), (145, 183), (160, 196), (175, 201), (190, 212), (205, 225), (220, 238), (250, 257), (280, 270), (310, 285), (340, 296), (370, 303), (400, 315), (410, 320))

// 右图 LinUCB（点线）与 UCB（实线）
#let r-lin = ((561, 315), (572, 282), (585, 272), (600, 276), (615, 283), (640, 285), (700, 287), (800, 289), (900, 291), (961, 292))
#let r-ucb = ((561, 317), (565, 300), (575, 268), (590, 204), (615, 160), (640, 129), (665, 100), (690, 84), (715, 75), (740, 68), (765, 64), (790, 60), (815, 58), (840, 55), (865, 52), (890, 48), (915, 45), (940, 42), (961, 38))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图 =================
  rect(16, 16, 417, 342, fill: none, stroke: st(ink, 1.1pt))
  // 刻度（朝内）
  for (x, lab) in ((16, "0"), (96, "0.2"), (177, "0.4"), (257, "0.6"), (337, "0.8"), (417, "1")) {
    ln((x, 16), (x, 26), stroke: st(ink, 1pt))
    ln((x, 342), (x, 332), stroke: st(ink, 1pt))
    txt(x, 356, lab, size: 12pt)
  }
  for (y, lab) in ((85, "2,000"), (210, "1,000"), (335, "0")) {
    ln((16, y), (26, y), stroke: st(ink, 1pt))
    ln((417, y), (407, y), stroke: st(ink, 1pt))
    txt(10, y, lab, size: 12pt, anchor: "east")
  }
  // 曲线
  draw.line(..l-lin.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 4.2pt, dash: (2.2pt, 3.2pt)))
  draw.line(..l-ucb.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 3.6pt))
  // 图例框
  rect(204, 32, 403, 120, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(215, 56), P(267, 56), stroke: st(ink, 4.2pt, dash: (2.2pt, 3.2pt)))
  txt(278, 56, [LinUCB], size: 14pt, anchor: "west")
  draw.line(P(215, 92), P(267, 92), stroke: st(ink, 3.6pt))
  txt(278, 92, [UCB], size: 14pt, anchor: "west")

  // ================= 右图 =================
  rect(561, 16, 961, 342, fill: none, stroke: st(ink, 1.1pt))
  for (x, lab) in ((561, "0"), (641, "200"), (721, "400"), (801, "600"), (881, "800"), (961, "1,000")) {
    ln((x, 16), (x, 26), stroke: st(ink, 1pt))
    ln((x, 342), (x, 332), stroke: st(ink, 1pt))
    txt(x, 356, lab, size: 12pt)
  }
  for (y, lab) in ((37, "4,000"), (177, "2,000"), (317, "0")) {
    ln((561, y), (571, y), stroke: st(ink, 1pt))
    ln((961, y), (951, y), stroke: st(ink, 1pt))
    txt(555, y, lab, size: 12pt, anchor: "east")
  }
  draw.line(..r-lin.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 4.2pt, dash: (2.2pt, 3.2pt)))
  draw.line(..r-ucb.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 3.6pt))
  // 图例框
  rect(565, 27, 772, 114, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(580, 50), P(640, 50), stroke: st(ink, 4.2pt, dash: (2.2pt, 3.2pt)))
  txt(652, 50, [LinUCB], size: 14pt, anchor: "west")
  draw.line(P(580, 87), P(640, 87), stroke: st(ink, 3.6pt))
  txt(652, 87, [UCB], size: 14pt, anchor: "west")
})
