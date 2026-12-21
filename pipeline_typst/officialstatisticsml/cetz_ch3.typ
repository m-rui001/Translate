// ============================================================
//  第 3 章 CeTZ 重绘：五折交叉验证示意图（图 3.1）、层次分类类别树（图 3.4）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let _ink = luma(20)
#let _st = (paint: _ink, thickness: 0.7pt)
#let _font = ("Noto Sans SC", "Microsoft YaHei")

// ---------- 图 3.1 五折交叉验证 ----------
// 顶部为完整数据 D；下面五行分别表示第 i 折：白色块为该折测试数据，灰色块为训练数据。
#let fig_3_1() = canvas({
  import draw: *
  let grey = luma(215)
  let W = 14.0
  let H = 0.78
  // 顶部完整数据
  draw.rect((0, 6.95), (W, 7.75), fill: white, stroke: _st, radius: 0.06)
  draw.content((W/2, 7.35), $ "数据 " cal(D) $, anchor: "center")
  // 五行折划分
  let gap = 0.08
  let cell = (W - gap * 4) / 5
  for i in range(5) {
    let y0 = 5.95 - i * 1.08
    let y1 = y0 + H
    for j in range(5) {
      let x0 = j * (cell + gap)
      let x1 = x0 + cell
      let is_test = (i == j)
      draw.rect((x0, y0), (x1, y1), fill: if is_test { white } else { grey }, stroke: _st, radius: 0.06)
      if is_test {
        draw.content(((x0 + x1) / 2, (y0 + y1) / 2), text(size: 7.6pt, $ "测试数据 " cal(D)_"test"^((#(i + 1))) $), anchor: "center")
      }
    }
  }
}, padding: 0.1)

// ---------- 图 3.4 层次分类中的类别树示例 ----------
// 根节点为灰色；上层节点代表更一般的类别，下层逐步细分。
#let fig_3_4() = canvas({
  import draw: *
  let r = 0.30
  let node(x, y, label, root: false) = {
    draw.circle((x, y), radius: r, fill: if root { luma(210) } else { white }, stroke: _st)
    if label != none {
      draw.content((x, y), text(font: ("Times New Roman", "Noto Serif SC"), style: "italic", size: 8.6pt, label), anchor: "center")
    }
  }
  let edge(x1, y1, x2, y2) = {
    // 从父节点边缘到子节点边缘
    let dx = x2 - x1; let dy = y2 - y1
    let d = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / d; let uy = dy / d
    draw.line((x1 + ux * r, y1 + uy * r), (x2 - ux * r, y2 - uy * r), stroke: _st)
  }
  let root = (3.1, 4.15)
  node(root.at(0), root.at(1), none, root: true)
  let A = (2.15, 3.15); let B = (4.05, 3.15)
  let Aa = (1.2, 2.1); let Ab = (2.95, 2.1)
  let Bc = (4.25, 2.1); let Bd = (5.0, 2.1); let Be = (5.75, 2.1)
  let Ab1 = (2.35, 1.05); let Ab2 = (3.05, 1.05); let Ab3 = (3.75, 1.05)
  edge(root.at(0), root.at(1), A.at(0), A.at(1))
  edge(root.at(0), root.at(1), B.at(0), B.at(1))
  edge(A.at(0), A.at(1), Aa.at(0), Aa.at(1))
  edge(A.at(0), A.at(1), Ab.at(0), Ab.at(1))
  edge(B.at(0), B.at(1), Bc.at(0), Bc.at(1))
  edge(B.at(0), B.at(1), Bd.at(0), Bd.at(1))
  edge(B.at(0), B.at(1), Be.at(0), Be.at(1))
  edge(Ab.at(0), Ab.at(1), Ab1.at(0), Ab1.at(1))
  edge(Ab.at(0), Ab.at(1), Ab2.at(0), Ab2.at(1))
  edge(Ab.at(0), Ab.at(1), Ab3.at(0), Ab3.at(1))
  node(A.at(0), A.at(1), [A])
  node(B.at(0), B.at(1), [B])
  node(Aa.at(0), Aa.at(1), [A.a])
  node(Ab.at(0), Ab.at(1), [A.b])
  node(Bc.at(0), Bc.at(1), [B.c], )
  node(Bd.at(0), Bd.at(1), [B.d])
  node(Be.at(0), Be.at(1), [B.e])
  node(Ab1.at(0), Ab1.at(1), [A.b.1])
  node(Ab2.at(0), Ab2.at(1), [A.b.2])
  node(Ab3.at(0), Ab3.at(1), [A.b.3])
}, padding: 0.1)
