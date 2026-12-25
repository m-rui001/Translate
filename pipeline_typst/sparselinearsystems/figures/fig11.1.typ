// 图 11.1 循环约简两步的矩阵与向量（Typst 数学公式重绘）
// 上排：5 阶三对角 A 约简为 3 阶 A^、k^_1、r_1；
// 下排：进一步约简的 4x3 模式矩阵及新的 k^_1、r_1、k_1。
#set page(width: 18cm, height: 6.2cm, margin: 4pt, fill: white)
#set text(font: ("Times New Roman",), size: 9pt, lang: "en")

$ A = mat(
  10, -2, , , ;
  -1, 10, -2, , ;
  , -1, 10, -2, ;
  , , -1, 10, -2;
  , , , -1, 10
), quad hat(A) = mat(
  10, -2, ;
  -1, 10, ;
  , -1, 10
), quad hat(k)_1 = vec(0.1020, 0.0101), quad r_1 = vec(
  1.00 times 10^(-4),
  1.00 times 10^(-3),
  1.01 times 10^(-2),
  0,
  0
). $

#v(8pt)

$ hat(A) = mat(
  10, -2, ;
  -1, 10, -2;
  , -1, 10;
  , , -1
), quad hat(k)_1 = vec(0.1021, 0.0104, 0.0010), quad r_1 = vec(
  1.0 times 10^(-5),
  1.1 times 10^(-4),
  1.1 times 10^(-3),
  1.0 times 10^(-2),
  0
), quad k_1 = vec(0.1021, 0.0104, 0.0010, 0, 0). $
