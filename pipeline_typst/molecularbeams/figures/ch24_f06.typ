// 图 24.6：用于分子束研究的分子库（(a)–(f) 六类结构及其几何/偶极矩/质谱特征）
// 原图 1352×2215 px；有机结构由 typed-smiles 从 SMILES 生成（键长由 canvas length 控制），
// 叶绿素/卟啉的金属中心与 R 取代基用文字/多边形补充标注（近似）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1352
#let H = 2215
#let w-cm = 14
#let u = w-cm / W
#let unit = 28                // 一个键长对应的像素
#let L = unit * u
#let P(x, y) = (x / unit, -y / unit)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

// 各结构的 SMILES
#let smi_azo = "{C_7F_15}OC(=O)c1ccc(N=Nc2ccc(C(=O)O{C_7F_15})cc2)cc1"
#let smi_pd = "[Pd](Cl)(Cl)(P(c1ccc(CC{C_8F_17})cc1)(c1ccc(CC{C_8F_17})cc1)c1ccc(CC{C_8F_17})cc1)(P(c1ccc(CC{C_8F_17})cc1)(c1ccc(CC{C_8F_17})cc1)c1ccc(CC{C_8F_17})cc1)"
#let smi_isomer1 = "{C_6F_13}c1cc({C_6F_13})cc(C#Cc2cc(C)cc(CC)c2C#Cc2cc({C_6F_13})cc({C_6F_13})c2)c1"
#let smi_isomer2 = "{C_6F_13}c1ccc(C({C_6F_13})(c2ccc({C_6F_13})cc2)c2ccc({C_6F_13})cc2)cc1"
#let smi_porph = "c1cc2cc3ccc(cc4ccc(cc5ccc(cc1[nH]2)[nH]5)c4)[n]3"
#let smi_pep1 = "{C_5F_11}CCC(=O)N[C@@H](C)C(=O)N[C@@H](Cc1c[nH]c2ccccc12)C(=O)N[C@@H](C)C(=O)NCC{C_8F_17}"
#let smi_pep2 = "{C_8F_17}CCC(=O)N[C@@H](C)C(=O)N[C@@H](C)C(=O)N[C@@H](Cc1c[nH]c2ccccc12)C(=O)NCC{C_8F_17}"

