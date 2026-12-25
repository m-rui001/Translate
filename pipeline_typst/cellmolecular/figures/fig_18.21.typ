// 图 18.21 肌球蛋白单体或 S1 片段“装饰”肌动蛋白
#import "_kit.typ": *

#fig(1325, 1011, (u, P) => {
  let fs(n) = fpt(n, u) * 0.7291
  let blue = rgb(70, 130, 200)
  let dblue = rgb(30, 70, 130)
  txt(P(662, 50), "肌球蛋白单体或 S1 片段“装饰”肌动蛋白", size: fs(48), weight: "bold")
  // 左上：肌动蛋白 Z 线
  let wavy(y, x0, x1) = {
    let q = ()
    for k in range(9) {
      let t = k / 8
      q.push(P(x0 + (x1 - x0) * t, y + 6 * calc.sin(t * 3.5 * 3.1416)))
    }
    draw.line(..q, stroke: (paint: black, thickness: 2pt))
  }
  wavy(165, 110, 315)
  wavy(210, 105, 320)
  wavy(255, 110, 315)
  wavy(300, 105, 320)
  wavy(345, 115, 320)
  seg(P(285, 145), P(285, 380), lw: 6pt, color: black)
  // 上方中间：myosin monomers（蓝色小球+杆）
  let mon(x, y, ang) = {
    let a = ang * 1deg
    let rp(px, py) = {
      let dx = px - x; let dy = py - y
      (x + dx * calc.cos(a) - dy * calc.sin(a), y + dx * calc.sin(a) + dy * calc.cos(a))
    }
    let p0 = rp(x, y); let p1 = rp(x + 40, y)
    seg(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)), lw: 3pt, color: blue)
    let h1 = rp(x - 12, y - 10); let h2 = rp(x - 12, y + 10)
    oval(P(h1.at(0), h1.at(1)), 14, 10, fill: blue, color: dblue, lw: 1pt)
    oval(P(h2.at(0), h2.at(1)), 14, 10, fill: blue, color: dblue, lw: 1pt)
  }
  mon(470, 180, 25)
  mon(540, 160, 15)
  mon(600, 185, 20)
  mon(660, 155, 8)
  mon(520, 215, 18)
  mon(620, 225, 25)
  txtl(P(510, 290), ("肌球蛋白", "单体"), size: fs(40), lh: 1.05, weight: "bold", fill: rgb(20, 90, 160))
  // 汇合曲线向下箭头
  bez((P(415, 230), P(470, 250), P(500, 300), P(500, 380)), lw: 4pt, color: black)
  bez((P(545, 255), P(520, 280), P(500, 320), P(500, 380)), lw: 4pt, color: black)
  seg(P(500, 380), P(500, 430), lw: 4pt, color: black)
  poly((P(500, 450), P(488, 424), P(512, 424)), close: true, fill: black, color: black, lw: 0.5pt)
  // 右上：myosin polymer（粗丝）
  let poly_myo(x0, y0, x1, y1) = {
    seg(P(x0, y0), P(x1, y1), lw: 6pt, color: blue)
    for k in range(6) {
      let t = 0.1 + k * 0.16
      let x = x0 + (x1 - x0) * t
      let y = y0 + (y1 - y0) * t
      // 两侧小头
      oval(P(x - 10, y - 14), 10, 7, fill: blue, color: dblue, lw: 1pt)
      oval(P(x + 10, y + 14), 10, 7, fill: blue, color: dblue, lw: 1pt)
    }
  }
  poly_myo(1035, 190, 1235, 350)
  txtl(P(960, 195), ("肌球蛋白聚合物", "（粗丝）"), size: fs(38), lh: 1.08, weight: "bold", fill: rgb(20, 90, 160), anchor: "left")
  // 解离箭头
  arrow(P(915, 200), P(760, 235), lw: 4pt, color: black, head: 14)
  txt(P(860, 265), "解离", size: fs(38), weight: "bold", style: "italic", rot: 12deg)
  // 下方：被装饰的肌动蛋白（Z 线 + 两侧细丝 + 蓝色 S1 箭头）
  seg(P(470, 500), P(470, 790), lw: 6pt, color: black)
  // 细丝波浪线（左五条、右五条）
  wavy(510, 200, 470)
  wavy(570, 195, 470)
  wavy(640, 195, 470)
  wavy(710, 200, 470)
  wavy(780, 195, 470)
  wavy(510, 470, 755)
  wavy(575, 470, 760)
  wavy(640, 470, 755)
  wavy(710, 470, 760)
  wavy(780, 470, 755)
  // S1 装饰（蓝色小箭头，方向在两侧相反）
  let s1(x, y, dir) = {
    seg(P(x, y), P(x + dir * 28, y - 4), lw: 3pt, color: blue)
    poly((P(x + dir * 28, y - 4), P(x + dir * 36, y + 6), P(x + dir * 22, y + 4)), close: true, fill: blue, color: blue, lw: 0.5pt)
  }
  for y in (505, 568, 638, 708, 778) {
    for x in (230, 290, 350, 410) {
      s1(x, y, -1)
    }
    for x in (495, 555, 615, 675, 725) {
      s1(x, y, 1)
    }
  }
  txt(P(870, 700), "……电镜下！", size: fs(44), weight: "bold", fill: blue)
  // 结论文字
  txt(P(65, 830), "结论：", size: fs(48), weight: "bold", anchor: "left")
  txt(P(55, 885), "•", size: fs(40), weight: "bold", anchor: "left")
  txt(P(95, 885), "肌球蛋白单体或 S1（", size: fs(40), weight: "bold", anchor: "left")
  // 小 S1 图标
  oval(P(650, 885), 16, 12, fill: blue, color: dblue, lw: 1pt)
  seg(P(660, 882), P(690, 878), lw: 3pt, color: blue)
  txt(P(700, 885), "）片段）绑定到（即", size: fs(40), weight: "bold", anchor: "left")
  txt(P(135, 935), "‘装饰’)Z线上的肌动蛋白。", size: fs(40), weight: "bold", anchor: "left")
  txt(P(55, 985), "•", size: fs(40), weight: "bold", anchor: "left")
  txt(P(95, 985), "肌动蛋白丝在 Z 线的两侧“背对”；", size: fs(40), weight: "bold", anchor: "left")
  txt(P(135, 1030), "微丝显示出方向性（", size: fs(40), weight: "bold", anchor: "left")
  txt(P(915, 1030), "极性", size: fs(40), weight: "bold", style: "italic", anchor: "left")
  txt(P(1050, 1030), ")...", size: fs(40), weight: "bold", anchor: "left")
})
