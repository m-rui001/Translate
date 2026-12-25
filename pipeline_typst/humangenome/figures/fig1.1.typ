// 图 1.1 —— 装满基因组“零件”的纸箱：人类基因组计划完成后的定制基因组
// 原图 1397×1568：纸箱内堆放红色 DNA 链，四颗彩色球体代表基因组“元件”，上方标注两条序列
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st, mblue, dred, green, purple
#let W = 1397
#let H = 1568
#let wcm = 9.8
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 纸箱各面（棕色卡纸）
  let card = rgb("#a9825e")
  let card2 = rgb("#8d6a49")
  let ol = st(rgb("#1a1a2e"), 2.4pt)
  // 后侧内壁
  pl(((470, 420), (1135, 385), (1130, 650), (490, 660)), fill: card2, stroke: ol, close: true)
  // 左侧翻盖
  pl(((470, 420), (30, 1130), (240, 1150), (490, 700)), fill: card, stroke: ol, close: true)
  // 右侧翻盖
  pl(((1135, 385), (1360, 800), (1120, 940), (1130, 650)), fill: card, stroke: ol, close: true)
  // 箱口内底（阴影）
  pl(((490, 660), (1130, 650), (1120, 940), (450, 960)), fill: card2, stroke: ol, close: true)
  // 前沿翻盖
  pl(((450, 960), (1120, 940), (900, 1180), (250, 1180)), fill: card, stroke: ol, close: true)
  // 左侧外翻小盖
  pl(((30, 1130), (240, 1150), (420, 1300), (120, 1310)), fill: card2, stroke: ol, close: true)
  // 箱体正面
  pl(((250, 1180), (900, 1180), (900, 1530), (250, 1530)), fill: card, stroke: ol, close: true)
  // 箱体右侧面
  pl(((900, 1180), (1120, 940), (1120, 1280), (900, 1530)), fill: card2, stroke: ol, close: true)
  // 红色 DNA 链：底部乱团 + 向上盘旋的双螺旋
  let red = rgb("#d1401f")
  for i in range(26) {
    let y = 1040 - i * 33
    let cx = 760 + 70 * calc.sin(i * 0.9)
    let r = if i < 6 { 110 } else { 22 }
    // 盘旋链：两条相位相反的波浪线
    let yy = 1180 - i * 10
    let xx = 760 + 22 * calc.sin(i * 0.85) + i * 2.2
    curve(((xx - 20, 1080 - i * 26), (xx, 1060 - i * 28), (xx + 20, 1080 - i * 26)), stroke: st(red, 3pt))
  }
  // 向上的双螺旋（两条交错正弦线）
  let N = 70
  let ptsA = ()
  let ptsB = ()
  for i in range(N) {
    let t = i / (N - 1)
    let y = 1000 - t * 850
    let xc = 860 - t * 80
    let amp = 30 * (0.4 + 0.6 * (1 - t))
    ptsA.push((xc + amp * calc.sin(t * 14), y))
    ptsB.push((xc - amp * calc.sin(t * 14), y))
  }
  curve(ptsA, stroke: st(red, 2.4pt))
  curve(ptsB, stroke: st(red, 2.4pt))
  // 底部缠绕乱线
  for j in range(18) {
    let y0 = 1020 + 26 * (calc.rem(j, 6))
    let x0 = 590 + 22 * j
    curve(((x0, y0), (x0 + 35, y0 - 18), (x0 + 70, y0 + 6), (x0 + 95, y0 - 10)), stroke: st(red, 5pt))
  }
  // 四颗球体（渐变感：主体 + 高光）
  circle(430, 310, 178, fill: rgb("#b465a8"), stroke: st(rgb("#2a2035"), 2.4pt))
  circle(380, 250, 90, fill: rgb("#cb8fc0"))
  circle(610, 450, 168, fill: rgb("#7ba7c4"), stroke: st(rgb("#2a2035"), 2.4pt))
  circle(560, 390, 85, fill: rgb("#a3c6dc"))
  circle(1170, 350, 175, fill: rgb("#86b06a"), stroke: st(rgb("#2a2035"), 2.4pt))
  circle(1120, 290, 88, fill: rgb("#a9c98e"))
  circle(850, 790, 155, fill: rgb("#9b6bb5"), stroke: st(rgb("#2a2035"), 2.4pt))
  circle(810, 740, 78, fill: rgb("#bb92d0"))
  // 球体上的细线（连接线）
  pl(((560, 560), (555, 640), (575, 675), (575, 720)), stroke: st(rgb("#2a2035"), 1.5pt))
  pl(((1140, 520), (1120, 610), (1160, 660), (1150, 720)), stroke: st(rgb("#2a2035"), 1.5pt))
  pl(((880, 950), (900, 1020), (850, 1060)), stroke: st(rgb("#2a2035"), 1.5pt))
  // 右上方手写序列（红字，斜向）
  let seq1 = "ACTGCTACGATTG"
  let seq2 = "TGAACGATGCATAAC"
  for (i, ch) in seq1.codepoints().enumerate() {
    txt(752 + i * 36, 195 - i * 20, ch, size: 6pt, fill: red, angle: -27deg)
  }
  for (i, ch) in seq2.codepoints().enumerate() {
    txt(778 + i * 34, 295 - i * 19, ch, size: 6pt, fill: red, angle: -27deg)
  }
})
