// 图 6.8 —— “结论”报告后的提问：Gibbs 采样器（原图 747×1399，手绘四格漫画）
// 用 CeTZ 线条与手写风文字重绘四格：讲者、听众、提问、空场。
#import "_kit.typ": *
#let W = 747
#let H = 1399
#let K = kit(W, H, wcm: 11.0)
#let (rect, txt, ln, circle, pl, curve) = (K.rect, K.txt, K.ln, K.circle, K.pl, K.curve)
#set page(width: 11.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Sans SC"), size: 7pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let cs = rgb("#1a1a1a")
    let hands = (size: 7.5pt)
    let hand(x, y, s, size: 7.4pt, anchor: "center") = txt(x, y, s, size: size, fill: cs, anchor: anchor)
    // 日期
    hand(657, 48, [4/7/2003], size: 9pt)
    // ---- 第一格 ----
    rect(42, 70, 682, 380, fill: white, stroke: st(cs, 2.2pt))
    // 投影幕布
    rect(258, 86, 656, 300, fill: white, stroke: st(cs, 1.6pt))
    hand(458, 108, [CONCLUSION], size: 9pt)
    hand(462, 240, [THE END], size: 9pt)
    // 讲者（卷发、眼镜、衬衫、指屏幕）
    circle(160, 150, 24, fill: white, stroke: st(cs, 1.6pt))
    (K.curve)(((138, 140), (146, 122), (164, 120), (178, 132), (170, 145)), stroke: st(cs, 1.6pt))
    circle(152, 150, 7, stroke: st(cs, 1.2pt)); circle(172, 150, 7, stroke: st(cs, 1.2pt))
    ln((159, 150), (165, 150), stroke: st(cs, 1.2pt))
    (K.curve)(((144, 184), (136, 240), (128, 300), (150, 320)), stroke: st(cs, 1.8pt))
    (K.curve)(((176, 184), (196, 230), (232, 246)), stroke: st(cs, 1.8pt))
    (K.pl)(((232, 246), (252, 236), (256, 252), (238, 260)), stroke: st(cs, 1.8pt), close: true)
    (K.curve)(((160, 178), (172, 212), (160, 250), (180, 300)), stroke: st(cs, 1.4pt))
    // 对话气泡
    (K.curve)(((238, 176), (252, 140), (360, 128), (590, 132), (608, 172), (560, 204), (280, 206), (238, 176)), stroke: st(cs, 1.6pt), close: true)
    hand(424, 168, [BLAH BLAH BLAH BLAH!], size: 9pt)
    // 桌子与投影仪
    (K.pl)(((46, 366), (620, 330), (682, 360), (682, 380), (42, 380)), stroke: st(cs, 2.0pt), close: true)
    (K.pl)(((300, 330), (340, 312), (372, 332), (344, 348)), stroke: st(cs, 1.3pt), close: true)
    (K.pl)(((430, 350), (452, 320), (500, 320), (520, 350)), stroke: st(cs, 1.5pt), close: true)
    (K.curve)(((350, 350), (368, 360), (392, 340), (412, 352)), stroke: st(cs, 1.0pt))
    // ---- 第二格 ----
    rect(36, 424, 690, 760, fill: white, stroke: st(cs, 2.2pt))
    // 听众（六个头像）
    let heads = ((84, 566), (166, 546), (270, 548), (382, 550), (470, 566), (582, 574))
    for (i, (hx, hy)) in heads.enumerate() {
      circle(hx, hy, 24, fill: white, stroke: st(cs, 1.6pt))
      // 头发/眼镜/表情
      if i == 2 { (K.curve)(((244, 540), (260, 518), (292, 524), (298, 548)), stroke: st(cs, 1.5pt)); circle(hx - 8, hy + 2, 6, stroke: st(cs, 1.0pt)); circle(hx + 10, hy + 2, 6, stroke: st(cs, 1.0pt)); ln((hx - 2, hy + 2), (hx + 4, hy + 2), stroke: st(cs, 1.0pt)) }
      else { circle(hx - 7, hy - 4, 2.4, fill: cs); circle(hx + 7, hy - 4, 2.4, fill: cs); (K.curve)(((hx - 6, hy + 8), (hx, hy + 12), (hx + 6, hy + 8)), stroke: st(cs, 1.2pt)) }
      // 身体
      (K.curve)(((hx - 20, hy + 34), (hx - 26, hy + 90), (hx + 24, hy + 90), (hx + 20, hy + 34)), stroke: st(cs, 1.4pt))
    }
    // 举手与 CLAP 文字
    let claps = ((100, 486), (204, 492), (296, 506), (418, 508), (382, 640), (546, 644), (630, 596))
    for (x, y) in claps { hand(x, y, [CLAP], size: 8pt) }
    // 桌子
    (K.pl)(((36, 640), (678, 650), (678, 690), (36, 700)), stroke: st(cs, 1.8pt), close: true)
    (K.curve)(((46, 760), (120, 700), (220, 700)), stroke: st(cs, 1.4pt))
    // 睡觉的人（Z Z Z）
    hand(470, 506, [Z], size: 9pt); hand(456, 524, [Z], size: 9pt); hand(446, 540, [Z], size: 9pt)
    // ---- 第三格 ----
    rect(34, 788, 696, 1102, fill: white, stroke: st(cs, 2.2pt))
    rect(184, 826, 684, 1010, fill: white, stroke: st(cs, 1.6pt))
    // 讲者
    circle(146, 870, 24, fill: white, stroke: st(cs, 1.6pt))
    (K.curve)(((124, 860), (132, 842), (150, 840), (164, 852), (156, 866)), stroke: st(cs, 1.6pt))
    circle(138, 870, 7, stroke: st(cs, 1.2pt)); circle(158, 870, 7, stroke: st(cs, 1.2pt))
    ln((145, 870), (151, 870), stroke: st(cs, 1.2pt))
    (K.curve)(((130, 904), (122, 960), (128, 1002)), stroke: st(cs, 1.8pt))
    (K.curve)(((162, 904), (176, 960), (168, 1002)), stroke: st(cs, 1.8pt))
    (K.curve)(((146, 898), (154, 940), (146, 980)), stroke: st(cs, 1.4pt))
    // 气泡
    (K.curve)(((174, 902), (192, 848), (360, 834), (620, 840), (640, 900), (600, 958), (250, 962), (174, 902)), stroke: st(cs, 1.6pt), close: true)
    hand(406, 870, [无更多 QUESTIONS? WELL,], size: 8pt)
    hand(406, 894, [I CAN TELL YOU 全部关于], size: 8pt)
    hand(406, 918, [MY GIBBS SAMPLER!], size: 8pt)
    // 桌子
    (K.pl)(((36, 1084), (610, 1050), (696, 1084), (696, 1102), (34, 1102)), stroke: st(cs, 2.0pt), close: true)
    (K.pl)(((310, 1050), (340, 1034), (366, 1050), (340, 1062)), stroke: st(cs, 1.3pt), close: true)
    (K.pl)(((430, 1068), (450, 1038), (500, 1038), (518, 1068)), stroke: st(cs, 1.5pt), close: true)
    // ---- 第四格 ----
    rect(32, 1128, 700, 1350, fill: white, stroke: st(cs, 2.2pt))
    // 空桌子与三把椅子
    (K.pl)(((44, 1220), (660, 1220), (700, 1296), (32, 1296)), stroke: st(cs, 1.8pt), close: true)
    (K.pl)(((44, 1248), (32, 1296)), stroke: st(cs, 1.4pt))
    for x in (120, 300, 480, 580) {
      (K.pl)(((x, 1170), (x + 36, 1170), (x + 32, 1202), (x + 4, 1202)), stroke: st(cs, 1.4pt), close: true)
    }
    hand(330, 1158, [ ], size: 8pt)
    hand(690, 1236, [ ], size: 8pt)
  })
}
