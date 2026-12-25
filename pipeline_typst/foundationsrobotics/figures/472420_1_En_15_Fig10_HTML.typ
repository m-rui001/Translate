// 图 15.10  卷积的 stride、padding、dilation 与 kernel size 参数
// 原图 591×482
#import "_kit.typ": *
#fig(591, 482, wcm: 11, h => {
  let (P, rect, txt, ln, pl, arr) = (h.P, h.rect, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let red = rgb("#c02020")
  let gray = rgb("#8a8a8a")
  // 黑色填充外框
  rect(18, 74, 400, 456, fill: rgb("#1d1d1d"), stroke: none, radius: 12pt)
  // 8×8 白色网格
  let gx = 56
  let gy = 112
  let cs = 38
  rect(gx, gy, gx + 8 * cs, gy + 8 * cs, fill: white, stroke: st(blk, 2pt))
  for i in range(1, 8) {
    ln((gx + i * cs, gy), (gx + i * cs, gy + 8 * cs), stroke: st(blk, 2pt))
    ln((gx, gy + i * cs), (gx + 8 * cs, gy + i * cs), stroke: st(blk, 2pt))
  }
  // 顶部填充行 0..7 与左右/底部 0
  let zeros(band) = {
    for i in range(0, 8) {
      if band == "top" { txt(gx + i * cs + cs / 2, 93, "0", size: 19pt, fill: white) }
      if band == "bottom" { txt(gx + i * cs + cs / 2, 436, "0", size: 19pt, fill: white) }
      if band == "left" { txt(37, gy + i * cs + cs / 2, "0", size: 19pt, fill: white) }
      if band == "right" { txt(382, gy + i * cs + cs / 2, "0", size: 19pt, fill: white) }
    }
  }
  zeros("top")
  zeros("bottom")
  zeros("left")
  zeros("right")
  // 顶部带高亮（灰底 + 红框）与黑色格
  for c in (0, 2, 4, 6) {
    rect(gx + c * cs, 76, gx + (c + 1) * cs, 108, fill: gray, stroke: none)
  }
  for c in (1, 3, 5) {
    rect(gx + c * cs, 76, gx + (c + 1) * cs, 108, fill: rgb("#111111"), stroke: none)
    txt(gx + c * cs + cs / 2, 93, "0", size: 19pt, fill: white)
  }
  // 左侧高亮行（第 2、5 行）
  rect(20, gy + 2 * cs, 52, gy + 3 * cs, fill: gray, stroke: none)
  rect(20, gy + 5 * cs, 52, gy + 6 * cs, fill: gray, stroke: none)
  // 红色卷积核窗口（3×3，按 dilation=3 间隔采样）
  let rbox(c, r) = {
    rect(gx + c * cs + 2, gy + r * cs + 2, gx + (c + 1) * cs - 2, gy + (r + 1) * cs - 2,
      fill: none, stroke: st(red, 6pt))
  }
  // 顶部行滑窗（3 个位置）
  for c in (0, 2, 4) {
    rbox(c, 0)
    // 窗口内填充色
    rect(gx + c * cs + 6, 80, gx + (c + 1) * cs - 6, 104, fill: none, stroke: none)
  }
  // 中部/下部行滑窗
  for (r, cset) in ((2, (0, 2, 4)), (5, (0, 2, 4))) {
    for c in cset {
      rbox(c, r)
      if c == 0 {
        rect(gx + 6, gy + r * cs + 6, gx + cs - 6, gy + (r + 1) * cs - 6, fill: gray, stroke: none)
        rect(gx + c * cs + 2, gy + r * cs + 2, gx + (c + 1) * cs - 2, gy + (r + 1) * cs - 2, fill: none, stroke: st(red, 6pt))
      }
    }
    // 中间空档浅粉色表示 dilation
    rect(gx + 3 * cs + 4, gy + r * cs + 4, gx + 4 * cs - 4, gy + (r + 1) * cs - 4, fill: rgb("#f4c8c8"), stroke: none)
    rect(gx + 5 * cs + 4, gy + r * cs + 4, gx + 6 * cs - 4, gy + (r + 1) * cs - 4, fill: rgb("#f4c8c8"), stroke: none)
  }
  // 红色标签与标注
  txt(68, 24, "步幅：1", size: 24pt, fill: red)
  txt(438, 24, "填充：1", size: 24pt, fill: red)
  // stride 箭头
  arr((18, 46), (88, 46), col: red, t: 3pt, scale: 0.55)
  // padding 标注线
  ln((360, 46), (400, 46), stroke: st(red, 3pt))
  ln((360, 38), (360, 54), stroke: st(red, 3pt))
  ln((400, 38), (400, 54), stroke: st(red, 3pt))
  // dilation 标注（右侧）
  ln((416, 112), (416, 220), stroke: st(red, 3pt))
  ln((406, 112), (426, 112), stroke: st(red, 3pt))
  ln((406, 220), (426, 220), stroke: st(red, 3pt))
  txt(437, 166, "空洞率：3", size: 24pt, fill: red, anchor: "west")
  // kernel size 标注（底部）
  txt(168, 470, "卷积核大小：3", size: 24pt, fill: red)
  ln((168, 432), (110, 398), stroke: st(red, 2.4pt, dash: "dashed"))
  ln((206, 432), (206, 398), stroke: st(red, 2.4pt, dash: "dashed"))
  ln((244, 432), (300, 398), stroke: st(red, 2.4pt, dash: "dashed"))
})
