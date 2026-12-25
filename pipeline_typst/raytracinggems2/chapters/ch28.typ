// 第 28 章　面向替身与体积效果的公告板光线追踪
#import "../template.typ": *

#pchead(28, [面向替身与体积效果的公告板光线追踪])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Felix Brüll、Robin Fynn Diedrichs、Thorsten Grosch　克劳斯塔尔工业大学
]

#heading(level: 2)[摘要]
光栅化中，替身（impostor）与体积效果常以公告板表示，因为比三维对应物绘制更快。本章解释如何渲染公告板看似合理的反射与折射，并给出两种用 DirectX Raytracing 硬件渲染体积效果的方法。

#heading(level: 2)[28.1　引言]
传统公告板是由位置、宽、高与纹理定义的朝向相机的四边形，形状简单、绘制快、动画易管理。光栅化中公告板总面向相机，但经过反射与折射后不再正确；本章说明光线追踪语境下如何正确使用公告板。28.2 节说明如何实现用于光线追踪的替身公告板及反射/折射后动态确定朝向；28.3 节修改公告板以充当平滑体积效果，并给出体积公告板的另一种解释；28.4 节比较性能。

#heading(level: 2)[28.2　替身]
替身模仿其他对象的重要视觉特征，但绘制更快 \[7\]；树木替身常用单张纹理公告板。虽有公告板云 \[3\]、八面体替身 \[13\] 等更复杂策略，但若可行，常因渲染成本极低而偏好此表示。

#fig([图 28-1], [公告板的重要属性与关系。$O$ 为射线起点，$bold(d)$ 为方向，$C$ 为宽 $w$、高 $h$ 的公告板中心，$P$ 为射线/公告板交点；紫色数字表示纹理坐标。], image("../figures/ch28_fig01.svg", width: 11.98cm))

#heading(level: 3)[28.2.1　实现]
用中心 $C$、宽 $w$、高 $h$ 及可选轴对齐定义替身公告板。对起点 $O$、方向 $bold(d)$ 的射线，公告板切空间（图 28-1a）为
#eqn("28.1", [ $ bold(n) = O - C, quad bold(t) = bold(b)_u times bold(n), quad bold(b) = bold(n) times bold(t) $ ])
其中 $bold(b)_u$ 为上向量。若要对齐特定轴，例如 up 轴 $bold(b)_u = (0, 1, 0)^T$，法线需调整为
#eqn("28.2", [ $ bold(n) = (O_x - C_x, 0, O_z - C_z)^T . $ ])
得到切空间后，把射线起点与方向变换到局部公告板坐标（图 28-1b），即可求射线/平面交点：
#eqn("28.3", [ $ O_p = (bold(t), bold(b), bold(n))^T (O - C), quad bold(d)_p = (bold(t), bold(b), bold(n))^T bold(d) . $ ])
#eqn("28.4", [ $ P_p = O_p + s bold(d)_p, quad s in RR . $ ])
因 $P_p$ 是平面坐标中的点，由 $P_(p z) = 0 = O_(p z) + s d_(p z)$ 得
#eqn("28.5", [ $ s = - O_(p z) / d_(p z) . $ ])
最后计算纹理坐标：
#eqn("28.6", [ $ u_t = - P_(p x) / w + 1/2, quad v_t = - P_(p y) / h + 1/2 . $ ])
纹理过滤需纹理坐标偏导，用射线微分 \[5\] 可方便计算。由位置变化 $partial P \/ partial x$ 得
#eqn("28.7", [ $ (partial u_t) / (partial x) = 1/w (partial P)/(partial x) dot bold(b)_t, quad (partial v_t) / (partial x) = 1/h (partial P)/(partial x) dot bold(b)_b . $ ])

光线追踪中使用公告板需把其包围盒放入加速结构，并写自定义相交着色器：

```cpp
[shader("intersection")] void main() {
  Billboard b = billboards[InstanceID()][PrimitiveIndex()];
  float3x3 tbn = GetTangentSpace(WorldRayOrigin(), b); // Eq. 28.1
  // Transform ray to billboard coordinate space Eq. 28.3
  float3 d_p = mul(tbn, WorldRayDirection());
  float3 O_p = mul(tbn, WorldRayOrigin() - b.C);
  float s = -O_p.z / d_p.z; // Eq. 28.5
  if (s <= RayTMin()) return; // No intersection
  float2 P_p = O_p.xy + s * d_p.xy; // Eq. 28.4
  if(abs(P_p.x) > b.w * 0.5 || abs(P_p.y) > b.h * 0.5) return;
  BillboardIntersectionAttributes attr; // Struct with dummy
  ReportHit(s, 0, attr);
}
```
我们发现把相交属性留空，并在任意命中或最近命中着色器中重新计算重要变量最快。

