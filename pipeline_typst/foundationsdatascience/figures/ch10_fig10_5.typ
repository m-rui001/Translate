// 图 10.5：矩阵与向量相乘的算式（含 1/3 系数与 z^k 项）
#set page(width: 17cm, height: 5.43cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1765.0
#let PH = 564.0
#let u = 17cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 矩阵等式
  draw.content(P(882, 282), anchor: "center", text(size: 12pt)[$
    frac(1, 3)
    mat(
      1, 1, 1, 1, 1, 1, 1, 1, 1;
      1, z, z^2, z^3, z^4, z^5, z^6, z^7, z^8;
      1, z^2, z^4, z^6, z^8, z, z^3, z^5, z^7;
      1, z^3, z^6, 1, z^3, z^6, 1, z^3, z^6;
      1, z^4, z^8, z^3, z^7, z^2, z^6, z, z^5;
      1, z^5, z, z^6, z^2, z^7, z^3, z^8, z^4;
      1, z^6, z^3, 1, z^6, z^3, 1, z^6, z^3;
      1, z^7, z^5, z^3, z, z^8, z^6, z^4, z^2;
      1, z^8, z^7, z^6, z^5, z^4, z^3, z^2, z;
    )
    mat(1; 0; 0; 1; 0; 0; 1; 0; 0)
    = frac(1, 3)
    mat(
      3;
      1 + z^3 + z^6;
      1 + z^6 + z^3;
      3;
      1 + z^3 + z^6;
      1 + z^6 + z^3;
      3;
      1 + z^3 + z^6;
      1 + z^6 + z^3;
    )
    = mat(1; 0; 0; 1; 0; 0; 1; 0; 0)
  $])
})
