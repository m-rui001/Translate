// 图 5.1：约翰·希尔《评论》（1751）副本（左：印刷扉页，右：手写替代扉页与边缘附注）。
// 双页扫描件重排：印刷体用 Times New Roman，手写体用 Brush Script MT 近似；页面 15 × 19.86 cm。
// 坐标沿用原图像素（1419 × 1878，左上原点、y 向下）。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let H = W * 1878 / 1419
#let u = W / 1419
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

#let ink = rgb("#33291c")
#let paper = rgb("#ece5d2")
#let serif = ("Times New Roman", "Noto Serif SC")
#let script = ("Brush Script MT", "Lucida Handwriting", "Times New Roman")

// 印刷体（可指定字号、斜体、加粗、字距）
#let pt(x, y, s, size: 9pt, italic: false, bold: false, anchor: "center") = draw.content(P(x, y), text(font: serif, size: size * 0.68, style: if italic { "italic" } else { "normal" }, weight: if bold { "bold" } else { "regular" })[#s], anchor: anchor)
// 手写体
#let hw(x, y, s, size: 13pt, anchor: "center") = draw.content(P(x, y), text(font: script, size: size, fill: rgb("#3f3020"))[#s], anchor: anchor)

// 手写附注（逆时针旋转 90°，沿书脊边排列）
#let note-lines = (
  [Mr Hill's just], [as much a], [Lying & abusive], [Representation], [of the Works],
  [of the Royal Society], [of London, as], [what ever], [has been wrote], [by any other],
  [man, & is], [altogether], [as full of], [Nonsense,], [as any of the], [writings of],
  [the Revd Mr], [John Hill!!], [As to Adair's], [I think it is], [the best of],
  [the Pamphlets &c], [& Adair's], [being a], [Representation], [of the], [Works of the],
  [R. Society], [& all the], [rest are], [puff'd off], [by the], [Booksellers], [&c &c &c],
)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#context canvas({
  // 黑底，左页只露出上半截（下方黑底），右页整页
  draw.rect(P(0, 0), P(1419, 1878), fill: rgb("#14120f"), stroke: none)
  draw.rect(P(0, 0), P(583, 1035), fill: paper, stroke: none)
  draw.rect(P(583, 0), P(1419, 1878), fill: paper, stroke: none)
  // 中缝书脊阴影
  draw.rect(P(578, 0), P(592, 1878), fill: rgb("#4a4032"), stroke: none)

  // ================= 左页：印刷扉页（右侧被页边裁切） =================
  pt(330, 68, [A], size: 10pt)
  pt(400, 112, [R E V I E], size: 24pt)
  pt(400, 178, [Of the Works of the], size: 9.5pt)
  pt(430, 218, [Royal Society of Lond], size: 20pt, italic: true)
  pt(400, 258, [C O N T A I N I N G], size: 9pt)
  pt(400, 292, [ANIMADVERSIONS on such of the], size: 11.5pt)
  pt(400, 322, [as deserve PARTICULAR OBSERVATI], size: 12pt)
  pt(400, 358, [I N  E I G H T  P A R T], size: 15pt)
  pt(400, 388, [Under the several Heads of], size: 9pt)
  // 左侧四个词
  pt(250, 428, [ARTS,], size: 11pt)
  pt(255, 448, [ANTIQUITIES,], size: 11pt)
  pt(250, 468, [MEDICINE,], size: 11pt)
  pt(255, 488, [MIRACLES,], size: 11pt)
  // 右侧四个词（右缘裁切）
  pt(520, 428, [ZOOPHYT], size: 11pt)
  pt(505, 448, [ANIMALS,], size: 11pt)
  pt(520, 468, [VEGETABL], size: 11pt)
  pt(505, 488, [MINERALS], size: 11pt)
  // 大括号
  draw.line(P(388, 415), P(398, 415), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(398, 415), P(380, 455), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(380, 455), P(398, 495), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(398, 495), P(388, 495), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(120, 512), P(583, 512), stroke: (paint: ink, thickness: 1.6pt))
  pt(400, 532, [By JOHN HILL, M], size: 14pt)
  pt(360, 554, [\*Acad. Reg. Scient. Burd. &c. Soc.], size: 8.5pt, italic: true)
  draw.line(P(120, 566), P(583, 566), stroke: (paint: ink, thickness: 0.8pt))
  pt(400, 582, [—Like a rolling Stone], size: 7.5pt, italic: true)
  pt(400, 598, [They giddy Dulness still shall lumber on,], size: 7.5pt, italic: true)
  pt(400, 613, [Safe in its Heaviness can never stroy,], size: 7.5pt, italic: true)
  pt(400, 628, [And licks up ev'ry Blockhead in its Way.], size: 7.5pt, italic: true)
  pt(540, 644, [DUNCLA], size: 7.5pt, italic: true)
  draw.line(P(120, 660), P(583, 660), stroke: (paint: ink, thickness: 1.4pt))
  pt(400, 682, [L O N D O N :], size: 10pt)
  pt(400, 708, [Printed for R. GRIFFITHS, at the Dunclad in St. P], size: 9.5pt)
  pt(400, 726, [Yard, 1751.], size: 9.5pt)
  // 印章框与手写藏印
  draw.rect(P(300, 748), P(540, 800), stroke: (paint: rgb("#6d6252"), thickness: 0.9pt))
  hw(420, 772, [Soc. Regis Lond.], size: 9pt)
  // 左页左缘的手写批注（被裁切）
  hw(40, 640, [Here a head], size: 9pt, anchor: "north-west")
  hw(0, 660, [words abridg'd], size: 9pt, anchor: "north-west")
  hw(0, 680, [as will bear], size: 9pt, anchor: "north-west")
  hw(0, 700, [by construction], size: 9pt, anchor: "north-west")
  hw(0, 720, [some at all], size: 9pt, anchor: "north-west")
  hw(0, 740, [not as you please], size: 9pt, anchor: "north-west")

  // ================= 右页：手写替代扉页 =================
  hw(1030, 508, [A], size: 16pt)
  hw(1010, 560, [Lying and an abusive Representation], size: 14pt)
  hw(1010, 603, [of the Works of the], size: 12pt)
  hw(1010, 658, [Royal Society of London], size: 24pt)
  hw(1010, 705, [containing], size: 12pt)
  hw(1010, 752, [Animadversions on such of the Papers], size: 13pt)
  hw(1010, 795, [as the Malicious Author design'd to], size: 13pt)
  hw(1010, 838, [change, mangle, & contradict.], size: 13pt)
  hw(1010, 882, [In Eight parts], size: 14pt)
  hw(1010, 920, [under the several Heads], size: 11pt)
  // 八个词两列
  hw(820, 958, [Malice], size: 12pt)
  hw(1160, 958, [Forgery], size: 12pt)
  hw(810, 998, [Lyes], size: 12pt)
  hw(1150, 998, [Abuse], size: 12pt)
  hw(840, 1038, [Scandal], size: 12pt)
  hw(1140, 1038, [Vilany], size: 12pt)
  hw(880, 1078, [Contradiction], size: 12pt)
  hw(1170, 1078, [Nonsense], size: 12pt)
  draw.line(P(720, 1108), P(1340, 1108), stroke: (paint: ink, thickness: 1.1pt))
  hw(1010, 1148, [By John Hill.  Herb Gatherer], size: 14pt)
  hw(1010, 1198, [Kiss'd off Player.  Broken Apothecary], size: 14pt)
  hw(1010, 1245, [&c  &c  &c.], size: 12pt)
  draw.line(P(720, 1272), P(1340, 1272), stroke: (paint: ink, thickness: 1.1pt))
  // 扉页题诗
  let poem = (
    [There is a Lust in Man no charm can tame,],
    [Of loudly publishing their Neighbours shame:],
    [On Eagles wings immortal Scandals fly,],
    [While Vertuous Actions are but born and dye.],
    [Under the worst of Poisons, e'er finds,],
    [An easy Entrance on ignoble Minds.  — Revd. —],
  )
  for (i, ln) in poem.enumerate() {
    hw(1010, 1338 + i * 44, ln, size: 12pt)
  }
  // 左侧边缘手写附注（旋转 90°，沿书脊）
  draw.content(P(660, 390), rotate(90deg, reflow: true, text(font: script, size: 5.6pt, fill: rgb("#3f3020"))[#note-lines.join(linebreak())]), anchor: "center")
})
