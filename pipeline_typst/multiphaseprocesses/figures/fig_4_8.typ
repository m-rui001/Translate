// =====================================================================
// 图 4.8 —— 树枝状钯催化肉桂基乙酸酯的胺化反应（typed-smiles 重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_8.png（959×122 px）
//
// 内容：
//   * 左侧反应物：反式肉桂基乙酸酯（苯环 + CH=CH-CH2-OAc）与二正丁基胺；
//   * 中间反应箭头：dendr.-[Pd] / DMF/heptane / 75 °C；
//   * 右侧产物：N,N-二丁基肉桂胺（苯环 + CH=CH-CH2-N(nBu)2）及 4 次循环收率；
//   * 坐标沿用原图像素（左上原点，y 向下），P(x,y) 换算为 cm。
//
// 有机骨架用 typed-smiles 由 SMILES 生成：
//   * 反式肉桂基乙酸酯：CC(=O)OC/C=C/c1ccccc1（E-双键），
//     abbreviate: ("OAc",) 让末端乙酰氧基显示为 OAc；
//   * 产物 N,N-二丁基肉桂胺：{N(nBu)_2}C/C=C/c1ccccc1（反向书写以便排版），
//     末端氮原子用自定义标签 N(nBu)₂ 表示（与原文缩写一致）。
// 二正丁基胺在原文中以分子式 N(nBu)₂H 文字给出，故保留 CeTZ 文本。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：959 px → 15 cm
#let u = 15 / 959
#set page(width: 15cm, height: 122 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1A1A1A")
#let chem-stroke = stroke(paint: c-ink, thickness: 1pt)
#let bold-stroke = stroke(paint: c-ink, thickness: 1.2pt)

// 线段
#let seg(a, b, st: chem-stroke) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st)

// 化学式文字
#let chem-text(x, y, body, size: 10.5pt, anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: c-ink, body), anchor: anchor)
}

// typed-smiles 分子：`s` 为键长（cm），同时作为 CeTZ 缩放因子
#let mol(smiles, x, y, s, font-size: 9pt, rotation: 0deg, mirror: none, abbreviate: none) = {
  draw.group({
    draw.translate(P(x, y))
    draw.scale(s)
    if mirror == none and abbreviate == none {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation)
    } else if abbreviate == none {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation, mirror: mirror)
    } else if mirror == none {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation, abbreviate: abbreviate)
    } else {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation, mirror: mirror, abbreviate: abbreviate)
    }
  })
}

#place(top + left, context canvas({
  // 白色底板：固定画布边界为原图全幅 959×122
  draw.rect(P(0, 0), P(959, 122), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 一、左侧反应物：trans-cinnamyl acetate
  //     SMILES: CC(=O)OC/C=C/c1ccccc1（E-肉桂基乙酸酯）
  //     abbreviate ("OAc",) → 末端乙酰氧基显示为 OAc
  // -------------------------------------------------------------------
  mol("CC(=O)OC/C=C/c1ccccc1", 96, 46, 0.42, font-size: 9pt, mirror: "horizontal", abbreviate: ("OAc",))
  chem-text(116, 97, [#emph[trans-cinnamyl acetate]], size: 10pt)

  // 加号
  chem-text(228, 60, [+], size: 12pt)

  // 二正丁基胺：N(nBu)2H（原文以缩写分子式给出）
  chem-text(320, 60, [N(#emph[n]Bu)#sub[2]H], size: 10.5pt)
  chem-text(319, 97, [#emph[di-n-butylamine]], size: 10pt)

  // -------------------------------------------------------------------
  // 二、反应箭头与条件
  // -------------------------------------------------------------------
  {
    let y = 52
    seg((412, y), (557, y))
    // 开口箭头
    seg((569, y), (557, y - 7))
    seg((569, y), (557, y + 7))
  }
  chem-text(469, 33, [dendr.-[Pd]], size: 9.5pt)
  chem-text(472, 74, [DMF/heptane], size: 9.5pt)
  chem-text(472, 103, [75°C], size: 9.5pt)

  // -------------------------------------------------------------------
  // 三、右侧产物：N,N-dibutylcinnamylamine
  //     SMILES: {N(nBu)_2}C/C=C/c1ccccc1（E-肉桂基 + N(nBu)₂ 标签）
  // -------------------------------------------------------------------
  mol("{N(nBu)_2}C/C=C/c1ccccc1", 632, 48, 0.42, font-size: 9pt, mirror: "horizontal")

  // 四次循环的收率文字
  let runs = (
    [1st run: Y = 66%],
    [2nd run: Y = 99%],
    [3rd run: Y = 99%],
    [4th run: Y = 99%],
  )
  for (i, line) in runs.enumerate() {
    chem-text(868, 30 + i * 23.2, line, size: 9pt)
  }
}))
