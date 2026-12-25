// =====================================================================
// 图 20.6 —— 在潮池中构建 RNA 世界：RNA 聚合物的复制
// 原图：figures/fig_20.6.png（1139×774）
// A：退潮/蒸发/浓缩/烘烤 → 无机催化生成随机 RNA 聚合物；
// B：涨潮聚合物分散，形成不完美氢键（错配碱基标红）；
// C：进一步浓缩 + 无机催化聚合出“互补”RNA 链；
// D：潮汐循环使海水中形成相关 RNA 序列群体（多条倾斜/错配双链与游离碱基）。
// 碱基配色：A 蓝、C 绿、G 红、U 橙（与原图一致）；错配碱基用亮红突出。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1139
#let H = 774
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let bblue = rgb("#1020c0")
#let cA = rgb("#2b3fb0")
#let cC = rgb("#1e8a3a")
#let cG = rgb("#c02020")
#let cU = rgb("#b5651d")
#let bad = rgb("#e01010")
#let bcol(ch, isbad: false) = if isbad { bad } else if ch == "A" { cA } else if ch == "C" { cC } else if ch == "G" { cG } else { cU }

#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1) * 43758.5453
  v - calc.floor(v)
}

// 绘制一条双链梯子：x,y 为顶链首字母中心；字符串用 "-" 分隔碱基
// dy 为上下链纵向间距（像素），ang 为整条链倾斜角（度），mis 为错配的下链位置
#let ladder(x, y, top, bot, dy: 56, ang: 0deg, mis: (), step: 21, size: 6.8pt) = {
  let a = ang
  let ca = calc.cos(a); let sa = calc.sin(a)
  let T(px, py) = {
    let dx = px - x
    let dy2 = py - y
    (x + dx * ca - dy2 * sa, y + dx * sa + dy2 * ca)
  }
  let ts = top.split("-")
  let bs = bot.split("-")
  let n = calc.min(ts.len(), bs.len())
  for i in range(n) {
    let lx = x + i * step
    let tp = T(lx, y)
    let bp = T(lx, y + dy)
    // 氢键（点线），上下各留出字母高度
    let hb0 = T(lx, y + 13)
    let hb1 = T(lx, y + dy - 13)
    ln(hb0, hb1, stroke: st(ink, 1.1pt, dash: (1.4pt, 2.2pt)))
    txt(tp.at(0), tp.at(1), ts.at(i), size: size, weight: "bold", fill: bcol(ts.at(i)))
    let m = mis.contains(i)
    txt(bp.at(0), bp.at(1), bs.at(i), size: size, weight: "bold", fill: bcol(bs.at(i), isbad: m))
    // 相邻碱基之间的短横线（糖-磷酸骨架）
    if i < n - 1 {
      let d0 = T(lx + step * 0.30, y)
      let d1 = T(lx + step * 0.70, y)
      ln(d0, d1, stroke: st(bcol(ts.at(i)), 1.1pt))
      let e0 = T(lx + step * 0.30, y + dy)
      let e1 = T(lx + step * 0.70, y + dy)
      ln(e0, e1, stroke: st(bcol(bs.at(i), isbad: m), 1.1pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 总标题 ----------------
  txt(570, 28, [创造一个RNA世界：在潮汐池中复制RNA聚合物],
    size: 10.5pt, weight: "bold")

  // ================= A =================
  txt(44, 158, [A.], size: 11pt, weight: "bold", fill: bblue)
  txt(150, 124, [潮水退去，], size: 7pt, weight: "bold", style: "italic")
  txt(150, 144, [蒸发；], size: 7pt, weight: "bold", style: "italic")
  txt(180, 186, [浓度，], size: 7pt, weight: "bold", style: "italic")
  txt(180, 206, [烘焙热], size: 7pt, weight: "bold", style: "italic")
  arr((48, 165), (362, 165), col: ink, t: 3.4pt, scale: 0.55)
  // 碱基小簇 CUG / AUA
  txt(255, 82, [C   U   G], size: 7pt, weight: "bold")
  txt(253, 104, [A   U   A], size: 7pt, weight: "bold")
  // 从碱基簇弯向箭头的小引线
  curve(((275, 116), (275, 144), (305, 158), (340, 164)), stroke: st(ink, 1.5pt))
  txt(430, 80, [无机催化], size: 7pt, weight: "bold", style: "italic")
  txt(430, 102, [>无规聚合物，], size: 7pt, weight: "bold", style: "italic")
  txt(430, 124, [e.g.,], size: 7pt, weight: "bold", style: "italic")
  // 产物 1
  txt(466, 165, [G-U-A-C-C-A-G-C], size: 7.6pt, weight: "bold")
  // 箭头 2
  arr((545, 165), (840, 165), col: ink, t: 3.4pt, scale: 0.55)
  txt(640, 124, [潮汐回归，], size: 7pt, weight: "bold", style: "italic")
  txt(640, 196, [聚合物分散], size: 7pt, weight: "bold", style: "italic")
  // 产物 2
  txt(962, 165, [G-U-A-C-C-A-G-C], size: 7.6pt, weight: "bold")
  txt(962, 82, [关注此内容], size: 7pt, weight: "bold", style: "italic")
  txt(962, 104, [无规聚合物], size: 7pt, weight: "bold", style: "italic")

  // ================= B =================
  txt(52, 306, [B.], size: 11pt, weight: "bold", fill: bblue)
  txt(168, 268, [潮水退去；], size: 7pt, weight: "bold", style: "italic")
  txt(168, 288, [蒸发，], size: 7pt, weight: "bold", style: "italic")
  txt(168, 308, [浓度...], size: 7pt, weight: "bold", style: "italic")
  arr((230, 305), (430, 305), col: ink, t: 3.4pt, scale: 0.55)
  // 碱基小簇
  txt(300, 246, [C   U], size: 7pt, weight: "bold")
  txt(298, 266, [G   G   A], size: 7pt, weight: "bold")
  curve(((338, 274), (338, 294), (358, 302), (378, 304)), stroke: st(ink, 1.5pt))
  txt(560, 268, [形成], size: 7pt, weight: "bold", style: "italic")
  txt(560, 288, [不完美的H-], size: 7pt, weight: "bold", style: "italic")
  txt(560, 308, [键], size: 7pt, weight: "bold", style: "italic")
  // 右上两条错配双链
  ladder(650, 244, "G-U-A-C-C-A-G-C", "C-A-U-G-G-U-C-G", dy: 60, ang: 0deg, mis: ())
  ladder(820, 305, "G-U-A-C-C-A-G-C", "C-C-U-G-G-U-A-G", dy: 58, ang: 0deg, mis: (1, 6))

  // ================= C =================
  txt(52, 476, [C.], size: 11pt, weight: "bold", fill: bblue)
  txt(160, 430, [进一步], size: 7pt, weight: "bold", style: "italic")
  txt(160, 450, [浓度，], size: 7pt, weight: "bold", style: "italic")
  txt(160, 470, [烘焙热], size: 7pt, weight: "bold", style: "italic")
  arr((240, 462), (650, 462), col: ink, t: 3.4pt, scale: 0.55)
  txt(460, 420, [无机催化], size: 7pt, weight: "bold", style: "italic")
  txt(460, 440, [聚合], size: 7pt, weight: "bold", style: "italic")
  txt(460, 486, [‘互补’], size: 7pt, weight: "bold", style: "italic")
  txt(460, 508, [RNA链], size: 7pt, weight: "bold", style: "italic")
  // 三条互补/错配双链（左右两条倾斜）
  ladder(668, 500, "G-U-A-C-C-A-G-C", "C-A-U-G-G-U-C-G", dy: 52, ang: -25deg, mis: ())
  ladder(860, 466, "G-U-A-C-C-A-G-C", "C-C-U-G-G-U-A-G", dy: 52, ang: 0deg, mis: (1, 6))
  ladder(1015, 500, "G-U-A-C-C-A-G-C", "C-A-U-G-G-U-G-C", dy: 52, ang: -22deg, mis: (5,), step: 17.5)

  // ================= D =================
  txt(44, 590, [D.], size: 11pt, weight: "bold", fill: bblue)
  txt(520, 572, [潮汐周期使海洋充满相关RNA序列群体：],
    size: 8.8pt, weight: "bold", style: "italic")

  // 多条不同倾斜角/错配的双链（模拟群体多态性）
  ladder(150, 672, "G-U-A-C-C-A-G-C", "C-A-U-G-G-U-C-G", dy: 54, ang: 24deg, mis: (1,), step: 15.5, size: 6.2pt)
  ladder(340, 640, "G-U-A-C-C-A-G-C", "C-C-U-G-G-U-A-G", dy: 54, ang: 0deg, mis: (1, 5), step: 16, size: 6.2pt)
  ladder(520, 650, "G-U-A-C-C-A-G-C", "C-A-U-G-G-U-C-G", dy: 54, ang: -18deg, mis: (4,), step: 16, size: 6.2pt)
  ladder(690, 640, "G-U-A-C-C-A-G-C", "C-A-U-G-G-C-G-C", dy: 54, ang: 12deg, mis: (5,), step: 16, size: 6.2pt)
  ladder(850, 672, "G-U-A-C-C-A-G-C", "C-C-U-G-G-U-A-G", dy: 54, ang: -16deg, mis: (2, 6), step: 16, size: 6.2pt)
  ladder(985, 660, "G-U-A-C-C-A-G-C", "C-A-U-G-G-U-C-G", dy: 54, ang: 20deg, mis: (), step: 16, size: 6.2pt)

  // 游离碱基（按原图散落位置示意，避开双链区）
  let loose = ("U", "C", "A", "U", "C", "A", "G", "C", "U", "A", "G", "U",
               "A", "G", "C", "U", "A", "G", "U", "C", "A", "G", "U", "A",
               "C", "G", "U", "A", "G", "C", "A", "U", "G", "C", "A", "G")
  for i in range(loose.len()) {
    let x = 30 + rnd(i + 5) * 1075
    let y = 600 + rnd(i + 55) * 155
    // 让游离碱基主要落在各梯子之间/周围
    if calc.rem(i, 3) != 0 or y > 710 {
      txt(x, y, loose.at(i), size: 6.2pt, weight: "bold", fill: bcol(loose.at(i)))
    }
  }
})