#heading(level: 3)[28.2.2　反射与折射瑕疵]
命中反射表面后，追踪器从交点投射反射射线。若用上节公式计算公告板平面，每条反射射线因起点不同而得到不同平面（图 28-2 左），导致反射公告板看起来弯曲（图 28-3a）。修正方法是把反射射线起点选为公共起点（图 28-2 右）。相交着色器只能访问射线描述，不能访问射线载荷，因此反射射线应从公共反射起点投射，并相应调整 `Ray.TMin`（清单 28-1）。

#fig([图 28-2], [反射后的公告板平面：左为使用反射射线起点，右为修正后的射线起点，$C$ 为公告板中心。], image("../figures/zh_ch28_fig02.svg", width: 11.98cm))
#fig([图 28-3], [未做与做了起点修正的树木公告板。左对图在镜子中反射，右对图置于玻璃板后。], image("../figures/ch28_fig03.png", width: 11.98cm))

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 28-1　修正射线起点（反射）。]
```cpp
float3 ipt = ray.Origin + ray.Direction * t;
newRay.Direction = reflect(ray.Direction, normal);
newRay.Origin = ipt - newRay.Direction * t;
newRay.TMin = t;
```
修正后反射更合理（图 28-3b）。除按清单计算交点外，建议采用 Wächter 等 \[15\] 的技术避免浮点自相交：更精确地计算新射线起点，并沿表面法线方向偏移。

#fig([图 28-4], [折射后的公告板行为。(a) 从新射线起点投射时公告板平面的变化；(b) 折射射线不再共享公共起点，示出起点修正技术。], image("../figures/ch28_fig04.svg", width: 11.98cm))

折射与透射存在类似问题。无折射率的透射可保持原射线起点，仅更新 `Ray.TMin`，不必从交点投射新射线（图 28-4a）。折射更复杂：折射射线不共享起点（图 28-4b）。我们建议把各射线起点投影到垂直于交平面的射线（浅绿色）上；对平面折射，所有起点会大致相似。设需沿负折射方向移动原点 $t'$（第一次折射）、$t''$（第二次折射），由三角与 Snell 定律得
#eqn("28.8", [ $ t' = t_1 / n, quad t'' = t_1 + t_2 / n . $ ])
修正如清单 28-2；实践中该近似足以产生合理的替身（图 28-3d）。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 28-2　修正射线起点（折射）。]
```cpp
float eta = n1 / n2; // Ratio of refraction indices
float3 ipt = ray.Origin + ray.Direction * t;
newRay.Direction = refract(ray.Direction, normal, eta);
newRay.Origin = ipt - newRay.Direction * (t / eta);
newRay.TMin = t / eta;
```

#fig([图 28-5], [冰面上反射并被 alpha 混合铁丝网覆盖的树木公告板。右图含所有树木的起点修正；蓝框为射线透射关注区，红框为反射关注区。因为树木对齐于 $y$ 轴，对 $x z$ 平面反射无明显瑕疵。], image("../figures/ch28_fig05.png", width: 11.98cm))

注意替身只用于远处对象。图 28-5 展示更真实场景：细看高亮区仍可见瑕疵，但不如之前明显。起点修正易实现，唯一顾虑是长距离射线的精度问题，目前尚未遇到。

#heading(level: 2)[28.3　体积效果]
体积效果常用粒子系统模拟 \[12\]；实时场景中只模拟几十个粒子，用纹理公告板弥补缺失粒子。公告板纹理通常只占四边形中的球形区域。

#heading(level: 3)[28.3.1　公告板粒子]
粒子公告板实现类似 28.2 节，但半径固定 $r = w/2 = h/2$。因纹理只占球形区域，相交着色器可增加提前退出条件：

```cpp
if(P.x * P.x + P.y * P.y >= b.r * b.r) return;
```

#fig([图 28-6], [靠近玻璃板（上）与破窗（下）渲染的烟雾（三维模型由 \[9\] 创建）。], image("../figures/ch28_fig06.png", width: 11.98cm))