// 画一个“苯环 + R”简图（用于 (f) 中卟啉的 meso 取代基）
#let rring(cx, cy, r: 34) = {
  let pts = ()
  for k in range(6) {
    let a = 60deg * k + 30deg
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, close: true, stroke: 1.3pt + black, fill: white)
  // 内圈（芳香性）
  draw.circle(P(cx, cy), radius: r * 0.62 * u, stroke: 0.8pt + black, fill: none)
  draw.content(P(cx, cy), text(size: 7pt)[R])
}

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板标题 =================
  draw.content(P(26, 24), text(size: 8pt, weight: "bold")[(a) 柔性偶氮苯的时间演化])
  draw.content(P(760, 24), text(size: 8pt, weight: "bold")[(b) Pd 催化剂前驱体的热碎裂])
  draw.content(P(26, 520), text(size: 8pt, weight: "bold")[(c) 结构异构体：组成相同、几何不同])
  draw.content(P(26, 1010), text(size: 8pt, weight: "bold")[(d) 具与不具电偶极矩的卟啉衍生物])
  draw.content(P(26, 1470), text(size: 8pt, weight: "bold")[(e) 官能化三肽])
  draw.content(P(26, 1850), text(size: 8pt, weight: "bold")[(f) 基于不同取代基数卟啉衍生物的分子库])

  // ================= (a) 偶氮苯两种构象 =================
  smiles-cetz(smi_azo, origin: P(370, 165), color: false, font-size: 6.5pt, bond-stroke: 1.0pt)
  smiles-cetz(smi_azo, origin: P(370, 360), color: false, font-size: 6.5pt, bond-stroke: 1.0pt, rotation: 200deg)
  draw.content(P(20, 150), text(size: 6.5pt)[t = 10 ns])
  draw.content(P(20, 180), text(size: 6.5pt)[d = 3.57 D])
  draw.content(P(20, 345), text(size: 6.5pt)[t = 35 ns])
  draw.content(P(20, 375), text(size: 6.5pt)[d = 0.85 D])

  // ================= (b) Pd 催化剂前体 =================
  smiles-cetz(smi_pd, origin: P(1000, 300), color: false, font-size: 6.2pt, bond-stroke: 0.8pt)

  // ================= (c) 两种同分异构体 =================
  smiles-cetz(smi_isomer1, origin: P(320, 740), color: false, font-size: 6.5pt, bond-stroke: 0.9pt)
  smiles-cetz(smi_isomer2, origin: P(980, 720), color: false, font-size: 6.5pt, bond-stroke: 0.9pt)
  draw.content(P(8, 868), text(size: 6.5pt, style: "italic")[χ = 127 × 4π#sub[ε0] Å#super[3]])
  draw.content(P(486, 822), text(size: 6.5pt, style: "italic")[χ = 102 × 4π#sub[ε0] Å#super[3]])

  // ================= (d) 卟啉衍生物（带/不带偶极矩） =================
  // 左侧：氯铁卟啉（FeIII–Cl 中心）
  smiles-cetz(smi_porph, origin: P(300, 1250), color: false, font-size: 6.5pt, bond-stroke: 0.9pt)
  draw.content(P(292, 1236), text(size: 6.5pt)[Fe#super[III]])
  draw.content(P(322, 1200), text(size: 6.5pt)[Cl])
  // 四个 meso 位 C6H5 标注
  for (lab, xx, yy) in (("C₆H₅", 150, 1130), ("C₆H₅", 350, 1112),
                        ("C₆H₅", 150, 1362), ("C₆H₅", 350, 1388)) {
    draw.content(P(xx, yy), text(size: 6.5pt)[#lab])
  }
  // 右侧：无偶极矩的 FeII 卟啉
  smiles-cetz(smi_porph, origin: P(880, 1250), color: false, font-size: 6.5pt, bond-stroke: 0.9pt)
  draw.content(P(870, 1236), text(size: 6.5pt)[Fe#super[II]])
  for (lab, xx, yy) in (("C₆H₅", 730, 1130), ("C₆H₅", 930, 1112),
                        ("C₆H₅", 730, 1362), ("C₆H₅", 930, 1388)) {
    draw.content(P(xx, yy), text(size: 6.5pt)[#lab])
  }
  draw.content(P(34, 1378), text(size: 6.5pt)[d = 2.7 D])
  draw.content(P(604, 1386), text(size: 6.5pt)[d = 0 D])

  // ================= (e) 功能化三肽 =================
  smiles-cetz(smi_pep1, origin: P(340, 1660), color: false, font-size: 6.2pt, bond-stroke: 0.85pt)
  smiles-cetz(smi_pep2, origin: P(990, 1660), color: false, font-size: 6.2pt, bond-stroke: 0.85pt)

  // ================= (f) 卟啉分子库 + 质谱 =================
  // 卟啉核心
  smiles-cetz(smi_porph, origin: P(250, 2070), color: false, font-size: 6.5pt, bond-stroke: 0.9pt)
  // 四个 meso 苯环（每个环带 2–3 个 R）
  for (cx, cy) in ((250, 1938), (250, 2202), (118, 2005), (382, 2135)) {
    rring(cx, cy)
  }
  // 反应式文字与箭头
  draw.content(P(560, 1990), text(size: 7pt)[R = F])
  draw.line(P(640, 1998), P(780, 1998), stroke: 1.2pt + black)
  draw.line(P(768, 1992), P(780, 1998), stroke: 1.2pt + black)
  draw.line(P(768, 2004), P(780, 1998), stroke: 1.2pt + black)
  draw.content(P(800, 1988), text(size: 6.5pt)[R = n × SC#sub[20]H#sub[15]F#sub[26] 与 (20−n) × F])
  // 硫醇试剂
  draw.content(P(600, 2046), text(size: 6.5pt)[HS])
  draw.line(P(640, 2060), P(680, 2052), stroke: 1.2pt + black)
  draw.line(P(680, 2052), P(706, 2024), stroke: 1.2pt + black)
  draw.line(P(706, 2024), P(760, 2020), stroke: 1.2pt + black)
  draw.content(P(770, 2018), text(size: 6.5pt)[C#sub[6]F#sub[13]])
  draw.line(P(706, 2024), P(754, 2054), stroke: 1.2pt + black)
  draw.content(P(766, 2052), text(size: 6.5pt)[C#sub[6]F#sub[13]])
  // 反应条件
  draw.content(P(660, 2100), text(size: 6.5pt)[NaH])
  draw.content(P(656, 2120), text(size: 6.5pt)[二甘醇二甲醚])
  draw.content(P(660, 2140), text(size: 6.5pt)[微波])
  draw.content(P(664, 2160), text(size: 6.5pt)[220°C])
  // 质谱：m/z 轴与峰
  let mx0 = 866
  let mx1 = 1330
  let my0 = 2020
  let my1 = 2180
  draw.line(P(mx0, my1), P(mx1, my1), stroke: 1.2pt + black)
  draw.content(P(876, 2192), text(size: 6.5pt, style: "italic")[m/z])
  draw.line(P(906, 2190), P(936, 2190), stroke: 1.0pt + black)
  draw.line(P(930, 2186), P(936, 2190), stroke: 1.0pt + black)
  draw.line(P(930, 2194), P(936, 2190), stroke: 1.0pt + black)
  for (lab, xx) in (("6000", 920), ("8000", 1000), ("10000", 1080), ("12000", 1160), ("14000", 1240)) {
    draw.line(P(xx, my1), P(xx, my1 + 8), stroke: 0.9pt + black)
    draw.content(P(xx, my1 + 20), text(size: 6.5pt)[#lab])
  }
  // 质谱峰群（尖峰 + 噪声基线）
  let mzc = 1120
  let spec = ()
  for k in range(0, 200) {
    let t = k / 199
    let xx = mx0 + 20 + t * (mx1 - mx0 - 24)
    let amp = 0.0
    // n=11…15 的峰
    for (off, hgt) in ((0, 0.20), (40, 0.58), (78, 0.86), (118, 0.72), (156, 0.34)) {
      amp = calc.max(amp, hgt * calc.exp(-calc.pow((xx - (1040 + off)) / 7, 2)))
    }
    amp += 0.12 * calc.exp(-calc.pow((xx - 1100) / 42, 2)) * (0.6 + 0.4 * calc.sin(k * 1.7))
    spec.push(P(xx, my1 - 6 - amp * 130))
  }
  draw.line(..spec, stroke: 1.0pt + black)
  // 峰标注
  draw.content(P(980, 2024), text(size: 6.2pt)[n = 11])
  draw.content(P(982, 2044), text(size: 6.2pt)[9360 Da])
  draw.content(P(1024, 1972), text(size: 6.2pt)[n = 12])
  draw.content(P(1018, 1992), text(size: 6.2pt)[10123 Da])
  draw.content(P(1070, 1924), text(size: 6.2pt)[n = 13])
  draw.content(P(1066, 1944), text(size: 6.2pt)[10885 Da])
  draw.content(P(1142, 1968), text(size: 6.2pt)[n = 14])
  draw.content(P(1142, 1988), text(size: 6.2pt)[10648 Da])
  draw.content(P(1218, 2052), text(size: 6.2pt)[n = 15])
  draw.content(P(1210, 2072), text(size: 6.2pt)[12410 Da])
})
