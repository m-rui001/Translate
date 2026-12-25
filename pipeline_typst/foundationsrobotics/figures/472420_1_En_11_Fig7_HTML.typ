// 图 11.7  局部通信/感知范围示意（左）与控制器的时间步结构（右）
// 原图 1360×635
#import "_kit.typ": *
#fig(1360, 635, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr, arc) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr, h.arc)
  let blk = rgb("#111111")
  let blue = rgb("#3f5fd0")
  let gray = rgb("#c9c9c9")
  let dashb = (dash: "dashed",)
  let blue-d = st(blue, 2.4pt, dash: "dashed")
  // 大虚线圆（感知/通信范围）
  let C = (352, 300)
  let R = 296
  let n = 72
  for i in range(0, n) {
    if calc.rem(i, 2) == 0 {
      let a0 = i * 360 / n
      let a1 = (i + 1) * 360 / n
      let p0 = (C.at(0) + R * calc.cos(a0 * 1deg), C.at(1) + R * calc.sin(a0 * 1deg))
      let p1 = (C.at(0) + R * calc.cos(a1 * 1deg), C.at(1) + R * calc.sin(a1 * 1deg))
      ln(p0, p1, stroke: st(blk, 3.2pt))
    }
  }
  // 三个灰色圆形机器人
  let A = (352, 300)
  let B = (432, 104)
  let D = (128, 366)
  for (p, r) in ((A, 48), (B, 44), (D, 44)) {
    circle(p.at(0), p.at(1), r, fill: gray, stroke: st(blk, 1.8pt))
  }
  // A 的朝向
  arr(A, (A.at(0) + 62, A.at(1) - 48), col: rgb("#e02020"), t: 2.4pt, scale: 0.55)
  // B 的朝向（红色小箭头，斜向左上）
  arr((B.at(0) - 12, B.at(1) - 10), (B.at(0) - 42, B.at(1) - 40), col: rgb("#e02020"), t: 2.4pt, scale: 0.5)
  // D 的朝向（向下）
  arr(D, (D.at(0) + 4, D.at(1) + 44), col: rgb("#e02020"), t: 2.4pt, scale: 0.5)
  // 蓝色虚线：A 到 B、A 到 D、A 到边界（半径 R）
  ln(A, B, stroke: blue-d)
  ln(A, D, stroke: blue-d)
  // 半径 R：从中心向左上方到边界
  let Re = (C.at(0) + R * calc.cos(-147deg), C.at(1) + R * calc.sin(-147deg))
  ln(A, Re, stroke: blue-d)
  txt(232, 186, [$R$], size: 10pt, style: "italic")
  // 距离标签 d
  txt(352, 196, [$d$], size: 10pt, style: "italic")
  txt(222, 308, [$d$], size: 10pt, style: "italic")
  // 局部角度 theta（B 处蓝色虚线弧 + 标记）
  arc(B.at(0), B.at(1), 104, 100, 148, stroke: blue-d)
  txt(318, 92, [$theta$], size: 10pt, style: "italic")
  // D 处角度弧
  arc(D.at(0), D.at(1), 86, 4, 118, stroke: blue-d)
  txt(190, 420, [$theta$], size: 10pt, style: "italic")
  // "你好！" 语音气泡（粉色）
  pl(((320, 350), (350, 384), (390, 384), (390, 384)), stroke: none)
  rect(352, 396, 496, 446, fill: rgb("#f8dfe3"), stroke: none)
  pl(((344, 348), (384, 396), (364, 396)), fill: rgb("#f8dfe3"), stroke: none, close: true)
  txt(424, 422, "你好！", size: 10pt)
  // ============ 右：时间线与控制步 ============
  // 上时间轴
  ln((898, 198), (1322, 198), stroke: st(blk, 3.6pt))
  arr((1300, 198), (1338, 198), col: blk, t: 3.6pt, scale: 0.8)
  txt(1330, 232, "时间", size: 7pt, anchor: "east")
  // 上轴刻度与 step 标注
  let xs_up = (952, 1055, 1165, 1270)
  for x in xs_up {
    ln((x, 188), (x, 210), stroke: st(blk, 3.6pt))
    txt(x, 152, "步", size: 10pt, style: "italic")
  }
  // 下时间轴
  ln((850, 478), (1270, 478), stroke: st(blk, 3.6pt))
  let xs_dn = (850, 952, 1060, 1165, 1270)
  for x in xs_dn {
    ln((x, 466), (x, 492), stroke: st(blk, 3.6pt))
  }
  // 斜向虚线：step 边界到下方作业边界
  let dash-line(a, b) = {
    // 手工短划线
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let k = int(len / 22)
    for i in range(0, k) {
      if calc.rem(i, 3) == 0 {
        let t0 = i / k
        let t1 = (i + 0.6) / k
        ln((a.at(0) + dx * t0, a.at(1) + dy * t0), (a.at(0) + dx * t1, a.at(1) + dy * t1), stroke: st(blk, 1.6pt))
      }
    }
  }
  dash-line((952, 208), (850, 476))
  dash-line((1055, 208), (1270, 476))
  // 下方阶段文字
  let stage(x, rows) = {
    for (i, r) in rows.enumerate() {
      txt(x, 560 + i * 38, r, size: 10pt, style: "italic")
    }
  }
  stage(888, ("读取", "传感", "器"))
  stage(1006, ("处理", "消息"))
  stage(1112, ("执行", "脚本"))
  stage(1216, ("发送", "消息"))
  stage(1318, ("行动",))
})