粒子公告板与其他几何相交时会出现问题：图 28-6a 为未做起点修正的朴素实现，玻璃后的弯曲瑕疵可用起点修正修复（图 28-6b）；但公告板切割玻璃或地面、木墙等不透明物体处仍有瑕疵。软粒子 \[6\] 提供简单缓解技术：公告板平面位置接近其他非公告板物体时，不透明度平滑淡出。原方法用深度预通道确定每像素到不透明背景的距离，但在光线追踪中未必适用；此处可先追踪射线确定深度区间：

```cpp
// Determine depth range.
TraceRay(RAY_FLAG_SKIP_PROCEDURAL_PRIMITIVES , ray, payload);
ray.TMax = payload.rayTCurrent; // Set max range for particles.
const float rayTMin = ray.TMin; // Remember this value.
do { // Trace all particles.
  TraceRay(RAY_FLAG_SKIP_TRIANGLES , ray, particlePayload);
  alpha = CalcBillboardAlpha(particlePayload , rayTMin,ray.TMax);
  color += transmit*alpha * CalcBillboardColor(particlePayload);
  transmit *= (1.0 - alpha);
  ray.TMin = particlePayload.rayTCurrent; // Prepare for next particle.
} while(particlePayload.isValid);
color += transmit * CalcTriangleColor(payload);
```
可用 `TraceRay()` 的实例掩码屏蔽粒子几何。`CalcBillboardColor()` 根据纹素颜色与光源计算粒子颜色；`CalcBillboardAlpha()` 根据纹素 alpha 及到 `rayTMin`/`rayTMax` 的距离确定不透明度，用 `contrast(x)` 在接近其他几何时平滑淡出：

```cpp
float contrast(float x) { // Smooth gradient for x in [0, 1].
  if(x <= 0.5) return 0.5 * pow(2.0 * x, 2.0);
  return 1.0 - 0.5 * pow(2.0 * (1.0 - x), 2.0);
}

float CalcBillboardAlpha(Payload p, float rayTMin, float rayTMax) {
  float scale = 4 / p.r; // Scaling factor (r = billboard radius)
  float outFade = contrast(saturate((rayTMax-p.rayTCurrent)*scale));
  float inFade = contrast(saturate((p.rayTCurrent -rayTMin)*scale));
  return p.alpha * min(outFade, inFade); // Adjust particle opacity.
}
```
最终结果见图 28-6c；公告板切割玻璃处仍有瑕疵，但不如之前明显。

#heading(level: 3)[28.3.2　球形粒子]
若采用公告板的另一种解释，切割半透明物体的瑕疵可完全解决。球形公告板 \[14\] 把每个公告板视为半径 $r$ 的球而非朝向观察者的四边形；不透明度 $alpha$ 根据射线穿过球的距离 $Delta s$ 与到球心最短距离 $l$ 淡出（图 28-7）：
#eqn("28.9", [ $ alpha' = 1 - (1 - alpha)^((Delta s)/(2 r)) (1 - l / r) . $ ])

重要变量可计算如下：
#eqn("28.10", [ $ t = bold(d) dot (C - O), quad l = lr(|O - C + t bold(d)|), quad w = sqrt(r^2 - l^2), quad Delta s = min(Z_"far", t + w) - max(Z_"near", t - w) . $ ])
接着计算法线与纹理坐标。不同于把交点投影到二维平面，我们借机去掉传统公告板的最后一个主要瑕疵——普通公告板是朝向观察者的四边形，观察者移动时它旋转，纹理也随之旋转（图 28-8a）。改用球的极坐标 $(theta, phi)$ 配合经纬纹理（图 28-8b）：
#eqn("28.11", [ $ bold(n) = (O + (t - w) bold(d) - C) / r, quad theta = arctan(n_z, n_x), quad phi = arccos(n_y), quad u_t = theta / (2 pi) + xi_i, quad v_t = phi / pi . $ ])
其中只取 $u_t$ 的小数部分，并加随机偏移 $xi_i$，使各公告板纹理旋转不同。球形公告板的纹理偏导更复杂：《基于物理的渲染》\[10\] 解释如何求任意曲面的射线微分；为此需计算在 UV 空间移动时表面坐标 $P$ 的变化。对球面，这些偏导为
#eqn("28.12", [ $ (partial P)/(partial u_t) = 2 pi r (-sin theta sin phi, 0, cos theta sin phi), quad (partial P)/(partial v_t) = pi r (cos theta cos phi, -sin phi, sin theta cos phi) . $ ])
这些偏导张成 $P$ 处球面的切平面，因此存在线性组合给出 $partial P \/ partial x$；组合系数即纹理坐标的变化。上述偏导有三个分量，但我们只需求解两个系数，故省略对法线贡献最大的分量（通常可保证所得 $2 times 2$ 系统唯一可解）。定义辅助函数
#eqn("28.13", [ $ tau: (x, y, z) |-> cases((y, z)^T & "if" lr(|n_x|) = arg max lr(|bold(n)|), (x, z)^T & "if" lr(|n_y|) = arg max lr(|bold(n)|), (x, y)^T & "if" lr(|n_z|) = arg max lr(|bold(n)|)) $ ])
并用它构造 $2 times 2$ 系统
#eqn("28.14", [ $ tau((partial P)/(partial x)) = mat(2, tau((partial P)/(partial u_t)), tau((partial P)/(partial v_t))) (u_t' , v_t')^T, quad u_t' = (partial u_t)/(partial x), quad v_t' = (partial v_t)/(partial x) . $ ])
解此系统即可得 $partial u_t \/ partial x$ 与 $partial v_t \/ partial x$。

