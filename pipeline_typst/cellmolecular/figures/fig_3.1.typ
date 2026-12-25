// =====================================================================
// 图 3.1 —— 蛋白质结构的四个层次（Levels of Protein Structure）
// 原图：figures/fig_3.1.jpeg（1290×1085）
// 四个分区：一级（氨基酸序列）、二级（α 螺旋 / β 折叠）、三级（球状折叠）、
// 四级（多亚基组装）。全部用 CeTZ 矢量路径与文字重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, purple, orange, blue, st

#let W = 1290
#let H = 1085
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 紫色/橙色蛋白示意色
#let vpurple = rgb("#6a3d9f")
#let vorange = rgb("#f2a11b")
#let hblue = rgb("#1a1ac8")
#let body = rgb("#111111")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 总标题 ----------------
  txt(600, 45, [蛋白质结构水平], size: 16pt, weight: "bold")
  // 标题左右装饰横线
  ln((20, 70), (150, 70), stroke: st(rgb("#999999"), 0.6pt))
  ln((1050, 70), (1180, 70), stroke: st(rgb("#999999"), 0.6pt))

  // ================= 一级结构（左上） =================
  txt(345, 150, [primary (1#super[0])], size: 11pt, fill: hblue, weight: "bold")
  txt(210, 195, [H#sub[2]N], size: 10.5pt)
  txt(215, 230, [（氨基端）], size: 10pt)
  // 紫色卷曲主链
  curve(((298, 215), (330, 230), (360, 255), (330, 275), (370, 300), (450, 315), (530, 315),
         (500, 300), (400, 315), (280, 320), (230, 310), (180, 320), (185, 330), (260, 330),
         (360, 340), (420, 355)), stroke: st(vpurple, 2.2pt))
  txt(360, 352, [COOH], size: 10.5pt)
  txt(360, 385, [（羧基端）], size: 10pt)

  // 化学式小行：H-N-C-C-N-C-C-N-C-C-N-C-C-O-
  // 原子中心 x 位置
  let ax = (28, 75, 122, 170, 223, 270, 320, 373, 420, 470, 525, 572, 622, 670, 700)
  let alab = ([H], [N], [C], [C], [N], [C], [C], [N], [C], [C], [N], [C], [C], [O], [])
  let ay = 430
  for i in range(alab.len()) {
    if alab.at(i) != [] { txt(ax.at(i), ay, alab.at(i), size: 6.8pt) }
  }
  // 主链水平单键
  for i in range(alab.len() - 2) {
    ln((ax.at(i) + 12, ay), (ax.at(i + 1) - 12, ay), stroke: st(body, 1.2pt))
  }
  // 双键（O=C）
  for cx in (170, 320, 470, 622) {
    txt(cx, 395, [O], size: 6.8pt)
    ln((cx - 9, 405), (cx - 9, 423), stroke: st(body, 1.1pt))
    ln((cx + 9, 405), (cx + 9, 423), stroke: st(body, 1.1pt))
  }
  // R 基标注（C 上方）
  for (cx, lab) in ((122, [R#sub[1]]), (270, [R#sub[2]]), (420, [R#sub[3]]), (572, [R#sub[4]])) {
    txt(cx, 400, lab, size: 6.8pt)
    ln((cx, 412), (cx, 423), stroke: st(body, 1.1pt))
  }
  // N-H / C-H（上/下）
  for cx in (75, 373, 525) {
    txt(cx, 403, [H], size: 6.4pt)
  }
  for cx in (122, 270, 420, 572) {
    ln((cx, 437), (cx, 452), stroke: st(body, 1.1pt))
    txt(cx, 460, [H], size: 6.4pt)
  }
  txt(75, 460, [H#super[+]], size: 6.4pt)
  // 末端 O-
  ln((670, 430), (690, 430), stroke: st(body, 1.1pt))
  txt(700, 420, [O#super[−]], size: 6.4pt)

  // 一级说明文字
  txt(305, 522, [...#emph[氨基酸] are linked by #emph[肽] \ bonds in a polypeptide chain.], size: 9.4pt, width: 560, anchor: "north")

  // ================= 二级结构（右上） =================
  txt(935, 150, [secondary (2#super[0])], size: 11pt, fill: hblue, weight: "bold")
  // α 螺旋：紫色连续锯齿
  let hel = ()
  for i in range(12) {
    hel.push((780 + (if calc.odd(i) { 25 } else { 0 }), 200 + i * 17))
  }
  poly(hel, stroke: st(vpurple, 4.2pt))
  // β 折叠：紫色折纸带
  let zig = ((1005, 200), (1085, 225), (1005, 250), (1085, 275), (1005, 300),
             (1085, 325), (1005, 350), (1085, 375), (1005, 400))
  poly(zig, stroke: st(vpurple, 1.2pt), fill: rgb("#d9cde8"), close: true)
  // 折痕线
  for i in (1, 3, 5, 7) {
    ln((1005, 200 + i * 25), (1085, 225 + i * 25), stroke: st(rgb("#b9a8d6"), 0.7pt))
  }

  // 二级说明文字
  txt(933, 425, [...#emph[通常] form an #text(fill: vpurple, style: "italic")[α-螺旋] (left) or \ #text(fill: vpurple, style: "italic")[折叠片层] (right) when H- \ bonds form between H and O \ atoms on nearby amino acids \ along the peptide backbone of the \ chain.], size: 9.4pt, width: 600, anchor: "north")

  // ================= 三级结构（左下） =================
  txt(300, 630, [tertiary (3#super[0])], size: 11pt, fill: hblue, weight: "bold")
  // 紫色球状折叠路径
  curve(((250, 745), (285, 690), (330, 670), (350, 690), (300, 720), (250, 760), (230, 800),
         (260, 830), (320, 815), (350, 760), (385, 720), (400, 745), (385, 800), (340, 840),
         (290, 850), (250, 825), (270, 780), (330, 760), (365, 790), (345, 830), (300, 835),
         (280, 800), (305, 755), (355, 735), (390, 775), (370, 820)), stroke: st(vpurple, 3.4pt))
  txt(305, 885, [在这个球状蛋白质中的多肽\蛋白质中，多肽折叠，使得疏水性\氨基酸最终位于内部，而\亲水性氨基酸则位于\蛋白质表面。], size: 9.4pt, width: 590, anchor: "north")

  // ================= 四级结构（右下） =================
  txt(1005, 645, [quaternary (4#super[0])], size: 11pt, fill: hblue, weight: "bold")
  // 橙色亚基（左后）
  curve(((880, 720), (905, 695), (940, 720), (950, 760), (930, 800), (900, 830), (870, 810),
         (855, 770), (865, 735), (900, 710), (935, 740), (945, 785), (920, 820), (885, 800),
         (875, 760), (900, 735), (925, 765), (900, 790)), stroke: st(vorange, 3.4pt))
  // 紫色亚基（右前）
  curve(((990, 710), (1035, 700), (1075, 735), (1090, 780), (1065, 820), (1020, 840), (975, 815),
         (960, 770), (985, 730), (1025, 720), (1055, 755), (1050, 800), (1010, 815), (985, 785),
         (1000, 745), (1035, 745), (1060, 775), (1030, 805), (1000, 790), (1010, 760)), stroke: st(vpurple, 3.4pt))
  txt(1010, 885, [The 4#super[th] level of structure forms \ when two or more polypeptides \ combine to make a biologically \ functional protein.], size: 9.4pt, width: 610, anchor: "north")
})
