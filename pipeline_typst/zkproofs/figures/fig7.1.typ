// =====================================================================
// 图 7.1 —— 哈希树／默克尔树：字符串 acom mittedstring 的承诺
// 红色框标出揭示第十二项 t 的认证路径及其兄弟节点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14.5cm, height: 7.4cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman", "Noto Sans SC"), size: 8.2pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let redc = rgb("#e60000")

#context canvas({
  draw.rect((0, 0), (14.5, 7.4), fill: white, stroke: none)

  // 画一个两行文字的节点框；y 为框底边，x 为框中心
  let node(x, y, w, h, l1, l2, red: false) = {
    draw.rect(
      (x - w / 2, y), (x + w / 2, y + h),
      fill: white,
      stroke: if red { 2.4pt + redc } else { 0.8pt + ink },
      radius: 0.03,
    )
    draw.content((x, y + h * 0.69), text(size: 8.4pt, fill: ink, l1), anchor: "center")
    draw.content((x, y + h * 0.30), text(size: 8.4pt, fill: ink, l2), anchor: "center")
  }

  let arrow(a, b) = draw.line(
    a, b,
    stroke: 1.6pt + ink,
    mark: (end: (symbol: ">", fill: ink, scale: 0.55)),
  )

  // 各层节点中心
  let mcx = (1.11, 2.79, 4.47, 6.15, 7.83, 9.51, 11.19, 12.87)
  let hcx = (1.95, 5.31, 8.67, 12.03)
  let kcx = (3.63, 10.35)
  let rcx = 6.99

  // 根与第 2 层
  node(rcx, 6.25, 2.25, 0.90, [$r =$], [$H(k_1, k_2)$], red: true)
  node(kcx.at(0), 4.75, 2.20, 0.90, [$k_1 =$], [$H(h_1, h_2)$], red: true)
  node(kcx.at(1), 4.75, 2.20, 0.90, [$k_2 =$], [$H(h_3, h_4)$], red: true)

  // 第 3 层
  node(hcx.at(0), 3.25, 2.05, 0.90, [$h_1 =$], [$H(m_1, m_2)$])
  node(hcx.at(1), 3.25, 2.05, 0.90, [$h_2 =$], [$H(m_3, m_4)$])
  node(hcx.at(2), 3.25, 2.05, 0.90, [$h_3 =$], [$H(m_5, m_6)$], red: true)
  node(hcx.at(3), 3.25, 2.05, 0.90, [$h_4 =$], [$H(m_7, m_8)$], red: true)

  // 第 4 层（每对字符的哈希）
  let mlabels = (
    ([$m_1 =$], [$H(a, c)$]),
    ([$m_2 =$], [$H(o, m)$]),
    ([$m_3 =$], [$H(m, i)$]),
    ([$m_4 =$], [$H(t, t)$]),
    ([$m_5 =$], [$H(e, d)$]),
    ([$m_6 =$], [$H(s, t)$]),
    ([$m_7 =$], [$H(r, i)$]),
    ([$m_8 =$], [$H(n, g)$]),
  )
  for j in range(8) {
    let isred = j == 4 or j == 5
    node(mcx.at(j), 1.75, 1.55, 0.90, mlabels.at(j).at(0), mlabels.at(j).at(1), red: isred)
  }

  // 底部 16 个字符单元
  let letters = ("a", "c", "o", "m", "m", "i", "t", "t", "e", "d", "s", "t", "r", "i", "n", "g")
  let leafcx = ()
  for i in range(16) {
    let x0 = 0.30 + i * 0.84
    let cx = x0 + 0.39
    leafcx.push(cx)
    let isred = i == 10 or i == 11
    draw.rect(
      (x0, 0.10), (x0 + 0.78, 0.85),
      fill: white,
      stroke: if isred { 2.4pt + redc } else { 0.8pt + ink },
    )
    draw.content((cx, 0.475), text(size: 10pt, fill: ink, letters.at(i)), anchor: "center")
  }

  // 连边：字符 → m 层
  for j in range(8) {
    arrow((leafcx.at(2 * j), 0.85), (mcx.at(j), 1.75))
    arrow((leafcx.at(2 * j + 1), 0.85), (mcx.at(j), 1.75))
  }
  // m → h 层
  for j in range(4) {
    arrow((mcx.at(2 * j), 2.65), (hcx.at(j), 3.25))
    arrow((mcx.at(2 * j + 1), 2.65), (hcx.at(j), 3.25))
  }
  // h → k 层
  for j in range(2) {
    arrow((hcx.at(2 * j), 4.15), (kcx.at(j), 4.75))
    arrow((hcx.at(2 * j + 1), 4.15), (kcx.at(j), 4.75))
  }
  // k → 根
  arrow((kcx.at(0), 5.65), (rcx, 6.25))
  arrow((kcx.at(1), 5.65), (rcx, 6.25))
})
