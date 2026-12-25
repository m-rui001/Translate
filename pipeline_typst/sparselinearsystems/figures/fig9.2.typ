// 图 9.2 LDL^T 分解与重排后的因子（Typst 数学公式重绘）
// 上排：A、L、D；下排：重排后的 L~、D~。
#set page(width: 18cm, height: 4.8cm, margin: 4pt, fill: white)
#set text(font: ("Times New Roman",), size: 9.5pt, lang: "en")

$ A = mat(
  3, -2, , ;
  -2, 3, -2, ;
  , -2, 3, -2;
  2, , -2, 8
), quad L = mat(
  1, , , ;
  -2/3, 1, , ;
  , -6/5, 1, ;
  2/3, 4/5, -2/3, 1
), quad D = mat(
  3, , , ;
  , 5/3, , ;
  , , 3/5, ;
  , , , 16/3
). $

#v(6pt)

$ tilde(L) = mat(
  1, , , ;
  -2/3, 1, , ;
  , -6/5, 1, ;
  2/3, , -10/3, 1
), quad tilde(D) = mat(
  3, , , ;
  , 5/3, , ;
  , , 3/5, ;
  , , , 0
). $
