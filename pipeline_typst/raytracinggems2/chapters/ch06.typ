// 第 6 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(6, [微分重心坐标])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Tomas Akenine-Möller　NVIDIA
]
Tomas Akenine-Möller　NVIDIA

#heading(level: 2)[摘要]
我们介绍一种计算微分重心坐标的优化方法，可供光线微分实现使用。该技术可用于光线追踪中的纹理过滤计算。

#heading(level: 2)[6.1　背景]
光线表示为 R(t) = O + td，其中 O 为光线原点，d 为单位光线方向，t 为沿光线距原点的距离。光线微分 \[3\] 用于追踪沿光线路径的足迹大小，表示为 (∂O\/∂x, ∂O\/∂y, ∂d\/∂x, ∂d\/∂y)，其中 x、y 为像素坐标，如图 6-1 所示。计算微分重心坐标是任何光线微分实现的重要组成部分。为计算由 t 定义的命中点处的微分重心坐标，需要先计算命中点处的微分原点 (∂O′\/∂x, ∂O′\/∂y)。我们先说明这一计算，然后在 6.2 节利用该结果计算微分重心坐标。

#align(center, image("../figures/ch06_eq02.png", width: 11.29cm))
#note([形成一束光,穿过场景追踪。])
假设当前光线微分为 (∂O\/∂x, ∂O\/∂y, ∂d\/∂x, ∂d\/∂y)，需要把光线微分沿光线 R(t) = O + td 传播到距原点 O 距离 t 的第一个命中点。命中点处插值后归一化的法线记为 ni。微分原点的传播 \[3\] 为：∂O′\/∂x = ∂T\/∂x – d · (∂T\/∂x · ni) \/ (d · ni)，　(6.1)　其中 ∂T\/∂x = ∂O\/∂x + t ∂d\/∂x 是光线束在命中点处 x 方向的微分宽度（尚未投影到命中点法线上）。∂T\/∂y 有类似表达式。注意传播过程中不更新 ∂d\/∂x 与 ∂d\/∂y。对于眼睛光线，有 ∂O\/∂x\/y = (0, 0, 0)，这意味着第一步中式 6.1 会略微简化。现在只需计算眼睛光线的微分方向 (∂d\/∂x, ∂d\/∂y)，它用于计算 ∂T\/∂x。（这部分也可在《Ray Tracing Gems》\[1\] 的一章中找到。）在 DirectX Raytracing API 中，计算归一化相机光线方向的常见方式为：p = (px, py) = (2 · (x + 0.5)\/w – 1, –2 · (y + 0.5)\/h + 1)，　(6.2)　g = px r + py u + v，　(6.3)　d = g \/ ‖g‖，　(6.4)　其中 w × h 为图像分辨率，像素 (0, 0) 位于图像左上角，(x, y) 为整数像素坐标。注意 (x + 0.5)\/w 位于 \[0, 1\]，加 0.5 是为了到达像素中心，从而使光栅化与光线追踪完美匹配；如需抖动，可把这 0.5 项替换为 \[0, 1\] 内的随机值。p 的最终值位于 \[–1, 1\]。相机朝向由向量 (r, u, v) 给出，分别为右、上、视方向；在我们的情形中 (r, u, v) = (a f r′, f u′, v′)，其中 a 为宽高比，f = tan(ω\/2)，ω 为垂直视场，(r′, u′, v′) 为归一化的相机坐标系向量。在我们实现这些方法的研究平台 Falcor \[2\] 中，(r, u, v) 都乘以了焦距，但由于式 6.4 中已归一化 d，这里省略该因子。必须明确 d 的计算方式，因为其微分依赖于此。对式 6.4 求导可得：∂d\/∂x = 2(kg r – kr g) \/ (w kg^(3\/2))，　∂d\/∂y = –2(kg u – ku g) \/ (h kg^(3\/2))，　(6.5)

其中 kg = g · g，kr = g · r，ku = g · u，g 由式 6.3 给出。

#fig([图 6-2], [顶点为 P0、P1、P2 的三角形。图中还可视化了重心坐标 (u, v)，以及经过 P0 与 P2 的边的“法线”mu。三角形平面法线 nt 朝读者向外，垂直于纸面\/屏幕。], image("../figures/ch06_fig03.png", width: 11.98cm))
#heading(level: 2)[6.2　方法]
接下来描述如何计算三角形内命中点处重心坐标 (u, v) 的微分。三角形顶点为 P0、P1、P2，假定三角形法线为 nt。为计算微分重心坐标，Igehy \[3, 第 182 页\] 指出应计算经过各边的边方程，这些方程在边上取 0.0，在非该边顶点的那个顶点取 1.0；但他没有给出边方程的具体构造方式。我们描述一种构造方式及其优化。先从经过 P0 与 P2、对应重心坐标 u 的边方程开始，如图 6-2 所示。合理的做法是计算该边的一条“法线”，这里记为 mu，它同时垂直于三角形法线 nt，即 mu = (P2 – P0) × nt = e2 × nt。　(6.6)　类似地，对 v 有 mv = (P1 – P0) × nt = e1 × nt。平面方程为 mu · (X – P0) = 0，其中 X 是法线为 mu 的平面上任意点；边方程于是为 eu(X) = mu · (X – P0)。不过需要归一化使其满足 eu(P1) = 1，可通过 e′u(X) = eu(X)\/eu(P1) 得到。事实证明，这些计算只需要平面方程的法向量 \[3\]，该归一化法向量记为 lu：lu = (1 \/ (mu · (P1 – P0))) mu = (1 \/ (mu · e1)) mu，　(6.7)　类似地对 v 得 lv = (1 \/ (mv · (P2 – P0))) mv = (1 \/ (mv · e2)) mv。　(6.8)　三角形平面法线可取 nt = e1 × e2，对我们的目的无需归一化，因为式 6.7 与 6.8 中已归一化平面方程。Igehy 还为第三个重心坐标 w 计算了平面方程，但由于 w = 1 – u – v，有 ∂w\/∂x = –∂u\/∂x – ∂v\/∂x，我们选择利用这一点，因为它更快。于是微分重心坐标为 \[3\]：(∂u\/∂x, ∂v\/∂x, ∂u\/∂y, ∂v\/∂y) = (lu · ∂O′\/∂x, lv · ∂O′\/∂x, lu · ∂O′\/∂y, lv · ∂O′\/∂y)，　(6.9)　其中使用式 6.1 计算光线原点的微分 (∂O′\/∂x, ∂O′\/∂y)。最后，设顶点处的纹理坐标记为 ti = (tix, tiy)。为使用 GPU 上的各向异性纹理过滤，需要纹理坐标的微分。回忆纹理坐标的插值为 t(u, v) = (1 – u – v)t0 + u t1 + v t2；对该式求导，并利用微分重心坐标（式 6.9），可得微分纹理坐标：∂t\/∂x = (–∂u\/∂x – ∂v\/∂x) t0 + (∂u\/∂x) t1 + (∂v\/∂x) t2 = (∂u\/∂x)(t1 – t0) + (∂v\/∂x)(t2 – t0)，　(6.10)　∂t\/∂y 类似。我们在 Falcor \[2\] 中提供了光线微分的实现，重要部分见 TexLODHelpers.slang 文件，下一节列出了部分函数。

