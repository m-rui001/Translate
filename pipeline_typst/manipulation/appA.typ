#import "template.typ": *

= 附录 A 空间代数

在本书中，我们介绍了空间代数的基本规则。我发现我经常回头查阅它们！为了方便参考，我在这里再次汇编它们。它们大量使用了我们的#link("pick.html#mongram")[单字记号]。

Drake
文档也有一份非常好的#link("https://drake.mit.edu/doxygen_cxx/group__multibody__quantities.html")[多体量]总结，以及它们如何映射到单字记号。

== A.1 位置、旋转与位姿

正如我们在#link("pick.html#spatial_algebra")[这里]介绍的，我们用
$zws^B p_C^A$ 表示点或坐标系 $A$ 相对于点或坐标系 $B$、表达在坐标系 $C$
中的位置。我们用 $zws^B R^A$ 表示坐标系 $A$ 相对于坐标系 $B$
的朝向；与向量不同，纯旋转没有额外的“表达坐标系”。类似地，我们用
$zws^B X^A$ 表示坐标系 $A$ 相对于坐标系 $B$
的位姿/变换。对位姿不使用“表达坐标系”下标；我们总是希望位姿表达在参考坐标系中。

空间代数的基本规则如下：

- 当参考符号与目标符号匹配时，表达在同一坐标系中的位置可以相加：$ zws^A p_F^B + zws^B p_F^C = zws^A p_F^C . $
  加法满足交换律，加法逆元定义良好：$ zws^A p_F^B = - zws^B p_F^A . $
  这些应该相当直观；请务必自己验证。
- 用旋转相乘可以改变“表达”坐标系：$ zws^A p_G^B = zws^G R^F zws^A p_F^B . $
  你可能会惊讶仅靠旋转就足以改变表达坐标系，但这是真的。表达坐标系的位置#emph[不]影响两点之间的相对位置。
- 当参考符号与目标符号匹配时，旋转可以相乘：$ zws^A R^B med zws^B R^C = zws^A R^C . $
  逆运算也定义简单：$ [zws^A R^B]^(- 1) = zws^B R^A . $
  当旋转用旋转矩阵表示时，这就是字面上的矩阵逆；而旋转矩阵是正交归一的，所以我们也有
  $R^(- 1) = R^T$。
- 当位置是相对于一个坐标系量起（并表达在同一坐标系中）时，变换把这些打包成一个方便的记号：$ zws^G p^A = zws^G X^F zws^F p^A = zws^G p^F + zws^F p_G^A = zws^G p^F + zws^G R^F zws^F p^A . $
- 变换可以复合：$ zws^A X^B zws^B X^C = zws^A X^C \, $
  并且有逆：$ [zws^A X^B]^(- 1) = zws^B X^A . $
  请注意，对于变换，我们一般#emph[没有] $X^(- 1)$ 等于
  $X^T$，不过它仍有简单形式。

== A.2 空间速度

#todo-note[添加加速度]

正如我们在#link("pick.html#jacobian")[这里]介绍的，我们用一个六分量向量表示#link("https://drake.mit.edu/doxygen_cxx/group__multibody__spatial__vectors.html")[#emph[空间速度]]来描述位姿变化率：

$ zws^A V_C^B = mat(delim: "[", zws^A omega_C^B; zws^A upright("v")_C^B) . $

$zws^A V_C^B$ 是坐标系 $B$ 相对于坐标系 $A$、表达在坐标系 $C$
中的空间速度（也称“旋量/twist”），$zws^A omega_C^B in bb(R)^3$
是#emph[角速度]（$B$ 相对于 $A$、表达在 $C$
中），$zws^A upright("v")_C^B in bb(R)^3$
是#emph[平移速度]（沿用与位置相同的简写）。空间速度很好地融入我们的空间代数：

- 当表达在同一坐标系中时，角速度可以相加：$ zws^A omega_F^B + zws^B omega_F^C = zws^A omega_F^C \, $
  并且有加法逆元 $zws^A omega_F^B = - zws^B omega_F^A$。
- 旋转可以用来在“表达坐标系”之间转换：$ zws^A upright("v")_G^B = zws^G R^F zws^A upright("v")_F^B \, #h(2em) zws^A omega_G^B = zws^G R^F zws^A omega_F^B . $
- 平移速度跨坐标系复合：$ zws^A upright("v")_F^C = zws^A upright("v")_F^B + zws^B upright("v")_F^C + zws^A omega_F^B times zws^B p_F^C . $
- 这表明平移速度的加法逆元不是通过交换参考坐标系和被测坐标系得到的；它稍微复杂一些：$ - zws^A upright("v")_F^B = zws^B upright("v")_F^A + zws^A omega_F^B times zws^B p_F^A . $

== A.3 空间力

正如我们在#link("clutter.html#spatial_force")[这里]介绍的，我们用单字记号定义六分量的#link("https://drake.mit.edu/doxygen_cxx/group__multibody__spatial__vectors.html")[#emph[空间力]]：

$ F_(upright("name") \, C)^(B_p) = mat(delim: "[", tau_(upright("name") \, C)^(B_p); f_(upright("name") \, C)^(B_p)) quad upright(" 或者，如果你更喜欢 ") quad [F_(upright("name"))^(B_p)]_C = mat(delim: "[", [tau_(upright("name"))^(B_p)]_C; [f_(upright("name"))^(B_p)]_C) . $

$F_(upright("name") \, C)^(B_p)$ 是施加在点或坐标系原点 $B_p$
上、表达在坐标系 $C$
中的具名空间力。名字可选；如果未指定表达坐标系，默认是世界坐标系。特别对于力，建议我们在点
$B_p$ 的符号中包含受力刚体
$B$，尤其是因为我们经常有一对大小相等、方向相反的力。

空间力很好地融入我们的空间代数：

- 当空间力作用在同一刚体、表达在同一坐标系中时可以相加，例如：$ F_(upright("total") \, C)^(B_p) = sum_i F_(i \, C)^(B_p) . $
- 把空间力从一个作用点 $B_p$ 移到另一个点
  $B_q$，使用叉积：$ f_C^(B_q) = f_C^(B_p) \, #h(2em) tau_C^(B_q) = tau_C^(B_p) + zws^(B_q) p_C^(B_p) times f_C^(B_p) . $
- 与所有空间向量一样，旋转可以用来在“表达坐标系”之间转换：$ f_D^(B_p) = zws^D R^C f_C^(B_p) \, #h(2em) tau_D^(B_p) = zws^D R^C tau_C^(B_p) . $
