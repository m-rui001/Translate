// 图 8.18 PE 组梁锈胀裂缝沿梁长分布示意（PE5、PE6、PE7；表 8.8 已在正文排印）
#set page(width: 15.0cm, height: 7.0cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 7.0)
  // ---------- 三条梁段：锈胀裂缝位置刻度示意 ----------
  let strip(y, tag, nCracks) = {
    let X = 2.3
    let W = 10.6
    let H = 0.85
    rect((X, y), (X + W, y + H), fill: luma(238), stroke: 0.5pt + ink)
    // 混凝土纹理
    for i in range(55) {
      dot(X + 0.15 + calc.rem(i, 28) * 0.37, y + 0.15 + calc.floor(i / 28) * 0.45 + 0.05 * calc.sin(i), r: 0.02, fill: luma(170))
    }
    // 钢绞线与波纹管
    line((X - 0.4, y + H * 0.48), (X + W + 0.4, y + H * 0.48), stroke: 1.2pt + luma(120))
    // 锈胀裂缝（红色竖线，位置与刻度对应）
    let pos = (25, 55, 85, 115, 145, 175)
    for k in range(calc.min(nCracks, 6)) {
      let xx = X + pos.at(k) / 180 * W * 0.92 + 0.1
      line((xx, y + H - 0.08), (xx, y + 0.08), stroke: 0.6pt + red)
    }
    // 顶部刻度尺：0,30,60,90,120,150,180
    for (k, lab) in ((0, "0"), (30, "30"), (60, "60"), (90, "90"), (120, "120"), (150, "150"), (180, "180")) {
      let xx = X + k / 180 * W * 0.92 + 0.1
      line((xx, y + H + 0.05), (xx, y + H + 0.2), stroke: 0.4pt + ink)
      content((xx, y + H + 0.3), anchor: "south", text(size: 5.2pt, lab))
    }
    lbl(X - 0.6, y + H / 2, tag, size: 6.6pt)
    // 左/右侧标记
    lbl(X + 0.6, y - 0.18, [B], size: 5.4pt, fill: red)
    lbl(X + W - 0.6, y - 0.18, [A], size: 5.4pt, fill: red)
  }
  strip(5.25, [PE5], 5)
  strip(3.20, [PE6], 6)
  strip(1.15, [PE7], 6)
  lbl(7.5, 4.72, [沿梁长锈胀裂缝位置（刻度 0~180）], size: 6.2pt)
})