对 v 同理可得 l\_v = m\_v·(P2−P0)m\_v = m\_v\/(m\_v·e2);三角形平面法线……

#heading(level: 2)[6.3　代码]
这里列出 RayDiff 结构体及最重要的函数。关键函数是 #h(0pt, weak: true);computeBarycentricDifferentials#h(0pt, weak: true);()，它实现式 6.7–6.9，结果存入输出变量 dBarydx 与 dBarydy。#h(0pt, weak: true);computeBarycentricDifferentials#h(0pt, weak: true);() 的输入值得注意：edge01 与 edge02 是世界空间中的三角形边，可如下计算：

```
  edge01 = mul(vertices[1].pos - vertices[0].pos, (float3x3)worldMat);
  edge02 = mul(vertices[2].pos - vertices[0].pos, (float3x3)worldMat);
  triNormalW = cross(edge01, edge02);
```
```
    struct RayDiff
    {
       float3 dOdx;
       float3 dOdy;
       float3 dDdx;
       float3 dDdy;

       static RayDiff create(float3 dOdx, float3 dOdy,
          float3 dDdx, float3 dDdy)
       {
          RayDiff rd;
          rd.dOdx = dOdx; rd.dOdy = dOdy;
          rd.dDdx = dDdx; rd.dDdy = dDdy;
          return rd;
       }

       // Implements Equation 6.1 of this chapter.
       RayDiff propagate(float3 O, float3 D, float t, float3 N)
       {
          float3 dodx = dOdx + t * dDdx; // Igehy Equation 10
          float3 dody = dOdy + t * dDdy;
          float rcpDN = 1.0f / dot(D, N); // Igehy Eqns 10 & 12
          float dtdx = -dot(dodx, N) * rcpDN;
          float dtdy = -dot(dody, N) * rcpDN;
          dodx += D * dtdx;
          dody += D * dtdy;

          return RayDiff.create(dodx, dody, dDdx, dDdy);
       }
    };

    // Implements Equation 6.10 of this chapter.
    void interpolateDifferentials(float2 dBarydx, float2 dBarydy,
       float2 vertexValues[3], out float2 dx, out float2 dy)
    {
       float2 delta1 = vertexValues[1] - vertexValues[0];
       float2 delta2 = vertexValues[2] - vertexValues[0];
       dx = dBarydx.x * delta1 + dBarydx.y * delta2;
       dy = dBarydy.x * delta1 + dBarydy.y * delta2;
    }

    // Implements Equation 6.9 of this chapter.
    void computeBarycentricDifferentials(RayDiff rayDiff,
       float3 rayDir, float3 edge01, float3 edge02,
       float3 triNormalW, out float2 dBarydx, out float2 dBarydy)
    {
       float3 Nu = cross(edge02, triNormalW);
       float3 Nv = cross(edge01, triNormalW);
       float3 Lu = Nu / (dot(Nu, edge01));
       float3 Lv = Nv / (dot(Nv, edge02));

       dBarydx.x = dot(Lu, rayDiff.dOdx); // du / dx
       dBarydx.y = dot(Lv, rayDiff.dOdx); // dv / dx
       dBarydy.x = dot(Lu, rayDiff.dOdy); // du / dy
       dBarydy.y = dot(Lv, rayDiff.dOdy); // dv / dy
    }
```
#heading(level: 2)[参考文献]
#refentry("[1]", [Akenine-Möller, T., Nilsson, J., Andersson, M., Barré-Brisebois, C., Toth, R., and Karras, T. Texture level-of-detail strategies for real-time ray tracing. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, chapter 20, pages 321–345. NVIDIA\/Apress, 2019.])
#refentry("[2]", [Benty, N., Yao, K.-H., Foley, T., Kaplanyan, A. S., Lavelle, C., Wyman, C., and Vijay, A. The Falcor real-time rendering framework. https:\/\/github.com\/NVIDIAGameWorks\/Falcor, 2017. Accessed October 25, 2018.])
#refentry("[3]", [Igehy, H. Tracing ray differentials. In Proceedings of SIGGRAPH 99, pages 179–186, 1999.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
