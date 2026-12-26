// =====================================================================
// 图 8.19 —— 大肠杆菌接合（F 质粒的单链转移）
// 原图：figures/fig_8.19.png（1160×491）
// 三阶段示意（从左到右）：
//   1) F⁺ 供体与 F⁻ 受体相遇，性菌毛把两细胞连接；
//   2) 接合管（交配桥）形成；
//   3) F 质粒一条链线性化，经接合管转移到 F⁻ 受体；
//      另一条链留在 F⁺ 细胞中作为复制模板（红色示正在转移/复制的链）。
// =====================================================================
#import "_kit.typ": *

#let W = 1160
#let H = 491
#let yellow = rgb("#f7e94a")
#let redc = rgb("#d92626")

#fig(W, H, (u, P) => {
  let pix(pts) = pts.map(p => P(p.at(0), p.at(1)))

  // ---------------- 小图形助手 ----------------
  // 黄色菌体：外膜虚线 + 内膜实线 + 黄色胞质
  let cell(x0, y0, x1, y1) = {
    rect(P(x0, y0), P(x1, y1), fill: yellow, color: yellow, lw: 0.1pt, r: 32)
    rect(P(x0, y0), P(x1, y1), fill: none, color: black, lw: 1.9pt,
      dash: (1.2pt, 1.7pt), r: 32)
    rect(P(x0 + 7, y0 + 7), P(x1 - 7, y1 - 7), fill: none, color: black, lw: 1.4pt, r: 26)
  }

  // 染色体（双圈）
  let chromosome(cx, cy) = {
    oval(P(cx, cy), 56, 48, fill: none, color: black, lw: 2.0pt)
    oval(P(cx, cy), 48, 40, fill: none, color: black, lw: 1.6pt)
  }

  // F 质粒（双圈，外黑内黑）
  let plasmid(cx, cy) = {
    oval(P(cx, cy), 19, 19, fill: none, color: black, lw: 1.8pt)
    oval(P(cx, cy), 12.5, 12.5, fill: none, color: black, lw: 1.4pt)
  }

  // 接合管（交配桥）：黄色通道 + 上下两条边线；覆盖两细胞相对侧的膜线
  let bridge(x1, x2) = {
    rect(P(x1 - 8, 248), P(x2 + 8, 278), fill: yellow, color: yellow, lw: 0.1pt)
    seg(P(x1 - 8, 248), P(x2 + 8, 248), lw: 1.4pt)
    seg(P(x1 - 8, 278), P(x2 + 8, 278), lw: 1.4pt)
  }

  // 阶段之间的粗黑箭头
  let stage_arrow(x0, x1, cy) = {
    poly(pix(((x0, cy - 10), (x0 + 34, cy - 10), (x0 + 34, cy - 22), (x1, cy),
      (x0 + 34, cy + 22), (x0 + 34, cy + 10), (x0, cy + 10))),
      close: true, fill: black, color: black, lw: 0.2pt)
  }

  // ---------------- 标题 ----------------
  txt(P(W / 2, 32), [大肠杆菌接合], size: 13pt, weight: "bold")

  // ================= 阶段 1：F⁺ 与 F⁻ 相遇 =================
  cell(13, 113, 157, 398)
  cell(167, 113, 311, 398)
  chromosome(85, 190)
  chromosome(239, 190)
  plasmid(85, 270)
  // 菌体内标注
  txt(P(85, 190), [#box(fill: white, inset: (x: 2pt, y: 1pt))[染色体]],
    size: 7.0pt, weight: "bold")
  txt(P(85, 305), [F 质粒], size: 7.2pt, weight: "bold", fill: redc)
  txt(P(85, 333), [F⁺ 供体], size: 7.1pt, weight: "bold")
  txt(P(85, 358), [细胞], size: 7.1pt, weight: "bold")
  txt(P(239, 333), [F⁻ 受体], size: 7.1pt, weight: "bold")
  txt(P(239, 358), [细胞], size: 7.1pt, weight: "bold")

  // 顶部说明
  txt(P(162, 86), [F⁺ 与 F⁻ 交配株相遇], size: 7.4pt, weight: "bold")
  // 底部说明：性菌毛把两细胞连接（4 条短线指向细胞接触处）
  for l in (((132, 427), (152, 402)), ((158, 427), (162, 402)),
    ((184, 427), (174, 402)), ((208, 427), (188, 402))) {
    seg(P(l.at(0).at(0), l.at(0).at(1)), P(l.at(1).at(0), l.at(1).at(1)), lw: 1.2pt)
  }
  txt(P(160, 446), [性菌毛连接 F⁺ 与 F⁻ 细胞], size: 6.7pt, weight: "bold")

  // 阶段箭头 1
  stage_arrow(330, 398, 256)

  // ================= 阶段 2：接合管形成 =================
  cell(405, 112, 548, 399)
  cell(585, 112, 728, 399)
  chromosome(476, 190)
  chromosome(656, 190)
  plasmid(476, 270)
  bridge(548, 585)

  // 顶部说明 + 指向接合管的箭头
  txt(P(568, 78), [接合管（交配桥）形成], size: 7.0pt, weight: "bold")
  arrow(P(568, 98), P(568, 238), lw: 2.2pt, head: 16)
  // 底部大字
  txt(P(568, 446), [接合], size: 13pt, weight: "bold")

  // 阶段箭头 2
  stage_arrow(744, 812, 256)

  // ================= 阶段 3：单链转移 =================
  cell(814, 111, 960, 397)
  cell(978, 111, 1137, 397)
  chromosome(887, 190)
  chromosome(1057, 190)
  bridge(960, 978)

  // 供体细胞中的 F 质粒：红色弧表示被切开并开始转移的链
  plasmid(887, 270)
  arc(P(887, 270), 21, 21, 95, 300, lw: 2.8pt, color: redc)
  // 转移中的单链：从质粒下方绕过，穿过接合管进入受体细胞
  // 注：CeTZ 的 draw.bezier 参数顺序为 (起点, 终点, 控制点1, 控制点2)
  bez((P(886, 290), P(1014, 271), P(890, 314), P(958, 263)), lw: 2.2pt, color: black)
  txt(P(914, 247), [5′], size: 7.2pt, weight: "bold", anchor: "left")
  txt(P(1024, 262), [3′], size: 7.2pt, weight: "bold", anchor: "left")

  // 顶部说明：单链线性化并开始转移
  txt(P(975, 64), [F 质粒的一条链线性化，], size: 6.9pt, weight: "bold")
  txt(P(975, 88), [开始经接合管转移……], size: 6.9pt, weight: "bold")
  // 底部说明：另一条链留在供体中作复制模板
  txt(P(975, 426), [……另一条链留在], size: 6.8pt, weight: "bold")
  txt(P(975, 450), [F⁺ 细胞中，作为], size: 6.8pt, weight: "bold")
  txt(P(975, 474), [复制的模板], size: 6.8pt, weight: "bold")
})
