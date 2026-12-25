// =====================================================================
// 图 10.26 —— 微生物的胁迫应答（STRESS RESPONSES）总览：
// 中央深蓝块 + 四个浅蓝圆盘（一般胁迫、渗透胁迫、碲抗性、氧化胁迫），
// 左右两列为各物种中鉴定出的相关基因/蛋白（圆角白框，斜体为物种名）。
// 原图：fig_10.26.png（1248×825 px）
// 纯 CeTZ：圆盘/色块/圆角框为矢量图形，逐条重现基因与物种文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 825
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Helvetica", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let darkblue = rgb("#174992")
#let lblue = rgb("#92d5f0")
#let border = rgb("#1e4f8f")

// 圆角白框 + 多行文字（基因行常规、物种行斜体）
// rows: 数组，元素为 (文本, 是否斜体)
#let boxed(x1, y1, x2, y2, rows, size: 6.3pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: border, thickness: 1.3pt), radius: 9 * u)
  let cx = (x1 + x2) / 2
  let n = rows.len()
  let lh = 19
  let cy = (y1 + y2) / 2 - (n - 1) * lh / 2
  for i in range(n) {
    let (s, it) = rows.at(i)
    let st = if it { text(style: "italic", size: size)[#s] } else { text(style: "normal", size: size)[#s] }
    draw.content(P(cx, cy + i * lh), st, anchor: "center")
  }
}
// 圆（填充）
#let disc(cx, cy, r, fill: lblue) = draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: none)
// 深蓝矩形/圆角矩形
#let blob(x1, y1, x2, y2, r: 20) = draw.rect(P(x1, y1), P(x2, y2), fill: darkblue, stroke: none, radius: r * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 中央深蓝色主体与左右臂 =================
  // 竖长圆角块（x 460..775，y 88..710）
  blob(460, 88, 775, 710, r: 60)
  // 顶部宽帽（x 470..765）
  blob(470, 95, 765, 150, r: 25)
  // 左臂（伸向左侧，y 388..445）
  blob(62, 388, 480, 445, r: 20)
  // 右臂（伸向右侧，y 325..432）
  blob(760, 325, 1200, 432, r: 20)

  // ================= 四个浅蓝圆盘（覆盖在深蓝主体之上） =================
  disc(304, 200, 185)
  disc(920, 200, 185)
  disc(300, 590, 185)
  disc(865, 600, 180)

  // ================= 中央文字（白色粗体） =================
  T(628, 340, [应激], size: 17pt, fill: white, weight: "bold")
  T(628, 408, [反应], size: 17pt, fill: white, weight: "bold")

  // ================= 圆盘上的白色粗体标题 =================
  // 一般胁迫应答
  T(385, 150, [一般], size: 12.5pt, fill: white, weight: "bold")
  T(385, 196, [应激], size: 12.5pt, fill: white, weight: "bold")
  T(385, 242, [应答], size: 12.5pt, fill: white, weight: "bold")
  // 渗透胁迫应答
  T(855, 142, [渗透], size: 12.5pt, fill: white, weight: "bold")
  T(855, 190, [应激], size: 12.5pt, fill: white, weight: "bold")
  T(855, 238, [应答], size: 12.5pt, fill: white, weight: "bold")
  // 碲抗性
  T(410, 540, [碲], size: 12.5pt, fill: white, weight: "bold")
  T(410, 586, [抗性], size: 12.5pt, fill: white, weight: "bold")
  // 氧化胁迫应答
  T(858, 560, [氧化], size: 12.5pt, fill: white, weight: "bold")
  T(858, 606, [应激], size: 12.5pt, fill: white, weight: "bold")
  T(858, 652, [应答], size: 12.5pt, fill: white, weight: "bold")

  // ================= 左列圆角框（x 10..288） =================
  boxed(10, 10, 288, 58, (("DpsA, GrpE, UspA3", false), ("C. metallidurans", true)))
  boxed(10, 65, 288, 110, (("分子伴侣、蛋白酶", false), ("D. radiodurans", true)))
  boxed(10, 117, 288, 163, (("Clp ATPases, hrcA", false), ("B. subtilis", true)))
  boxed(10, 169, 288, 215, (("UspA", false), ("B. pumilus", true)))
  boxed(10, 221, 288, 290, (("RpoS 调节子：csiD, cstA, katE,", false), ("otsA, treA, CadA, CadB, Spy", false), ("E. coli", true)))
  boxed(10, 295, 288, 366, (("Ssa1, Ssa2, Hsp26, Ssc1,", false), ("Hsp60、泛素", false), ("S. cerevisiae", true)))
  boxed(10, 371, 288, 420, (("mutS, mutL, fur, hfq", false), ("R. rubrum", true)))
  boxed(10, 443, 288, 500, (("terB", false), ("R. rubrum", true)))
  boxed(10, 507, 288, 556, (("terC", false), ("R. rubrum", true)))
  boxed(10, 564, 288, 612, (("terD", false), ("R. rubrum", true)))
  boxed(10, 620, 288, 669, (("terZ", false), ("R. rubrum", true)))
  boxed(10, 677, 288, 726, (("Rru_A0892", false), ("R. rubrum", true)))
  boxed(10, 734, 288, 785, (("terB, terD", false), ("D. radiodurans", true)))

  // ================= 右列圆角框（x 943..1236） =================
  boxed(943, 43, 1236, 135, (("ompA, ompC, mscS2, ProX", false), ("钾外排、海藻糖", false), ("生物合成、Kdp K⁺ 摄取系统", false), ("R. rubrum", true)))
  boxed(943, 141, 1236, 195, (("osmY", false), ("S. typhimurium", true)))
  boxed(943, 201, 1236, 248, (("osmY", false), ("E. coli", true)))
  boxed(943, 255, 1236, 302, (("O-棕榈酰-L-肉碱氯化物", false), ("D. radiodurans", true)))
  boxed(943, 400, 1236, 436, (("AhpC1, TrxA", false), ("C. metallidurans", true)))
  boxed(943, 440, 1236, 484, (("SOD、过氧化物还原酶", false), ("S. cerevisiae", true)))
  boxed(943, 489, 1236, 557, (("铁氧还蛋白、细菌铁蛋白 bfr", false), ("Fe-S 与 dps 相关基因、sod", false), ("R. rubrum", true)))
  boxed(943, 562, 1236, 608, (("半胱氨酸脱硫、sufE/ynhA", false), ("E. coli", true)))
  boxed(943, 612, 1236, 658, (("PerR, mrgA, katA, hemAXCDBL", false), ("B. subtilis", true)))
  boxed(943, 663, 1236, 708, (("Tpx 硫醇过氧化物酶", false), ("S. typhimurium", true)))
  boxed(943, 714, 1236, 759, (("sodA, sodC, ytfE", false), ("B. pumilus", true)))
  boxed(943, 764, 1236, 810, (("过氧化物酶、过氧化氢酶", false), ("D. radiodurans", true)))
})
