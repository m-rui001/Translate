// =====================================================================
// 图 7.1 —— 哈希树/电路（叶子 a..g 经带标签哈希 H(·,·) 汇聚到根 r）
// 原图：figures/fig7.1.png（1456×836）
// 红色框标出电路输出 r 及其依赖的哈希单元。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1456
#let H = 836
#let k = kit(W, H, wcm: 14.5)
#let (P, rect, arr, txt) = (k.P, k.rect, k.arr, k.txt)

#set page(width: 14.5cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

#let redc = rgb("#e60000")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = st(ink, 0.9pt)

  // 盒子集合：(x0,y0,x1,y1, 第一行, 第二行, 是否红框)
  let boxes = (
    // 根与第 2 层
    (705, 85, 845, 165, [$r =$], [$H(k_1,k_2)$], true),
    (350, 275, 495, 355, [$k_1 =$], [$H(h_1,h_2)$], true),
    (1095, 270, 1240, 350, [$k_2 =$], [$H(h_3,h_4)$], true),
    // 第 3 层
    (150, 458, 295, 538, [$h_1 =$], [$H(m_1,m_2)$], false),
    (500, 458, 645, 538, [$h_2 =$], [$H(m_3,m_4)$], false),
    (895, 460, 1035, 540, [$h_3 =$], [$H(m_5,m_6)$], true),
    (1260, 460, 1400, 540, [$h_4 =$], [$H(m_7,m_8)$], true),
    // 第 4 层
    (70, 620, 165, 685, [$m_1 =$], [$H(a,c)$], false),
    (250, 620, 350, 685, [$m_2 =$], [$H(o,m)$], false),
    (435, 620, 530, 685, [$m_3 =$], [$H(m,i)$], false),
    (620, 620, 715, 685, [$m_4 =$], [$H(t,t)$], false),
    (845, 620, 940, 685, [$m_5 =$], [$H(e,d)$], true),
    (1015, 620, 1110, 685, [$m_6 =$], [$H(s,t)$], true),
    (1210, 620, 1315, 685, [$m_7 =$], [$H(r,i)$], false),
    (1360, 620, 1455, 685, [$m_8 =$], [$H(n,g)$], false),
  )
  for (x0, y0, x1, y1, l1, l2, isred) in boxes {
    rect(x0, y0, x1, y1, fill: white, stroke: if isred { st(redc, 3.2pt) } else { lw })
    let cx = (x0 + x1) / 2
    let ym = (y0 + y1) / 2
    txt(cx, ym - 16, l1, size: 10.5pt)
    txt(cx, ym + 16, l2, size: 10.5pt)
  }

  // 底部 16 个字符单元
  let letters = ("a", "c", "o", "m", "m", "i", "t", "t", "e", "d", "s", "t", "r", "i", "n", "g")
  for i in range(16) {
    let x0 = 5 + i * 90
    let isred = i == 10 or i == 11
    rect(x0, 705, x0 + 90, 790, fill: white, stroke: if isred { st(redc, 3.2pt) } else { lw })
    txt(x0 + 45, 748, letters.at(i), size: 12pt)
  }

  // 树边（粗黑箭头）
  let bots = (
    (117, 620, 185, 538), (300, 620, 205, 538), (482, 620, 550, 538), (667, 620, 585, 538),
    (892, 620, 935, 540), (1062, 620, 990, 540), (1262, 620, 1300, 540), (1407, 620, 1350, 540),
  )
  for (cx, cy, px, py) in bots { arr((cx, cy), (px, py), t: 2.2pt, scale: 0.55) }
  let mid = ((222, 458, 390, 355), (572, 458, 445, 355), (965, 460, 1150, 350), (1330, 460, 1185, 350))
  for (cx, cy, px, py) in mid { arr((cx, cy), (px, py), t: 2.2pt, scale: 0.55) }
  arr((405, 275), (740, 165), t: 2.2pt, scale: 0.55)
  arr((1160, 270), (805, 165), t: 2.2pt, scale: 0.55)
  // 字符 → 哈希节点
  let pairs = ((0, 1, 117), (2, 3, 300), (4, 5, 482), (6, 7, 667), (8, 9, 892), (10, 11, 1062), (12, 13, 1262), (14, 15, 1407))
  for (i, j, tx) in pairs {
    arr((5 + i * 90 + 45, 705), (tx, 685), t: 2.2pt, scale: 0.5)
    arr((5 + j * 90 + 45, 705), (tx, 685), t: 2.2pt, scale: 0.5)
  }
})