#fig([图 28-7], [球形公告板，$Z_"far"$ 为到第一个不透明物体的距离。], image("../figures/ch28_fig08.svg", width: 11.98cm))
#fig([图 28-8], [粒子纹理与可能的自相交。], image("../figures/ch28_fig09.svg", width: 11.98cm))

相交着色器报告与球的最前交点：

```cpp
[shader("intersection")] void main() {
  Billboard b = billboards[InstanceID()][PrimitiveIndex()];
  float t = dot(WorldRayDirection(), b.C - WorldRayOrigin());
  float l = length(WorldRayOrigin()-b.C+t*WorldRayDirection());
  if(l >= r) return; // Ray misses the sphere.
  float w = sqrt(b.r * b.r - l * l);
  float rayTIn = max(RayTMin(), t - w);
  float ds = min(RayTCurrent() /*TMax*/, t + w) - rayTIn;
  if(ds <= 0.0) return; // Invalid depth range

  BillboardIntersectionAttributes attribs;
  ReportHit(rayTIn, 0, attribs);
}
```

光线追踪内核类似 28.3.1 节，因为同样需要深度区间；但命中不再发生在二维平面上，而在球内，因此需处理特殊情况以避免自相交。见图 28-8c：取得 Ray 1 与球 S1 的最前交点后，从该点发射射线会因相交着色器与 S1 自交（`RayTCurrent = RayTMin`）。若忽略起点在球内的相交，则会得到 S2，但这会使第二条射线没有任何相交。

另外，排序后与 OVER 算子 \[11\] 组合，对深层（体积）样本是错误的；Duff \[4\] 描述了深层样本混合。为得到正确结果，需维护全部深层样本的列表，但这在实时语境下过于昂贵，尤其当最大样本数未知时。实时应用可用如下变通：用任意命中追踪查询射线区间内的所有相交，而非最近命中追踪。缺点是任意命中着色器不保证从前到后调用；但若在初始化几何时指定 `GEOMETRY_FLAG_NO_DUPLICATE_ANYHIT_INVOCATION`，就不必担心相交被重复报告。于是可在任意命中着色器中使用顺序无关透明（OIT）技术确定颜色与透射率。我们选用加权混合 OIT \[8\]，因为要处理大量颜色与透射率相近的粒子。加权混合 OIT 用如下（可交换的）公式组合粒子：
#eqn("28.15", [ $ c_f = (sum_(i=1)^n c_i w(z_i, alpha_i)) / (sum_(i=1)^n alpha_i w(z_i, alpha_i)), quad t_f = product_(i=1)^n (1 - alpha_i), $ ])
#eqn("28.16", [ $ w(z, alpha) = alpha "clamp"(10 (1 - 0.99 z_"nonlinear")^3, 0.01, 3000), $ ])
其中 $c_i$ 与 $alpha_i$ 分别是每个粒子的预乘颜色与不透明度，$c_f$ 是所有粒子合并后的颜色，$t_f$ 是剩余透射率。注意 $z_"nonlinear"$ 指 $z$ 的非线性变换（见 \[8, 式 11\]）。球形公告板光线追踪的着色器实现为：

