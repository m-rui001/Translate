// =====================================================================
// 图 8.5 —— PCDD、PCDF 和 PCB 的化学结构和命名规则
// 原图：figures/fig8.5.jpg（1007×391 px，书内中文版）
// 上排：二苯并对二恶英、二苯并呋喃、联苯类母体骨架与位次编号；
// 下排：2,3,7,8-TCDD 与 PCB118（PBC118）示例结构。
// 有机骨架一律用 typed-smiles（SMILES → 骨架式）绘制；位次编号借助
// typed-smiles 的 atom-annotations 自动贴附到对应原子上。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 15
#let px-w = 1007
#let px-h = 391
#let u = W / px-w

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let B = 34                          // 画布单位对应的原图像素数（使渲染键长≈45 px）
#let L = B * u                       // 画布单位长度（cm）
#let P(x, y) = (x / B, -y / B)       // 原图像素 → 画布单位（键长单位）
#let Q = P

#let c-ink = rgb("#1b1b1b")

// 位次编号标签（黑色加粗，由 typed-smiles 自动贴到原子外侧）
#let num(s) = text(size: 8.6pt, weight: "bold", fill: c-ink, s)

// 文字标注
#let lab(x, y, body, sz: 10pt) = draw.content(P(x, y), anchor: "center", text(size: sz, fill: c-ink, body))

#context canvas(length: L * 1cm, {
  // 白色满幅底板
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ==================== 上排左：二苯并对二恶英 ====================
  // SMILES 原子索引：0–5 左苯环，6 下 O，7–12 右苯环，13 上 O
  // 位次：右环 1–4，左环 6–9（O 为 5、10，原图未标）
  smiles-cetz(
    "c1ccc2c(c1)Oc1ccccc1O2",
    origin: Q(135, 66), color: false, font-size: 13pt, bond-stroke: 1.35pt,
    aromatic: "circle", rotation: 90deg, mirror: "vertical",
    atom-annotations: (
      (11, num("1")), (10, num("2")), (9, num("3")), (8, num("4")),
      (5, num("6")), (0, num("7")), (1, num("8")), (2, num("9")),
    ),
  )
  lab(135, 172, [多氯化物])
  lab(135, 202, [二苯并对二恶英])

  // ==================== 上排中：二苯并呋喃 ====================
  // SMILES 原子索引：0–5 左苯环，6–11 右苯环，12 为 O
  smiles-cetz(
    "c1ccc2c(c1)c1ccccc1o2",
    origin: Q(452, 68), color: false, font-size: 13pt, bond-stroke: 1.35pt,
    aromatic: "circle", rotation: 90deg, mirror: "vertical",
    atom-annotations: (
      (10, num("1")), (9, num("2")), (8, num("3")), (7, num("4")),
      (5, num("6")), (0, num("7")), (1, num("8")), (2, num("9")),
    ),
  )
  lab(452, 172, [多氯化物])
  lab(452, 202, [二苯并呋喃])

  // ==================== 上排右：联苯类 ====================
  // SMILES 原子索引：左环 0–5（3 为连接位），右环 6–11（6 为连接位）
  // 位次：左环 1–6（1 在连接位），右环 1'–6'；另标 o / m / p
  smiles-cetz(
    "c1ccc(-c2ccccc2)cc1",
    origin: Q(783, 70), color: false, font-size: 13pt, bond-stroke: 1.35pt,
    aromatic: "circle", rotation: 90deg,
    atom-annotations: (
      (3, num("1")), (2, num("2")), (1, num("3")), (0, num("4")), (5, num("5")), (4, num("6")),
      (6, num("1'")), (7, num("2'")), (8, num("3'")), (9, num("4'")), (10, num("5'")), (11, num("6'")),
    ),
  )
  // 邻/间/对位字母标记（原图位置：两环外侧上方与左右两侧）
  let op(dx, dy, s) = draw.content(P(783 + dx, 70 + dy), anchor: "center",
    text(size: 10pt, fill: c-ink, s))
  op(-40, -62, [o])
  op(-95, -62, [m])
  op(-128, 0, [p])
  op(40, -62, [o])
  op(95, -62, [m])
  op(128, 0, [p])
  lab(768, 172, [多氯化物])
  lab(768, 202, [联苯类])

  // ==================== 下排左：2,3,7,8-TCDD ====================
  // 二苯并对二恶英骨架，7,8,2,3（外侧四个位）被氯取代
  smiles-cetz(
    "c1cc2c(cc1Cl)Oc1cc(Cl)c(Cl)cc1O2",
    origin: Q(179, 276), color: false, font-size: 13pt, bond-stroke: 1.35pt,
    rotation: 90deg, mirror: "vertical",
  )
  lab(220, 372, [2,3,7,8-四氯二苯并-对-二恶英(TCDD)], sz: 7.4pt)

  // ==================== 下排右：PCB118（PBC118） ====================
  // 左环 3',4',5' 三氯，右环 2,4 二氯（2,3',4,4,5-五氯联苯）
  smiles-cetz(
    "c1(-c2c(Cl)cc(Cl)cc2)cc(Cl)c(Cl)c(Cl)c1",
    origin: Q(742, 275), color: false, font-size: 13pt, bond-stroke: 1.35pt,
    rotation: 90deg,
  )
  lab(745, 372, [2,3',4,4,5-五氯联苯(PBC118)], sz: 7.4pt)
})
