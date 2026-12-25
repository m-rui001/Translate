// =====================================================================
// 图 20.17 —— 催化性 RNA（核酶）催化的脱水缩合反应（示意）
// 原图：figures/fig_20.17.jpeg（1228×996）
// 原图为幻灯片截图：顶部黑色标题条只露出下半截字形（“Dehydration synthesis…”），
// 下方为两个 tRNA 样的核酶（catalytic RNAs）夹持两个红色底物，经脱水缩合
// 生成肽键 -C(=O)-NH- 并释放 H2O。
// 说明：核酶/底物为矢量结构示意，文字与化学基团逐一保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1228
#let H = 996
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.61pt, lang: "zh", region: "cn")

#let redf = rgb("#f01818")
#let lineg = rgb("#555555")

// 绘制一个 tRNA 样三叶草轮廓（局部坐标以 (0,0) 为茎部中心，向下为大环）
#let trna(cx, cy, s: 1.0, rot: 0deg) = {
  let a = rot
  let ca = calc.cos(a); let sa = calc.sin(a)
  let T(x, y) = {
    let dx = x * s
    let dy = y * s
    (cx + dx * ca - dy * sa, cy + dx * sa + dy * ca)
  }
  let segL(a0, b0, a1, b1, w: 2pt) = {
    let p0 = T(a0, b0); let p1 = T(a1, b1)
    ln(p0, p1, stroke: st(lineg, w))
  }
  let circL(x, y, r) = {
    let p = T(x, y)
    circle(p.at(0), p.at(1), r * s, fill: white, stroke: st(lineg, 2pt))
  }
  // 主干双线（接受臂）与分支臂
  segL(-6, -92, -6, 34)
  segL(6, -92, 6, 34)
  segL(-6, 16, -105, 16)
  segL(6, 16, 105, 16)
  // 顶部小环与侧枝
  segL(-6, -62, -42, -62); segL(-42, -62, -42, -78)
  segL(6, -48, 42, -48); segL(42, -48, 42, -64)
  segL(-58, 16, -58, -6)
  // 三个白底圆（大环、左环、右环）与中央小圆
  circL(0, 122, 70)      // 底部大环
  circL(-124, -6, 38)    // 左环
  circL(124, -6, 38)     // 右环
  circL(-56, -78, 11)    // 顶左小环
  circL(56, -64, 11)     // 顶右小环
  circL(0, 16, 24)       // 中央交汇小环
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 顶部被截断的标题（黑色横条 + 露出的字形下半部） ----------------
  // 先画黑色大字（位于白底上），再用黑色横条遮住上半部分
  txt(450, 138, [氨基酸的脱水合成？], size: 8.73pt, weight: "bold")
  txt(1105, 138, [起点], size: 8.73pt, weight: "bold")
  rect(0, 0, 1228, 136, fill: rgb("#0a0a0a"), stroke: none)

  // ---------------- 上方：两个核酶夹持底物 ----------------
  trna(300, 380, s: 0.80, rot: 0deg)
  trna(420, 345, s: 0.98, rot: 0deg)

  // 两个红色底物（位于复合物下方，被核酶部分遮挡）
  poly(((380, 595), (380, 515), (420, 490), (458, 505), (458, 605), (372, 605)),
    close: true, fill: redf, stroke: st(rgb("#8a0000"), 1.2pt))
  poly(((495, 605), (495, 515), (538, 515), (590, 552), (630, 568), (630, 615), (495, 615)),
    close: true, fill: redf, stroke: st(rgb("#8a0000"), 1.2pt))
  // 重新覆盖核酶的大环到红块之上（原图中核酶轮廓在底物前方）
  trna(300, 380, s: 0.80, rot: 0deg)
  trna(420, 345, s: 0.98, rot: 0deg)

  // ---------------- 反应箭头与“脱水缩合” ----------------
  // 粗黑曲线从复合物右侧出发，分叉：一支到 H2O，一支向下到产物
  curve(((660, 330), (740, 345), (810, 405), (835, 490)), stroke: st(ink, 4pt))
  // 指向 H2O 的分支
  curve(((830, 460), (865, 446), (920, 446), (975, 446)), stroke: st(ink, 4pt))
  // 向下的长箭头
  curve(((835, 490), (838, 535), (848, 565), (856, 598)), stroke: st(ink, 4pt))
  arr((854, 584), (860, 612), col: ink, t: 4pt, scale: 0.6)
  // 脱水缩合文字
  txt(705, 500, [脱水], size: 8.73pt, weight: "bold")
  txt(705, 536, [合成], size: 8.73pt, weight: "bold")
  // H2O
  txt(1014, 446, [H], size: 8.73pt, weight: "bold")
  txt(1036, 458, [2], size: 5.61pt, weight: "bold")
  txt(1056, 446, [O], size: 8.73pt, weight: "bold")

  // ---------------- 下方：两个游离催化性 RNA ----------------
  trna(270, 760, s: 0.78, rot: 0deg)
  trna(560, 760, s: 0.78, rot: 0deg)
  txt(420, 965, [催化RNA], size: 8.73pt, weight: "bold")

  // ---------------- 右侧：产物（肽键）与 H2O ----------------
  // 左侧红色块（右侧凹弧）
  poly(((790, 720), (790, 630), (830, 612), (850, 632), (840, 660), (850, 695),
        (870, 720), (870, 748), (790, 748)),
    close: true, fill: redf, stroke: st(rgb("#8a0000"), 1.2pt))
  // 右侧红色块（左侧凹弧）
  poly(((1000, 668), (1090, 688), (1130, 748), (910, 748), (910, 720), (960, 702),
        (985, 668)),
    close: true, fill: redf, stroke: st(rgb("#8a0000"), 1.2pt))
  // 肽键标注：左 "-C-"、双键 O、右侧 "-N-"、下方 H
  txt(888, 678, [–C–], size: 8.73pt, weight: "bold")
  txt(932, 636, [O], size: 8.73pt, weight: "bold")
  // 双键（O=C）
  ln((918, 648), (918, 666), stroke: st(ink, 2pt))
  ln((926, 648), (926, 666), stroke: st(ink, 2pt))
  ln((892, 678), (912, 678), stroke: st(ink, 2pt))
  txt(960, 678, [–N–], size: 8.73pt, weight: "bold")
  ln((958, 692), (958, 710), stroke: st(ink, 2pt))
  txt(958, 728, [H], size: 8.73pt, weight: "bold")
})