```cpp
void trace(inout float color, inout float transmit, RayDesc ray){
  BillboardPayload p;
  p.rayTMax = ray.TMax; // Cannot be accessed via intrinsics
  p.colorSum = p.alphaSum = 0.0;
  p.transmit = 1.0;
  TraceRay(RAY_FLAG_SKIP_TRIANGLES | RAY_FLAG_SKIP_CLOSEST_HIT_SHADER , ray, p);

  if(p.transmit < 1.0) // Eq. 28.15
    color += transmit * (p.colorSum / p.alphaSum)
      * (1.0 - p.transmit);
  transmit *= p.transmit;
}
```

```cpp
[shader("anyhit")]
void anyHit(BillboardPayload p, BillboardIntersectionAttributes){
  float4 c = GetBillboardColor(p.rayTMax);
  // Do color accumulation as in weighted-blended OIT.
  float weight = w(RayTCurrent(), c.a); // Eq. 28.16
  p.colorSum += c.rgb * weight;
  p.alphaSum += c.a * weight;
  p.transmit *= (1.0 - c.a);
  IgnoreHit(); // Keep any-hit traversal going.
}
```
注意 `trace()` 只追踪一条射线，即捕获指定区间内所有片元。最终结果见图 28-6d；与其他场景几何相交时不再有瑕疵。

#heading(level: 2)[28.4　评估]
#heading(level: 3)[28.4.1　性能]
用程序化图元（轴对齐包围盒）实现的公告板显著慢于烘焙三角形表示，主要因内置三角形求交快于自定义相交着色器调用；实测程序化公告板渲染时间最多长 40% \[2, p. 43\]。建议额外创建含相机朝向公告板三角形表示的加速结构，供主射线，或受少量折射、无反射的射线使用。表 28-1 显示球形粒子快于软粒子，因为球形粒子用任意命中而非最近命中；公平比较也列出用加权混合 OIT 与任意命中的软粒子变体，此时球粒子因计算更复杂反而更慢。注意各粒子不透明度增大时，软粒子会变快，因为最近命中可在最近处提前终止射线。

#heading(level: 3)[28.4.2　局限]
#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 28-1　用光线追踪软粒子、使用加权混合 OIT 的软粒子、球形粒子渲染烟雾云；表中列出 0–10000 粒子无/有光线追踪阴影的渲染时间（顶部图用 100 粒子，底部……）。]

#block(width: 96%, above: 0.2em, below: 0.6em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
  #set text(size: 8.8pt)
  #table(
    columns: (auto, auto, auto, auto),
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt + luma(120)) } else { none },
    inset: (x: 5pt, y: 3pt),
    align: center + horizon,
    [*粒子数*], [*软粒子（无/有阴影，ms）*], [*软粒子 OIT（无/有阴影，ms）*], [*球形粒子（无/有阴影，ms）*],
    [0], [0.6 / 0.6], [0.8 / 0.8], [0.8 / 0.8],
    [100], [3.0 / 9.2], [1.4 / 7.0], [1.4 / 7.6],
    [1000], [8.7 / 22.4], [2.4 / 16.7], [2.8 / 18.6],
    [10000], [26.6 / 55.2], [5.9 / 46.2], [7.2 / 50.7],
  )
]
#note([表用 10000 粒子；所有时间单位为 ms，在 NVIDIA RTX 2080 Ti 上记录。])

对平面，起点修正在反射后产生正确公告板，对折射也有良好近似；但对曲面不总产生预期结果（图 28-9）。此处可用主射线起点计算公告板法线以修正折射，但主射线起点不一定是折射射线上的点（图 28-4b），该信息无法编码进射线；相交着色器又访问不到载荷，只能存于可能较慢的全局内存缓冲。不过图 28-9 的瑕疵只因大公告板非常靠近反射/折射物体才明显，典型场景无需更精确的修正。

#heading(level: 2)[28.5　结论]
我们给出把各类公告板适配光线追踪并缓解瑕疵的简单方法。28.2 节的起点修正处理公告板靠近反射/半透明物体时的瑕疵。该修正对替身可忽略（通常很小），但渲染半透明物体后的公告板粒子时意义重大（图 28-6a 的圆形瑕疵）。软粒子技术防止与其他几何硬切割，但对比函数会导致粒子与半透明物体相交时仍有瑕疵（图 28-6c）。最后给出球公告板适配：虽混合多粒子需变通，最终结果良好，切割半透明物体时无明显瑕疵（图 28-6d）。未来希望用能处理更广材质的技术替代加权混合 OIT。原型用 Falcor \[1\] 编写，代码见本书源码网站，完整工程与场景见 https://github.com/kopaka1822/Falcor/tree/billboards。

#fig([图 28-9], [(a) 当前场景设置；(b) 朴素射线起点的公告板渲染；(c) 我们的起点修正；(d) 参考四边形渲染。], image("../figures/ch28_fig12.svg", width: 11.99cm))

#heading(level: 2)[致谢]
感谢栏目编辑 Cem Yuksel 的指导，以及建议用折射率改进射线起点修正。

#heading(level: 2)[参考文献]
#refentry("[1]", [Benty, N., Yao, K.-H., Clarberg, P., Chen, L., Kallweit, S., Foley, T., Oakes, M., Lavelle, C., and Wyman, C. The Falcor rendering framework. https://github.com/NVIDIAGameWorks/Falcor, 2020. Accessed August 2020.])
#refentry("[2]", [Brüll, F. Fast Transparency and Billboard Ray Tracing with RTX Hardware. Master thesis, Clausthal University of Technology, Oct. 2020. DOI: 10.13140/RG.2.2.14692.19842.])
#refentry("[3]", [Décoret, X., Durand, F., Sillion, F. X., and Dorsey, J. Billboard clouds for extreme model simplification. ACM Transactions on Graphics, 22(3): 689–696, July 2003. DOI: 10.1145/882262.882326.])
#refentry("[4]", [Duff, T. Deep compositing using Lie algebras. ACM Transactions on Graphics, 36(4): 120a:1–120a:12, June 2017. DOI: 10.1145/3072959.3023386.])
#refentry("[5]", [Igehy, H. Tracing ray differentials. In Proceedings of the 26th Annual Conference on Computer Graphics and Interactive Techniques, SIGGRAPH ’99, pages 179–186, 1999. DOI: 10.1145/311535.311555.])
#refentry("[6]", [Lorach, T. Soft Particles. Technical report, NVIDIA, 2007. https://developer.download.nvidia.com/whitepapers/2007/SDK10/SoftParticles_hi.pdf.])
#refentry("[7]", [Maciel, P. W. C. and Shirley, P. Visual navigation of large environments using textured clusters. In Proceedings of the 1995 Symposium on Interactive 3D Graphics, pages 95–102, 1995. DOI: 10.1145/199404.199420.])
#refentry("[8]", [McGuire, M. and Bavoil, L. Weighted blended order-independent transparency. Journal of Computer Graphics Techniques, 2(2): 122–141, 2013. http://jcgt.org/published/0002/02/09/.])
#refentry("[9]", [OliverMH. Woodcutter’s cabin. http://www.blendswap.com/blends/view/86149, October 2, 2016.])
#refentry("[10]", [Pharr, M., Jakob, W., and Humphreys, G. Physically Based Rendering: From Theory to Implementation. Morgan Kaufmann Publishers Inc., 3rd edition, 2016. http://www.pbr-book.org/3ed-2018/Texture/Sampling_and_Antialiasing.html#FindingtheTextureSamplingRate.])
#refentry("[11]", [Porter, T. and Duff, T. Compositing digital images. ACM SIGGRAPH Computer Graphics, 18(3): 253–259, Jan. 1984. DOI: 10.1145/964965.808606.])
#refentry("[12]", [Reeves, W. T. Particle systems—A technique for modeling a class of fuzzy objects. ACM Transactions on Graphics, 2(2): 91–108, Apr. 1983. DOI: 10.1145/357318.357320.])
#refentry("[13]", [Ryan, B. Octahedral impostors. https://www.shaderbits.com/blog/octahedral-impostors, March 18, 2018.])
#refentry("[14]", [Umenhoffer, T., Szirmay-Kalos, L., and Szijártó, G. Spherical billboards and their application to rendering explosions. In Proceedings of Graphics Interface 2006, pages 57–63, 2006. DOI: 10.5555/1143079.1143089.])
#refentry("[15]", [Wächter, C. and Binder, N. A fast and robust method for avoiding self-intersection. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 77–85. Apress, 2019. DOI: 10.1007/978-1-4842-4427-2_6.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可（CC BY-NC-ND 4.0，http://creativecommons.org/licenses/by-nc-nd/4.0/）开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
