#import "@preview/scripst:1.1.3": *
#let dif = math.upright("d")

#pagebreak(weak: true)
#show heading.where(level: 2): it => block(sticky: true)[#it]
#show heading.where(level: 3): it => block(sticky: true)[#it]
#show heading.where(level: 4): it => block(sticky: true)[#it]
#show figure: set block(breakable: false)

= 量子色动力学 (Quantum Chromodynamics) <chap6-qcd>

// 本章据 files/ 中四份分讲资料整理。页码为各PDF物理页码。
// QCD1：第六章2025-秋-QCD1.pdf，共52页。文件名沿用2025，PDF生成于2026年12月。
// QCD2：第六章2026-秋-QCD2.pdf，共69页。
// QCD3：第六章2026-秋-QCD3.pdf，共45页。
// QCD4：第六章2026-秋-QCD4.pdf，共50页。节次依这一版目录。

// QCD1 第1–5页。目录由各节承接，QED/QCD比较与标准模型粒子资料亦见第五章。
// 本章采用 hbar=c=1，alpha=e²/(4pi)；图表另注明实验单位。
标准模型用量子色动力学（QCD）描述强相互作用，用电弱理论（EW）统一描述电磁和弱相互作用。低能的电磁过程可单独用量子电动力学（QED）处理。在加速器实验的能标上，引力效应可以忽略。三代带电轻子参与电磁与弱相互作用，中微子参与弱相互作用，夸克同时参与强、电磁和弱相互作用。以强相互作用为1，电磁、弱和引力的典型相对量级可示意为$10^(-3),10^(-5),10^(-38)$，实际大小随过程和能标改变。强、电磁与弱相互作用的典型现象分别涵盖原子核的束缚、原子壳层和核$beta$衰变。引力在天体尺度上显著，若进行量子化描述，其场量子称为引力子。

#figure(
  grid(
    columns: (1fr, 1.11fr),
    gutter: 1em,
    align: horizon,
    image("pic/ch5/qed1-mediator-analogy.png", width: 95%),
    image("pic/ch5/qed1-sm-fermions.png", width: 100%),
  ),
  caption: [交换媒介粒子的动量转移示意与基本费米子的三代分类。质量和中微子质量上限为原图中的历史数值],
)

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    table.header([性质], [QED], [QCD]),
    [荷与规范群], [电荷，$"U"(1)$], [色荷，$"SU"(3)_C$],
    [媒介粒子], [一种光子，电中性，无质量], [八种胶子，携带色荷，Lagrangian中无质量项],
    [耦合], [$alpha=e^2/(4 pi) approx 1/137$（低能）], [$alpha_s=g_s^2/(4 pi)$随能标跑动],
    [典型势], [Coulomb势$V(r) prop plus.minus alpha/r$，量子修正含真空极化], [重夸克色单态势常近似为$V(r)=-4 alpha_s/(3r)+sigma r$],
    [适用方法], [采用Feynman图作微扰计算，经正则化与重整化描述Lamb位移和$g-2$等精密结果], [硬过程可用微扰，长距离软过程需要非微扰方法及实验约束],
  ),
  caption: [量子电动力学与量子色动力学的比较],
)

#figure(
  grid(
    columns: (0.8fr, 1.1fr, 0.9fr, 1.25fr),
    gutter: 0.45em,
    align: horizon,
    image("pic/ch5/qed1-electron-electron.png", width: 100%),
    image("pic/ch5/qed1-ep-structure.png", width: 100%),
    image("pic/ch5/qed1-pion-nucleon.png", width: 100%),
    image("pic/ch5/qed1-alpha-s-pdg.png", width: 100%),
  ),
  caption: [双电子散射、用电磁顶点探测质子结构、$pi^-p arrow pi^0n$的价夸克层次示意，以及各能标处的强耦合测量],
)

电子可以作为自由探针，色荷粒子只能通过其形成的色单态强子或喷注间接观测。第四章的味$"SU"(3)_f$组织$u,d,s$等味态，本章的局域色$"SU"(3)_C$作用在每一种夸克的三个色分量上。

#block(breakable: false)[
  *思考题（单选，2分）*　胶子没有质量，为什么与光子不同，在通常强子实验中只能在强相互作用的有限尺度内起作用？

  A. QCD的渐近自由性 \
  B. QCD的夸克禁闭性 \
  C. QCD的标度性 \
  D. 以上都不是

  *解答*　选B。色禁闭同时约束夸克和携带色荷的胶子。随着距离增大，色场的自相互作用变强，分离的色荷会通过强子化形成色单态。典型强相互作用尺度为飞米量级，束缚可以发生在单个强子中。
]

本章主要参考Halzen和Martin的 _Quarks and Leptons_，并结合Thomson的 _Modern Particle Physics_ 与Bettini的 _Introduction to Elementary Particle Physics_。

== 正负电子对撞机上的强子产生 <qcd-hadron-production>

// QCD1 第6–12页。第五章已用相同的光子交换过程计算截面。
=== $μ$子对的QED基准

正负电子对撞能扫描共振，也能精确测量连续谱。选用末态易于鉴别的$e^-e^+ arrow mu^-mu^+$作为参考，最低阶过程经过一个$s$道虚光子，因此在单光子近似下湮灭投影到$J^(P C)=1^(--)$通道。对费米子与反费米子体系，$P=(-1)^(L+1)$，$C=(-1)^(L+S)$。

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    align: horizon,
    image("pic/ch6/qcd1-muon-pair-diagram.png", width: 92%),
    image("pic/ch6/qcd1-muon-pair-angle.png", width: 92%),
  ),
  caption: [正负电子湮灭为$μ$子对的树图与散射角。图示角与取入射$e^-$动量和出射$mu^+$动量的夹角互补],
)

在质心系中，每束入射粒子的能量为$E$，$s=4 E^2$。在$s ≫ m_e^2,m_mu^2$时，出射与入射三动量模长之比$p_f/p_i approx 1$。令上横线表示对初态自旋取平均、末态自旋求和，则
$
  frac(dif sigma,dif Omega)
  & = 1/(8 pi)^2 1/s p_f/p_i overline(abs(cal(M))^2) \
  & approx 1/(64 pi^2 s) 1/4 sum_"spin" abs(cal(M))^2
$
其中QED树图给出
$
  1/4 sum_"spin" abs(cal(M))^2=(4 pi alpha)^2 (1+cos^2 theta),
  quad
  frac(dif sigma,dif Omega) = alpha^2/(4 s)(1+cos^2 theta)
$
以下可取入射$e^-$与出射$mu^+$的动量夹角$theta$。若改用出射$mu^-$则角度变为$pi-theta$，由$cos^2 theta$给出的非极化结果相同。计算过程见Thomson第6章。

#block(breakable: false)[
  *思考题（主观，2分）*　为什么两个类点粒子的高能散射截面反比于$s$？

  *解答*　自然单位制中，截面的量纲是$["长度"]^2=["能量"]^(-2)$。远离阈值或共振、忽略外线和媒介粒子的质量、固定角度时，$s$是唯一的有量纲尺度，因此树级截面正比于$1/s$。从波动图像看，短程硬散射的典型波长$lambda prop 1/p prop 1/sqrt(s)$，对应面积尺度$lambda^2 prop 1/s$。有限质量、前向奇点和耦合跑动可引入其他尺度或对数。
]

==== 螺旋度与散射角分布

对于无质量极限中的矢量耦合，沿每根费米子线守恒手征。单光子湮灭允许正负电子具有相反螺旋度，在共同束轴上的两个自旋投影因此同向，总自旋投影$m=+1$或$-1$。沿出射$μ$子轴同理得到$m'=+1$或$-1$。虚光子在这里由轻子电流产生沿束轴$m=plus.minus 1$的横向态。两对投影轴相差转角$chi$时，振幅的角依赖由$J=1$的Wigner小$d$矩阵给出。以$e^+$与$mu^+$定义投影轴，$chi=pi-theta$，有
$
  d^1_(1,1)(chi)=d^1_(-1,-1)(chi)=(1+cos chi)/2, \
  d^1_(1,-1)(chi)=d^1_(-1,1)(chi)=(1-cos chi)/2
$
$L,R$分别表示左、右螺旋度，四种允许的组态为$L R arrow L R$、$L R arrow R L$、$R L arrow L R$、$R L arrow R L$。末态组态彼此正交，因此对四个模平方求和，再对初态的四种可能取平均，得到$1+cos^2 theta$。这一高能角依赖适用于经矢量光子耦合的其他类点状自旋$1/2$费米子对。旋转矩阵可参见曾谨言《量子力学（卷II）》第304–314页。

#figure(
  image("pic/ch6/qcd1-helicities.png", width: 62%),
  caption: [正负电子到$μ$子对的四种螺旋度组态],
)

积分$integral dif Omega (1+cos^2 theta)=16 pi/3$得到树级总截面
$
  sigma_(mu mu)=4 pi alpha^2/(3 s)
  approx frac(86.8 "nb",s/(1 "GeV"^2))
$
后一式用低能$alpha approx 1/137$作基准。强子截面$sigma_"had"$指$e^+e^- arrow "hadrons"$的包容总截面。与$μ$子对相比，强子截面在连续区也近似按$1/s$下降，同时存在随可产生夸克味数改变的台阶与离散的共振峰。

// QCD1 第13–14、18–21页。第12、18、26页的同一强子截面图合并。
=== 夸克对产生、强子化与$R$值

远离强子共振时，强子产生可分成两个步骤。首先，$e^-e^+ arrow gamma^* arrow q overline(q)$，产生该味夸克对的树级阈值为$2m_q<sqrt(s)$。随后，夸克和反夸克通过QCD演化及强子化形成可探测的强子，例如带电或中性的$pi$、$K$及$p,overline(p)$。沿每个夸克方向出现一束强子。若代表性强子的横动量约为$0.5$–$1 "GeV"$，用$p approx sqrt(s)/2$估计一个方向上的典型张角
$
  theta_"jet" approx p_T/p approx (2 p_T)/sqrt(s)
$
在$sqrt(s)=30 "GeV"$时约$2 degree$–$4 degree$，呈现为两个窄喷注。有限能量下强子能量并不等于母夸克能量，此处只估计角度尺度。低能时喷注更宽，彼此不易分辨。

#figure(
  grid(
    columns: (0.7fr, 1.3fr),
    gutter: 1em,
    align: horizon,
    image("pic/ch6/qcd1-hadronization.png", width: 100%),
    image("pic/ch6/qcd1-jet-opening.png", width: 100%),
  ),
  caption: [强子化示意、喷注张角与PETRA上JADE探测器的两喷注事例],
)

#figure(
  image("pic/ch6/qcd1-hadron-cross-section.png", width: 94%),
  caption: [不同质心能量下的强子截面。$rho$、$omega$、$phi$、$J slash psi$、$psi'$、$Upsilon$及$Z$在其质量附近形成峰，虚线为$μ$子对树级参照],
)

比较同一$s$处的强子截面和$μ$子对截面，定义
$
  R(s)=sigma(e^+e^- arrow "hadrons")/sigma(e^+e^- arrow mu^+mu^-)
$
设$q_f$是以$e$为单位的夸克电荷，$N_c$是色数，在每个已打开的味阈值上方充分远、忽略质量、共振和$Z$交换时，QED部分给出
$
  R_0=N_c sum_(f "开启") q_f^2
$
若每味只有一种颜色，$u,d,s$的结果为$(2/3)^2+(-1/3)^2+(-1/3)^2=2/3$。ADONE于1969年开始的$1.6$–$3 "GeV"$能区测量中，$R$约在1到3之间，明显高于这一估计。取$N_c=3$后，$u,d,s$区间的预测为$2$。加入$c$后是$10/3$，再加入$b$后是$11/3$。在窄共振和真正的强子产生阈值附近不能把这些平台值当作精确截面。对足够高能的连续谱，实、虚胶子给出包容QCD修正
$
  R(s)=3 sum_(f "开启") q_f^2
  [1+alpha_s(sqrt(s))/pi+O(alpha_s^2)]
$
式中$alpha_s(sqrt(s))$表示重整化尺度选为$sqrt(s)$。修正改变了平台内部的缓慢变化，也与不同味的产生台阶叠加。

#figure(
  grid(
    columns: (1.48fr, 0.52fr),
    gutter: 0.7em,
    align: horizon,
    image("pic/ch6/qcd1-r-ratio.png", width: 100%),
    image("pic/ch6/qcd1-quark-and-muon-diagrams.png", width: 100%),
  ),
  caption: [$R$值的连续谱和阈值台阶，以及作为分子、分母基准的树图],
)

在最低阶下，产生某一味、某一颜色的无质量夸克对有
$
  frac(dif sigma_f,dif Omega) = (q_f^2 alpha^2)/(4s)(1+cos^2 theta)
$
对不可分辨的色态求和时再乘$N_c$。用喷注轴估计夸克方向，实验的归一化角分布与上式的$1+cos^2 theta$一致，支持自旋$1/2$的部分子。

#figure(
  image("pic/ch6/qcd1-two-jet-distribution.png", width: 77%),
  caption: [两喷注事件及相对于束轴角度的归一化分布],
)

// QCD1 第22–25页。
=== 三喷注与胶子自旋

若高能夸克或反夸克在强子化前辐射一个硬胶子，胶子的强子化产物可形成第三个喷注。在$sqrt(s)=30$–$100 "GeV"$的示例中，三喷注比例约为一成，具体比例依赖能量和喷注判据。更多可分辨的硬辐射能产生更多喷注。三个喷注不能逐事例凭外形确定各自的来源。统计分析的一种方法是按质心系能量排序，把最低能喷注当作胶子候选，在其余两喷注的质心系中测量角度$phi$。角分布与矢量胶子的$J^P=1^-$假设相符，可以区分不同自旋假设。

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    align: horizon,
    image("pic/ch6/qcd1-three-jet-event.png", width: 100%),
    image("pic/ch6/qcd1-three-jet-spin.png", width: 100%),
  ),
  caption: [JADE三喷注事例与胶子自旋的角分布检验。右图比较矢量和标量假设],
)

#block(breakable: false)[
  *思考题（多选，2分）*　夸克含有颜色自由度的证据有哪些？

  A. 三喷注事例的发现 \
  B. $Delta^(++)$、$Omega^-$粒子的存在 \
  C. $R$值的测量结果 \
  D. 两喷注的角分布满足$(1+cos^2 theta)$

  *解答*　选B、C。$Delta^(++)$和$Omega^-$分别包含三个同味、自旋平行的价夸克，色波函数提供满足Pauli原理所需的全反对称因子。$R$的连续谱归一化直接检验色重数。三喷注检验硬胶子辐射及胶子自旋，两喷注的角分布检验夸克自旋。
]

因而喷注角分布、三喷注和$R$分别揭示部分子自旋、硬胶子动力学及色重数。完整的QCD结构还要求胶子本身携带色荷，并具有自相互作用。

// QCD1 第15–17、26页。设备照片标注根据原材料中的时间分组整理。
=== 对撞机与测量条件

历史上的电子对撞机包括CERN的LEP、DESY的PETRA、SLAC的SLC、SPEAR和PEP，以及Cornell的CESR（CLEO实验）。在低至中能能区，用于精密研究的平台包括BEPC上的BESIII、SuperKEKB上的Belle II、BINP的VEPP-2000和INFN-LNF的DA$Phi$NE。ADONE同样建于INFN-LNF，属较早一代历史装置。$J slash psi$、$tau$等是粲与轻子精密研究的典型对象。CEPC、FCC-ee、ILC及STCF属于材料中的后续设施设想。

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 0.65em,
    align: horizon,
    image("pic/ch6/qcd1-history-colliders.jpg", width: 100%),
    image("pic/ch6/qcd1-recent-colliders.jpg", width: 100%),
  ),
  caption: [对撞机和探测装置的历史照片。右图同列ADONE与DA$Phi$NE，左图CESR对应实验为CLEO],
)
#figure(
  image("pic/ch6/qcd1-proposed-colliders.jpg", width: 72%),
  caption: [CEPC、ILC、FCC-ee与STCF的方案示意],
)

正负电子的初态明确，单光子湮灭时的选择规则清楚。对心碰撞的束流能量可用于产生新的末态，实验可通过扫描束流能量测量共振。末态无靶碎片和入射强子残余，便于重建高能喷注。环形机器的同步辐射损失随能量急剧增加，可用亮度和能量范围受机器条件制约。经电磁和电弱耦合制备的初态对部分量子数和衰变道有选择性。若要连续改变用于探查强子内部的动量转移，并分别测量其对多个运动学变量的依赖，散射实验提供另一类测量。

== 散射实验 <qcd-elastic>

// QCD1 第27–29页。
=== 用散射分辨核子结构

散射探针通过与靶粒子的已知耦合揭示靶的内部结构。Rutherford实验用非相对论$alpha$粒子作为探针，证明原子的正电荷集中于一个小核。电子和中微子是类点探针，前者通过电磁相互作用探测核子的电荷与磁化分布，后者通过弱相互作用探测核子的弱流。提高可达四动量转移$Q$，空间分辨长度可缩小到$hbar c/Q$量级。此处$Q$按能量单位计，若把通常波长用作尺度，也可写成$h c/Q$。

1950年代，Robert Hofstadter（1915–1990）在Stanford的Mark III电子直线加速器上用电子弹性散射证明核子有可分辨的电磁结构，并于1961年获得Nobel物理学奖。实测截面偏离点靶计算的程度可用形状因子描述。随后SLAC的深度非弹性实验发现核子内部的点状散射中心，为部分子与夸克模型提供证据。#link("https://www.nobelprize.org/uploads/2018/06/hofstadter-lecture.pdf")[Hofstadter，1961年Nobel演讲]。

#figure(image("pic/ch6/qcd1-hofstadter.png", width: 92%), caption: [早期电子弹性散射数据与不同模型曲线，右为Hofstadter])
#figure(image("pic/ch6/qcd1-resolution.png", width: 86%), caption: [提高动量转移逐步分辨点状质子、有限电磁结构、组分夸克和部分子动力学。Thomson第7.1节])

分辨长度远大于质子半径时，电子主要感受到质子的总电荷。达到质子尺寸时，须考虑电荷与磁化分布。进一步提高动量转移并给予足够能量，靶质子会被激发或碎裂。深度非弹性散射中的核子需要用价夸克、海夸克和胶子的动力学体系描述。

// QCD1 第30–32页。Bettini，第1.7节。
=== 弹性散射运动学

在实验室系中，入射、出射电子四动量分别为$p=(E,bold(p))$和$p'=(E',bold(p)')$，电子质量为$m$。质量为$M$的靶粒子最初静止，$P=(M,bold(0))$，反冲四动量为$P'=(E_r,bold(p)_r)$。实验室系电子散射角$theta$是$bold(p)$与$bold(p)'$的夹角。运动学关系与粒子自旋无关。

#figure(image("pic/ch6/qcd1-elastic-kinematics.png", width: 55%), caption: [实验室系电子散射与靶反冲的动量关系])

对$p+P=p'+P'$两边平方，代入$p^2=p'^2=m^2$与$P^2=P'^2=M^2$，得到
$
  p dot.op P=p' dot.op P'=E'E_r - bold(p)' dot.op bold(p)_r=E M
$
由$E_r=E+M-E'$和$bold(p)_r=bold(p)-bold(p)'$，即
$
  E M
  & = E'(E+M-E')-bold(p)' dot.op (bold(p)-bold(p)') \
  & = E E'+E'M-abs(bold(p)) abs(bold(p)')cos theta-m^2
$
设$q=p-p'=P'-P$，$nu=E-E'$，则四动量转移平方的正值为
$
  Q^2 = -q^2
  & = 2(E E'-abs(bold(p)) abs(bold(p)')cos theta-m^2) \
  & = 2M(E-E')=2M nu
$
当$m$对运动学可忽略时，$abs(bold(p)) approx E$，$abs(bold(p)') approx E'$，从而
$
  E'= frac(E,1+(E/M)(1-cos theta))
    = frac(E,1+(2 E/M)sin^2(theta/2)), \
  Q^2 approx 4 E E' sin^2(theta/2)
$
Bjorken变量$x=Q^2/(2 P dot.op q)=Q^2/(2M nu)$在弹性散射中等于1。高能部分子模型中，虚光子击中动量近似为$x P$的部分子。取击中前后部分子在壳，即得$Q^2=2(x P) dot.op q$，因此$x$可解释为纵向动量份额。$x M$在实验室公式中可作运动学助记，部分子的静质量不取这个值。

// QCD1 第33–35页。
=== 静电势的Born散射与形状因子

令靶核产生的静电势为$phi(bold(r))$，入射粒子的带符号电荷为$q_e$，三动量转移$bold(q)=bold(p)-bold(p)'$。在Born近似下，用平面波写出势能矩阵元
$
  bra(psi_f) q_e phi(bold(r)) ket(psi_i)
  prop q_e integral e^(i bold(q) dot.op bold(r)) phi(bold(r)) dif^3 r
$
暂用SI形式的Poisson方程$nabla^2 phi=-rho/epsilon_0$。由于$nabla^2 e^(i bold(q) dot.op bold(r))=-abs(bold(q))^2 e^(i bold(q) dot.op bold(r))$，在边界项消失时Green恒等式给出
$
  integral phi nabla^2 e^(i bold(q) dot.op bold(r)) dif^3 r
    &= integral e^(i bold(q) dot.op bold(r)) nabla^2 phi dif^3 r, \
  cal(M)_phi & prop frac(q_e,epsilon_0 abs(bold(q))^2)
    integral e^(i bold(q) dot.op bold(r)) rho(bold(r)) dif^3 r
$
对于总电荷$Z e$，令$f=rho/(Z e)$，电荷形状因子为
$
  F(bold(q))=integral f(bold(r))e^(i bold(q) dot.op bold(r)) dif^3 r,
  quad integral f(bold(r)) dif^3 r=1
$
若忽略自旋、靶磁矩与反冲，记$q_e=z e$，在$hbar=c=1$下截面为
$
  frac(dif sigma,dif Omega)
  & = frac(q_e^2 E'^2,(2pi)^2 epsilon_0^2 abs(bold(q))^4)
      abs(integral rho(bold(r)) e^(i bold(q) dot.op bold(r)) dif^3 r)^2 \
  & = frac(4 z^2 Z^2 alpha^2 E'^2,abs(bold(q))^4) abs(F(bold(q)))^2
$
第二行使用$alpha=e^2/(4 pi epsilon_0)$。$E'$是末态总能量，非相对论极限中取$E' approx m$。点电荷在原点的密度为$Z e delta^3(bold(r))$，故$F=1$。有限尺寸密度可积时，$abs(bold(q)) arrow infinity$时$F arrow 0$。尺寸越大，形状因子通常越快下降，边界较锐利的密度还可形成衍射零点与振荡。

#figure(image("pic/ch6/qcd1-charge-density-models.png", width: 96%), caption: [点状、指数、Gaussian、均匀球及Fermi型电荷密度对应的形状因子示意])

// QCD1 第36–41页。Halzen和Martin，第6.8节。
=== Rutherford、Mott与反冲修正

*Rutherford基准。* 几MeV的$alpha$粒子可用非相对论近似，点靶取为固定，入射、出射的动量模长同为$p$，$abs(bold(q))=2p sin(theta/2)$。令$E_k=p^2/(2m)$，在Born公式中取$E' approx m$，得到
$
  lr((frac(dif sigma,dif Omega)))_"Rutherford"
    = frac(z^2 Z^2 alpha^2,16 E_k^2 sin^4(theta/2))
$
方位对称时对$phi$积分，并用$sin^2(theta/2)=(1-cos theta)/2$，得到
$
  frac(dif sigma,dif cos theta)
    =frac(pi z^2 Z^2 alpha^2,8 E_k^2 sin^4(theta/2))
    =frac(pi z^2 Z^2 alpha^2,2 E_k^2(1-cos theta)^2)
$
$theta=0$处的发散来自无屏蔽的长程Coulomb势。原子电子对核电荷的屏蔽限制了极小角散射，实验也只有有限的角接受度。长波长下靶近似为点状，主要贡献来自电荷，磁和自旋–自旋效应可以忽略。

#figure(image("pic/ch6/qcd1-momentum-transfer.png", width: 53%), caption: [固定靶弹性散射的动量转移三角形])

*Mott截面。* 对相对论电子与无限重的点状核，电子自旋导致相对于同一运动学下无自旋Coulomb结果的因子$cos^2(theta/2)$，
$
  lr((frac(dif sigma,dif Omega)))_("Mott", "静态")
    =frac(Z^2 alpha^2,4 E^2 sin^4(theta/2)) cos^2(theta/2)
$
$m_e ≪ E ≪ M$时可以同时采用相对论电子与静态靶近似。电子自旋效应在大角度尤为重要，Mott截面在此极限中于$theta=180 degree$处为零。

*靶的反冲和磁项。* 有限靶质量使$E'<E$。对$Q^2 ≪ 1/R_"靶"^2$且$Q^2 ≪ M^2$的靶，可忽略其电磁尺寸与磁项，保留反冲的点靶基准为$(E'/E)(frac(dif sigma,dif Omega))_("Mott","静态")$。对点状、自旋$1/2$、单位电荷的靶，完整单光子交换还包含靶的自旋贡献
$
  lr((frac(dif sigma,dif Omega)))_"lab" =
    frac(alpha^2,4E^2 sin^4(theta/2)) frac(E',E)
    [cos^2(theta/2)+frac(Q^2,2M^2)sin^2(theta/2)]
$
下文的$(frac(dif sigma,dif Omega))_"Mott"$定义为已包含$E'/E$的点状Coulomb基准。

#block(breakable: false)[
  *思考题（多选，2分）*　反冲修正的点电荷Mott基准适用时，需要哪些条件？

  A. 靶粒子静止 \
  B. 靶粒子可视为点粒子 \
  C. 入射粒子自旋为$1/2$ \
  D. $tau=Q^2/(4M_"靶"^2) ≪ 1$

  *解答*　按题设选A、B、C、D。A指定实验室系，B、D分别用于忽略靶的电磁尺寸和磁项，C满足Mott计算中的入射电子自旋条件。上式的完整点状靶截面保留了非零的$tau$项。
]

// QCD1 第42–46页。Halzen和Martin，第6.8节。
=== 核子的电磁形状因子

令入射、出射电子动量为$k,k'$，核子动量为$p,p'$，内部光子动量$q=k-k'=p'-p$。含电荷因子的两个流以及核子顶点为
$
  j^mu(x) & = -e overline(u)(k') gamma^mu u(k)e^(i(k'-k) dot.op x), \
  J^mu(x) & = e overline(u)(p') Gamma^mu(q) u(p)e^(i(p'-p) dot.op x), \
  Gamma^mu(q) & = F_1(Q^2) gamma^mu
      +i sigma^(mu nu) q_nu/(2M) kappa F_2(Q^2)
$
$F_1,F_2$分别是Dirac和Pauli形状因子。将反常磁矩$kappa$提出Pauli项后，$F_2(0)=1$。用核磁子为单位，质子有$F_1^p(0)=1$、$mu_p approx 2.7928$，故$kappa_p=mu_p-1 approx 1.7928$。中子有$F_1^n(0)=0$、$kappa_n=mu_n approx -1.913$。若将$kappa$吸收到$F_2$里，则相应约定下$F_2(0)=kappa$。

// 第42页把 κ_p 写成了 μ_p=2.7928，依顶点定义应为 μ_p−1。
#figure(
  grid(
    columns: (0.6fr,1fr), gutter: 0.8em, align: horizon,
    image("pic/ch6/qcd1-nucleon-vertex.png", width: 92%),
    image("pic/ch6/qcd1-charge-magnetic-picture.png", width: 80%),
  ),
  caption: [单光子交换下的核子电磁顶点与电子受散射示意],
)

自旋求和给出实验室系的Rosenbluth公式
$
  lr((frac(dif sigma,dif Omega)))_"lab"
    &= frac(alpha^2,4E^2 sin^4(theta/2)) frac(E',E) \
    &quad times [(F_1^2+tau kappa^2 F_2^2)cos^2(theta/2)
       +2tau(F_1+kappa F_2)^2 sin^2(theta/2)]
$
令电、磁Sachs形状因子$G_E=F_1-tau kappa F_2$、$G_M=F_1+kappa F_2$，其中$tau=Q^2/(4M^2)$。质子的零点值为$G_E^p(0)=1$、$G_M^p(0)=mu_p$。由$F_1^2+tau kappa^2F_2^2=(G_E^2+tau G_M^2)/(1+tau)$，有
$
  frac(dif sigma,dif Omega)
   = lr((frac(dif sigma,dif Omega)))_"Mott"
       frac(G_E^2+(tau/epsilon)G_M^2,1+tau), \
  epsilon=[1+2(1+tau)tan^2(theta/2)]^(-1)
$
虚光子极化参数$epsilon in [0,1]$调节纵向与横向响应权重。用运动学因子定义约化截面
$
  sigma_R(Q^2,epsilon) =
    frac(epsilon(1+tau), lr((frac(dif sigma,dif Omega)))_"Mott")
    frac(dif sigma,dif Omega)
    =epsilon G_E^2+tau G_M^2
$
*Rosenbluth分离*固定$Q^2$，调节$(E,E',theta)$以改变$epsilon$。由$sigma_R$对$epsilon$的直线斜率求$G_E^2$，由截距求$tau G_M^2$。

#figure(
  grid(
    columns: (1.05fr,0.75fr), gutter: 1em, align: horizon,
    image("pic/ch6/qcd1-rosenbluth-plot.png", width: 82%),
    image("pic/ch6/qcd1-rosenbluth-portrait.png", width: 72%),
  ),
  caption: [不同$Q^2$下约化截面的线性分离示意及Marshall N. Rosenbluth（1927–2003）],
)

还可用纵向极化电子束，测量反冲质子的横向极化$P_t$和纵向极化$P_l$。极化方向定义在散射面内，并以反冲质子动量为纵轴。单光子交换近似给出
$
  G_E^p/G_M^p=-P_t/P_l frac(E+E',2M)tan(theta/2)
$
极化转移可在较大$Q^2$下灵敏地测量比值。较小$Q^2$时，$G_E^p approx G_M^p/mu_p$可作近似，二者斜率仍可不同。

在Breit系中$q^0=0$，$Q^2=abs(bold(q))^2$。用静态密度图像，记归一的球对称电荷或磁化密度为$rho_X(bold(r))$（$X=E,M$），低$Q^2$展开为
$
  G_X^p(Q^2)/G_X^p(0)
    & = integral rho_X(bold(r)) e^(i bold(q) dot.op bold(r)) dif^3 r \
    & = 1 - Q^2/6 chevron.l r_X^2 chevron.r+O(Q^4)
$
奇次项由球对称性消失，二阶项用$chevron.l(bold(q) dot.op bold(r))^2 chevron.r=Q^2 chevron.l r^2 chevron.r/3$。因此
$
  chevron.l r_E^2 chevron.r & = -6 lr(frac(dif G_E^p,dif Q^2) |)_(Q^2=0), \
  chevron.l r_M^2 chevron.r & = -6/mu_p lr(frac(dif G_M^p,dif Q^2) |)_(Q^2=0)
$
对于单位积分的静态密度，均方半径可写成$4 pi integral_0^infinity r^4 rho_X(r) dif r$。密度图像涉及参考系和相对论解释的限制，半径的零点斜率定义可以直接用于分析。

==== 偶极形状因子

常用的质子经验基准为偶极形式
$
  G_D(Q^2)=1/(1+Q^2/Lambda_D^2)^2, quad Lambda_D^2=0.71 "GeV"^2
$
在一定的动量转移范围内，$G_E^p approx G_D$、$G_M^p approx mu_p G_D$。精密结果尤其在较大$Q^2$处有可测偏离。

#figure(image("pic/ch6/qcd1-dipole-data.png", width: 86%), caption: [质子电、磁形状因子的测量值与偶极曲线。图中分别给出低$Q^2$及较高$Q^2$数据])

#block(breakable: false)[
  *思考题（主观，10分）*　为什么核子的电磁形状因子可以近似使用偶极形式？

  *解答*　偶极函数是指数型密度的三维Fourier变换。取单位积分的$rho(r)=Lambda_D^3/(8 pi)e^(-Lambda_D r)$，则
  $
    F(Q) & =4pi integral_0^infinity r^2 rho(r) sin(Q r)/(Q r) dif r \
         & = Lambda_D^4/(Lambda_D^2+Q^2)^2
  $
  该形式给出$chevron.l r^2 chevron.r_D=12/Lambda_D^2$。偶极式提供了比较核子密度与实测形状因子的基准。
]

// QCD1 第47页。
==== 精密弹性散射与双光子交换

SLAC、Mainz与Jefferson Lab等使用高精度谱仪测量质子电磁形状因子。较高$Q^2$时截面很小，统计误差增大。$Q^2$达$1 "GeV"^2$及以上时，双光子交换是比较Rosenbluth分离和极化转移结果时的重要修正。极低$Q^2$处，小角本底、靠近束流的接受度与归一化精度是测量的主要难点。#link("https://arxiv.org/abs/1707.09063")[Ye、Arrington、Hill与Lee，Phys. Lett. B 777, 8–15 (2018)]。

#figure(
  grid(
    columns: (1fr,0.85fr), gutter: 0.8em, align: horizon,
    image("pic/ch6/qcd1-spectrometers.png", width: 100%),
    image("pic/ch6/qcd1-two-photon.png", width: 100%),
  ),
  caption: [SLAC、Mainz与Jefferson Lab的高精度谱仪及双光子交换示意],
)
#figure(
  grid(
    columns: (1.65fr,1fr), gutter: 0.75em, align: horizon,
    image("pic/ch6/qcd1-proton-form-factors.png", width: 100%),
    image("pic/ch6/qcd1-mainz-low-q2.png", width: 100%),
  ),
  caption: [质子电、磁形状因子除以偶极基准后的整体拟合，以及Mainz低$Q^2$数据（Phys. Rev. C 93, 065207 (2016)）],
)

// QCD1 第48–51页。
=== 质子电荷半径之谜

氢样原子光谱的有限质子尺寸效应主要影响$S$态。分散的电荷减弱原点附近的吸引势，使能级产生最低阶偏移
$
  Delta E_"FS"=frac(2(Z alpha)^4,3 n^3) m_r^3 r_p^2 delta_(ell,0),
  quad m_r=frac(m_l M,m_l+M)
$
$m_r$为轻子与质子的约化质量。替换电子为负$μ$子后，轨道缩小，有限尺寸效应按$m_r^3$放大。同一有限尺寸项在$μ$子氢与普通氢中的比约为$6.4 times 10^6$。比较总Lamb位移时，还须包括辐射、反冲等各项修正。

2010年，$μ$子氢Lamb位移给出$r_p=0.84184(67) "fm"$，小于当时采用的CODATA值$0.8768(69) "fm"$。普通氢的后续测量具有不同中心值。2019年Bezginov等直接测量普通氢的$n=2$ Lamb位移，得到$0.833(10) "fm"$，支持较小半径。#link("https://doi.org/10.1038/nature09250")[Pohl等，Nature 466, 213–216 (2010)]。#link("https://doi.org/10.1126/science.aau7807")[Bezginov等，Science 365, 1007–1012 (2019)]。

// 第48页“光谱位移×1000倍”未指定能移项，有限尺寸项按同一跃迁的 m_r^3 标度计算。
#figure(
  grid(
    columns: (0.8fr,1.2fr), gutter: 0.7em, align: horizon,
    image("pic/ch6/qcd1-hydrogen-splitting.png", width: 100%),
    image("pic/ch6/qcd1-radius-spectroscopy.png", width: 100%),
  ),
  caption: [氢原子能级、Lamb位移与不同光谱结果对质子电荷半径的约束],
)

==== Jefferson Lab的PRad测量

PRad使用无窗氢气靶、混合电磁量能器HyCal与GEM径迹探测器，在同一装置中同时测量$e p$弹性散射与$e e$的Møller散射。无窗靶减少窗口材料带来的本底，极小角散射使动量转移低至$Q^2 approx 2 times 10^(-4) "GeV"^2$，从而贴近斜率定义所需的零点。

#figure(
  grid(
    columns: (1fr,1fr), gutter: 0.75em, align: horizon,
    image("pic/ch6/qcd1-prad-overview.jpg", width: 100%),
    image("pic/ch6/qcd1-prad-detector.jpg", width: 100%),
  ),
  caption: [PRad装置、电子束与无窗氢气靶示意。真空室下游配置GEM与HyCal],
)

记$N_X,f_X,epsilon_X$依次为过程$X$的净事例数、接受度因子（含角度分箱的立体角）和探测效率。对应的$e p$及$e e$散射角箱有
$
  chevron.l frac(dif sigma,dif Omega) chevron.r_(e p)(theta_i)
    &= frac(N_(e p)(theta_i), L f_(e p)(theta_i)epsilon_(e p)(theta_i)), \
  chevron.l frac(dif sigma,dif Omega) chevron.r_(e e)(theta_j)
    &= frac(N_(e e)(theta_j), L f_(e e)(theta_j)epsilon_(e e)(theta_j))
$
$L$是共同的积分亮度。含辐射修正的QED计算能确定$e e$截面，利用事例率之比消去$L$，
$
  chevron.l frac(dif sigma,dif Omega) chevron.r_(e p)
    =N_(e p)/N_(e e) frac(f_(e e)epsilon_(e e),f_(e p)epsilon_(e p))
      chevron.l frac(dif sigma,dif Omega) chevron.r_(e e)
$
各量仍取各自的散射角箱。低$Q^2$下$G_M^p$项受到$tau$抑制，因此可重点拟合电形状因子。PRad在归一化因子之外使用一阶有理形式
$
  f(Q^2)=(1+p_1 Q^2)/(1+p_2 Q^2), \
  r_p = sqrt(-6 lr(frac(dif G_E^p,dif Q^2) |)_(Q^2=0))
      =sqrt(6(p_2-p_1))
$
最后一个等号用于已归一化的拟合。计算数值时需从$"GeV"^(-1)$乘$hbar c$换算到fm。2019年的结果为$r_p=0.831 plus.minus 0.007_"统计" plus.minus 0.012_"系统" "fm"$。#link("https://doi.org/10.1038/s41586-019-1721-2")[Xiong等，Nature 575, 147–150 (2019)]。

#figure(
  grid(
    columns: (1fr,1fr), gutter: 0.7em, align: horizon,
    image("pic/ch6/qcd1-prad-cuts-and-fit.png", width: 100%),
    image("pic/ch6/qcd1-prad-shape-fit.png", width: 100%),
  ),
  caption: [PRad用散射角与簇射能量区分$e p$和$e e$（左），并拟合低$Q^2$电形状因子（右）],
)
#figure(
  image("pic/ch6/qcd1-radius-comparison.png", width: 66%),
  caption: [PRad测得的质子电荷半径与不同方法的历史结果。图内Nature的实际页码为147–150],
)

// QCD1 第52页。
=== 中子的电磁形状因子

自由中子寿命约15分钟，难以制备像氢靶那样的自由中子靶。中子的净电荷为零，内部夸克的电荷和磁化分布仍产生$G_E^n(Q^2)$与$G_M^n(Q^2)$。传统方法从电子–氘准弹性散射中分离中子贡献，需结合$e p$数据校准质子背景，并修正束缚、Fermi运动与末态相互作用。Ye等的2018年世界数据拟合给出了带不确定度的核子电磁形状因子。

一种不同的方法利用质量数$A=3$的镜像核$attach("H",tl:3)$与$attach("He",tl:3)$。两核的质子和中子数互换，准弹性截面比中许多核效应可以抵消。2024年的测量在$0.6<Q^2<2.9 "GeV"^2$提取了中子的磁形状因子。#link("https://doi.org/10.1103/PhysRevLett.132.162501")[Santiesteban等，Phys. Rev. Lett. 132, 162501 (2024)]。

#figure(
  grid(
    columns: (1.35fr,0.8fr), gutter: 1em, align: horizon,
    image("pic/ch6/qcd1-neutron-form-factors.png", width: 100%),
    image("pic/ch6/qcd1-neutron-mirror-nuclei.png", width: 100%),
  ),
  caption: [中子电、磁形状因子的世界数据拟合与$A=3$镜像核测得的磁形状因子，按偶极基准或相应磁矩归一化],
)

// QCD2 第1–36页。第1、36页重复目录合并到本章标题。
== 核子结构

=== 电子散射装置与测量方式

// QCD2第2–8页。第2页回顾Rutherford、Mott、弹性形状因子与半径。
弹性散射始终留下同一个完整的核子。截面对点靶给出Rutherford或Mott基线，质子自身的延展结构体现在形状因子$G_E$、$G_M$，其电荷半径平方由$-6 dd(G_E)/dd(Q^2)$在$Q^2=0$处给出。提高能量转移后，可以先激发核子共振，再产生多粒子末态。对于核靶，还能依次看到核激发、准弹性峰、核子共振和深度非弹性区域。入射能量和散射角的取值决定实验能覆盖哪些区域。

#figure(image("pic/ch6/qcd2-regions.png", width: 78%), caption: [电子与核子、原子核散射时的弹性峰、共振区、准弹性峰和深度非弹性区。横轴为能量转移$nu$。])

1960年代，Stanford的SLAC建成约$20 "GeV"$电子直线加速器。Friedman、Kendall与Taylor等用末端实验站的$8 "GeV"$、$20 "GeV"$主谱仪研究质子和束缚中子，也有$1.6 "GeV"$谱仪。氢靶和氘靶配合角度、动量可调的谱仪，可在同一套实验中比较弹性、共振和深度非弹性过程。

#figure(grid(columns: (0.70fr, 1fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-slac-campus.jpg", width: 100%),
  image("pic/ch6/qcd2-slac-spectrometers.jpg", width: 100%),
), caption: [SLAC俯瞰、固定靶实验站及谱仪布局。])

按末态重建的信息，可以采用三种测量方式。

- *单举*（inclusive）$e^- p -> e^- X$只测量散射电子，在已知束流能量下由其能量和角度确定运动学变量，对强子末态$X$求和。
- *半单举*（semi-inclusive，SIDIS）$e p -> e' h X$还探测一个或若干带有特定能量、动量和粒子鉴别信息的强子$h$，如$p, pi, K$。沿撞出部分子方向的高动量强子常来自该部分子的碎裂，其余核碎片和未观测粒子记入$X$。
- *独举*（exclusive，也称全举）固定末态粒子种类并完整重建其运动学，可用缺失质量或其他运动学约束确认未被直接探测的反冲粒子。

入射电子和靶核子可以分别极化。比较不同极化构型的截面可提取核子的自旋结构。

#figure(image("pic/ch6/qcd2-sidis.png", width: 56%), caption: [电子打出部分子后产生被标记的末态强子，核碎片归入未观测的$X$。])

DESY的HERA电子–质子对撞机由H1、ZEUS两套探测器取数，运行至2007年。代表性的束流能量为电子约$30 "GeV"$、质子约$800 "GeV"$，实际能量随运行阶段变化。这种对撞覆盖宽广的$Q^2$范围，所示早期实例为$2.7 "GeV"^2 < Q^2 < 3 times 10^4 "GeV"^2$。位于美国Virginia州Newport News的Jefferson Lab由美国能源部资助，从1990年代开始运行，以高亮度固定靶电子散射测量核子和原子核结构。电子–离子对撞机方案包括Brookhaven的EIC及其ePIC实验，以及Huizhou的EicC方案，目标是拓展极化与三维成像测量。

#figure(grid(columns: (1fr, 1fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-hera-campus.jpg", width: 100%),
  image("pic/ch6/qcd2-hera-experiments.jpg", width: 100%),
), caption: [HERA设施与两座实验探测器。])
#figure(image("pic/ch6/qcd2-jlab.jpg", width: 67%), caption: [Jefferson Lab的位置和加速器设施。])
#figure(grid(columns: (1.12fr, 0.88fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-eic.jpg", width: 100%),
  image("pic/ch6/qcd2-eicc.jpg", width: 100%),
), caption: [Brookhaven的EIC/ePIC和Huizhou的EicC示意。])

=== 非弹性运动学与共振区

// QCD2第9–12页。
记入、出射电子的四动量为$k$、$k'$，靶质子四动量为$P$，质量为$M$。令$q=k-k'$为虚光子四动量。在靶静止系，
$
  P=(M, bold(0)), quad q=(E-E', bold(q)), quad
  nu = (P dot.op q)/M = E-E' .
$
用度规$(+,-,-,-)$定义
$
  Q^2 &equiv -q^2 = 2(k dot.op k'-m_e^2)
        approx 2 E E' (1-cos theta) = 4 E E' sin^2(theta/2), \
  x &equiv Q^2/(2 P dot.op q) = Q^2/(2 M nu) .
$
$nu$在靶静止系是能量损失，$x$是Bjorken变量。入射能量、出射能量与偏转角决定它们。固定束流与靶后可选$(Q^2,nu)$或$(Q^2,x)$为两项独立的Lorentz不变量。未观测强子系统的总四动量为$P_X=P+q$，其不变质量平方为
$
  W^2 =(P+q)^2 &= M^2+2 P dot.op q-Q^2 \
               &= M^2 + 2 M nu-Q^2 = M^2+Q^2(1/x-1).
$
自由核子弹性散射$W=M$、$x=1$，非弹性产生的强子系统$W>M$、$0<x<1$。$W$是强子系统质心系总能量。实验室系中的强子系统总能量为$M+nu$。

#figure(grid(columns: (1fr, 1fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-transfer.png", width: 100%),
  image("pic/ch6/qcd2-inclusive-mass.png", width: 59%),
), caption: [非弹性单光子交换运动学与末态强子系统不变质量。])

随$W$增加可以越过介子产生阈值，并激发$Delta(1232)$、$N(1440)$、$N(1520)$等核子共振。电磁探针可以引起夸克自旋翻转或轨道激发，激发态再衰变至多个强子。选择$Q^2 > 1 "GeV"^2$、$W^2 > 4 "GeV"^2$并限制$x$，可以在许多分析中减少低能共振的影响。这些切选随实验和精度目标而定。

#figure(grid(columns: (1.1fr, 0.9fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-nucleon-resonances-table.png", width: 100%),
  image("pic/ch6/qcd2-nucleon-resonances-peaks.png", width: 100%),
), caption: [核子共振的历史参数表及不同入射能量下测得的$W$谱。])
#figure(image("pic/ch6/qcd2-dis-w-scan.png", width: 62%), caption: [不同$Q^2$下的$W^2$分布。低$W^2$的共振峰与较高$W^2$的连续区可用切选区分。])

=== 强子张量、结构函数与Bjorken标度

// QCD2第13–20页。Halzen & Martin, Quarks and Leptons, Ch. 8。
在单光子交换近似下，只测量出射电子的双微分截面正比于轻子张量$L_e^(mu nu)$和包含质子内部信息的强子张量$W_(mu nu)$的收缩。一种归一化为
$
  upright(d)^2(sigma)/(dd(E') dd(Omega))
    = (alpha^2 E')/(Q^4 E) L_e^(mu nu) W_(mu nu).
$
对未极化的靶，用电磁流守恒$q_mu W^(mu nu)=0$和Lorentz协变性可将$W^(mu nu)$写成两个标量函数。设$tilde(P)^mu=P^mu-(P dot.op q)/q^2 q^mu$，则
$
  W^(mu nu) =
    W_1(nu,Q^2) (-eta^(mu nu)+q^mu q^nu/q^2)
    + W_2(nu,Q^2) (tilde(P)^mu tilde(P)^nu)/M^2 .
$
收缩轻子张量后，靶静止系的截面为
$
  upright(d)^2(sigma)/(dd(E') dd(Omega)) =
  alpha^2/(4 E^2 sin^4(theta/2))
    [ W_2 cos^2(theta/2)+2 W_1 sin^2(theta/2) ].
$
作为比较，弹性散射在能量转移$nu=Q^2/(2 M)$处给出
$
  dd(sigma_"el")/dd(Omega) &=
  alpha^2/(4 E^2 sin^4(theta/2)) E'/E
     [ (G_E^2+tau G_M^2)/(1+tau) cos^2(theta/2)
             +2 tau G_M^2 sin^2(theta/2) ], \
  tau&=Q^2/(4 M^2).
$
较小的$theta$使$W_1$项受到运动学抑制，可用
$upright(d)^2(sigma)/(dd(Omega)dd(E')) approx (dd(sigma)/dd(Omega))_"point" W_2$
估计$W_2$。在固定$(Q^2,nu)$时用不同入射能量、角度改变$W_1$、$W_2$前的权重，便可像Rosenbluth分离形状因子那样分离二者。固定$W$扫描$Q^2$时，弹性形状因子的贡献快速下降，而深度非弹性区的截面相对于点状截面的比值下降缓慢。固定$x approx 0.3$时也看到$nu W_2$随$Q^2$近似平坦。这些都是点状散射中心的证据。

#figure(grid(columns: (0.7fr, 1.3fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-hadronic-tensor.png", width: 85%),
  image("pic/ch6/qcd2-slac-scaling-03.png", width: 100%),
), caption: [强子张量描述虚光子与质子的耦合。右图为$x tilde.op 0.3$的数据。])
#figure(image("pic/ch6/qcd2-friedman-elastic-inelastic.png", width: 53%), caption: [固定$W=2,3,3.5 "GeV"$时扫描$Q^2$，对比非弹性与弹性的点状截面归一化结果。Friedman，Rev. Mod. Phys. 63, 615 (1991)。])

为区域比较引入无量纲结构函数
$
  F_1(x,Q^2)=M W_1(nu,Q^2), quad
  F_2(x,Q^2)=nu W_2(nu,Q^2), quad omega=1/x.
$
令入射点状自旋$1/2$部分子的近似四动量为$xi P$，单位电荷的点状弹性结果可用
$
  2m W_1^"point" = Q^2/(2m nu) delta(1-Q^2/(2m nu)), quad
  nu W_2^"point" = delta(1-Q^2/(2m nu))
$
表示，其中$m$为点靶的质量。按共线点状模型重写为核子的运动学变量，一种写法为
$
 F_1(omega)=1/(2 xi^2 omega) delta(1-1/(xi omega)), quad
 F_2(omega)=delta(1-1/(xi omega)).
$
分布中的$delta$函数来自击中部分子的末态在壳条件。确实，在忽略靶质量和部分子虚度的近似下，$(xi P+q)^2 approx 2 xi P dot.op q-Q^2=0$，所以$xi=x=1/omega$。代入系数即得自旋$1/2$点状部分子的Callan–Gross关系$F_2=2x F_1$。

DIS截面中的两项变为$(F_2/nu) cos^2(theta/2)$和$(2F_1/M) sin^2(theta/2)$。此处的$F_1,F_2$是依赖$x,Q^2$的结构函数，编码核子中部分子的纵向动量分布。弹性顶点中同名的Dirac、Pauli形状因子只依赖动量转移，它们与$G_E,G_M$共同描述核子的电磁响应。

在$Q^2$和$nu$很大而$x$固定的Bjorken极限，领头阶给出$F_1(x,Q^2) approx F_1(x)$、$F_2(x,Q^2) approx F_2(x)$。Bjorken在1968年前后预言标度性，SLAC–MIT的数据支持这一近似。HERA及其他实验在中等$x$看到近似平坦的$F_2$，小$x$则有显著的标度破坏。Friedman、Kendall与Taylor因电子在质子和束缚中子上的DIS开创性研究获1990年Nobel物理学奖，这些研究对夸克模型的发展具有重要意义。

#figure(grid(columns: (1fr, 0.55fr, 0.95fr), gutter: 0.8em, align: horizon,
  image("pic/ch6/qcd2-slac-mit-025.png", width: 100%),
  image("pic/ch6/qcd2-bjorken.png", width: 100%),
  image("pic/ch6/qcd2-nobel.png", width: 100%),
), caption: [SLAC–MIT在$x=0.25$的标度检验、James Bjorken与1990年Nobel物理学奖得主。])
#figure(image("pic/ch6/qcd2-hera-scaling.png", width: 87%), caption: [HERA与其他DIS实验的$F_2$数据。不同$x$组为比较斜率而做了纵向平移或缩放。])

=== 部分子模型和分布函数

// QCD2第21–26页。
Feynman称核子内部的硬散射中心为*部分子*。高$Q^2$虚光子能分辨质子内部，硬散射的短时过程可以近似为电子与单个自由点状部分子的弹性碰撞。取质子沿纵向以极高动量运动的参考系，部分子近似共线，记其纵向光锥动量份额为$x=k^+/P^+$。在忽略横动量和质量项的图示中，可将部分子四动量写成$x P$、旁观者总四动量写成$(1-x)P$。若把这一比例也用于完整四动量，形式上有$(x P)^2=x^2 M^2$；物理部分子质量仍由场论定义，实际共线近似只保持主导的光锥分量。

在给定分辨尺度下，$f_i(x)dd(x)$可作朴素概率解释，表示在$x$至$x+dd(x)$内找到类型$i$部分子的数密度。$f_i(x)=dd(P_i)/dd(x)$就是一维部分子分布函数（PDF）。夸克PDF记为$q$，反夸克记为$overline(q)$，胶子记为$g$。微扰计算中这些分布依赖分解尺度和因子化方案。

#figure(grid(columns: (1fr, 1fr, 0.9fr), gutter: 0.7em, align: horizon,
  image("pic/ch6/qcd2-parton-scale.png", width: 100%),
  image("pic/ch6/qcd2-parton-scattering.png", width: 100%),
  image("pic/ch6/qcd2-spectator.png", width: 100%),
), caption: [小、大$Q^2$下探针看到的典型结构，及动量份额为$x$的部分子和旁观者示意。])

质子的净价夸克数为$u u d$，中子的为$u d d$。此外还有海夸克–反夸克与胶子。强色场中存在$q -> q g$、$g -> q overline(q)$、$q overline(q) -> g$及胶子间分裂和合并。重夸克对的产生需要更高能量，在低尺度海中通常比轻味少。零净奇异数仅要求$integral_0^1 [s(x)-overline(s)(x)] dd(x)=0$。逐点的$s(x)=overline(s)(x)$是可由数据检验的进一步假设。

#figure(image("pic/ch6/qcd2-proton-constituents.png", width: 44%), caption: [核子内价夸克、海夸克与胶子的相互作用示意。])

在三种轻味近似中，质子、中子各有六种夸克和反夸克分布。忽略小的同位旋破缺，有
$
  u_p &= d_n, quad d_p=u_n, quad s_p=s_n, \
  overline(u)_p &= overline(d)_n, quad
  overline(d)_p=overline(u)_n, quad overline(s)_p=overline(s)_n .
$
若再假定$s=overline(s)$，可用质子的$u,d,overline(u),overline(d),s$五项表示这十二个轻味分布。胶子仍是额外的独立分布，且在同位旋近似下$g_p=g_n$。价分布定义为$u_v=u-overline(u)$、$d_v=d-overline(d)$，因而$u=u_v+u_s$、$d=d_v+d_s$，在这种分账下$u_s=overline(u)$、$d_s=overline(d)$。价分布的一阶数目积分为2和1。

单举$e p$散射的截面也可用虚光子的纵向与横向吸收截面比$R=sigma_L/sigma_T$表示。记
$
  epsilon^(-1)=1+2(1+nu^2/Q^2)tan^2(theta/2), quad
  R = ((1+nu^2/Q^2) W_2)/W_1-1,
$
则
$
  upright(d)^2(sigma)/(dd(Omega)dd(E')) &=
  (dd(sigma)/dd(Omega))_"Mott"
    [F_2/nu+(2F_1)/M tan^2(theta/2)] \
  &= 4 alpha^2 E'^2 cos^2(theta/2)/Q^4
     F_2/nu [1+(1-epsilon)/epsilon 1/(1+R)] .
$
这里的Mott因子为$alpha^2 cos^2(theta/2)/(4E^2 sin^4(theta/2))$。领头阶硬散射对各种带电部分子的贡献是按电荷平方加权的非相干和。以$e_q$表示单位$e$下的电荷，
$
 F_2(x)=x sum_q e_q^2 [q(x)+overline(q)(x)] .
$
在同位旋近似和三种轻味下，令$U=u+overline(u)$、$D=d+overline(d)$、$S=s+overline(s)$均指质子内的分布，则
$
  F_2^p = x/9 (4U+D+S), quad F_2^n=x/9(U+4D+S).
$
树级电磁流不直接耦合胶子，单条$F_2$数据只约束这种电荷加权组合。胶子可经标度破坏和高阶硬过程间接进入DIS。

=== 分辨夸克味的实验

// QCD2第27–35页。第27页的截面变量与雅可比需匹配。
半单举DIS在散射电子之外再测一个能量较高的末态强子。令
$y=(P dot.op q)/(P dot.op k)$、$z=(P dot.op P_h)/(P dot.op q)$，后一量在靶静止系为$E_h/nu$。在领头阶、电磁交换且积分掉强子横动量时，采用$F_(U U)^h$为无额外$x$因子的归一化，可写
$
  F_(U U)^h(x,z)&=sum_i e_i^2 f_i(x) D_i^h(z), \
  upright(d)^3 sigma^h/(dd(x)dd(Q^2)dd(z)) &=
  (4 pi alpha^2)/Q^4 (1-y+y^2/2) F_(U U)^h(x,z).
$
$U U$表示束流和靶均非极化。换为$dd(x)dd(y)dd(z)$时，右边乘雅可比$dd(Q^2)/dd(y)=2x P dot.op k approx x s$。$D_i^h(z)$表示部分子$i$碎裂出动量份额为$z$的强子$h$的分布，可从$e^+ e^-$湮灭产生的强子谱约束。测不同电荷和粒子种类的$h$提供了对不同味的互补灵敏度。

#figure(image("pic/ch6/qcd2-fragmentation.png", width: 50%), caption: [SIDIS末态强子标记和$e^+e^-$湮灭中用来约束碎裂函数的喷注示意。])

带电流中微子散射经$W$交换改变味。在轻味、忽略Cabibbo混合和重夸克的近似下，允许的基本过程为
$
  nu_mu+d &-> mu^-+u, quad nu_mu+overline(u) -> mu^-+overline(d), \
  overline(nu)_mu+u &-> mu^++d, quad
  overline(nu)_mu+overline(d) -> mu^++overline(u).
$
同样电荷变换若把$nu_mu$与$overline(nu)_mu$互换，即$nu_mu u -> mu^+ d$、$nu_mu overline(d) -> mu^+ overline(u)$、$overline(nu)_mu d -> mu^- u$、$overline(nu)_mu overline(u) -> mu^- overline(d)$，违反缪轻子数守恒。质子和中子的数据可用同位旋关系一起分析，味权重随入射的是中微子或反中微子而变。对质子靶，
$
  F_2^(nu p)/x &= 2(d+overline(u)), quad
  F_2^(overline(nu) p)/x=2(u+overline(d))
$
为仅计$u,d$时的结果，系数2来自带电弱流的归一化和$V-A$结构。对非极化靶，忽略轻子质量的截面写为
$
  upright(d)^2 sigma^(nu,overline(nu))/(dd(x)dd(y))
   &= (G_F^2 M E_nu)/(pi (1+Q^2/M_W^2)^2) X^(nu,overline(nu)), \
  X^(nu,overline(nu))
   &= y^2 x F_1+(1-y-(M x y)/(2 E_nu)) F_2
      plus.minus (y-y^2/2) x F_3 .
$
中微子取正号、反中微子取负号。$F_3$来自矢量与轴矢量流的干涉，可分辨夸克、反夸克。在等标量核子$N=(p+n)/2$上，束流平均并忽略粲海时，
$
  (x F_3^(nu N)+x F_3^(overline(nu) N))/2
  =x[u-overline(u)+d-overline(d)+s-overline(s)] .
$
奇异味可由$nu_mu s -> mu^- c$和$overline(nu)_mu overline(s) -> mu^+ overline(c)$探测。随后$c$或$overline(c)$形成的强子半轻子衰变可产生反号的第二个缪子，例如$c -> s mu^+ nu_mu$。比较正反中微子数据能检验$s=overline(s)$近似。质子束打靶产生的$pi^+$或$pi^-$经磁角选聚焦，分别衰变成$mu^+ nu_mu$或$mu^- overline(nu)_mu$提供所需束流，吸收体去掉剩余带电粒子。NuMI束线是这种方案的实例。

#figure(grid(columns: (0.8fr, 1.2fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-neutrino-diagram.png", width: 100%),
  image("pic/ch6/qcd2-neutrino-beam.png", width: 100%),
), caption: [中微子散射中的弱流交换与次级介子选聚焦、飞行衰变形成中微子束的过程。])
#figure(grid(columns: (0.95fr, 1.05fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-numi-beamline.png", width: 100%),
  image("pic/ch6/qcd2-numi-facility.jpg", width: 100%),
), caption: [NuMI靶站、衰变隧道、吸收体与监测器，以及在Fermilab加速器复合体中的位置。])

质子碰撞中的Drell–Yan对产生、$W$及其轻子衰变、喷注、重夸克对和矢量玻色子融合等过程也约束PDF。全球拟合将电子与中微子DIS、强子碰撞数据和各过程的硬散射系数一并处理。例如MSTW2008的NNLO结果和CJ15结果都显示，$x u_v$、$x d_v$在中等$x$的重要性较大，$x$很小时海和胶子占主导，$x>0.7$的部分子稀少。图中通常给出$x f_i(x)$，在$x approx 0.15$至$0.3$附近有价分布的峰，并于两端减小。比较曲线应特别留意胶子曲线有时画成$g/10$。

#figure(image("pic/ch6/qcd2-pdf-collisions.png", width: 72%), caption: [可用于PDF全局拟合的强子碰撞硬过程。])
#figure(grid(columns: (0.8fr, 1fr, 1fr), gutter: 0.7em, align: horizon,
  image("pic/ch6/qcd2-parton-models.png", width: 100%),
  image("pic/ch6/qcd2-mstw-2008.png", width: 100%),
  image("pic/ch6/qcd2-cj15.png", width: 100%),
), caption: [从只含固定动量份额的价夸克模型到束缚展宽和海成分，及MSTW2008、CJ15的PDF拟合。])

#block(breakable: false)[
  #example(subname: [课堂单选题（1分）])[
    质子中$u$和$d$夸克占的动量份额？

    A. 100%　B. 约50%　C. 约90%　D. 约10%

    *选B。* 这是典型DIS尺度下的估算。要算动量贡献，积分的是$x$乘分布，剩余份额由胶子及其他味承担，分账随尺度变化。
  ]
]

=== 从尺度分辨到胶子演化

// QCD2第37–45页。成像图为Richard Milner（MIT）与Rolf Ent（Jefferson Lab）的示意。
尺度不同，核子的有效图像也不同。低分辨下可采用三个组分夸克与介子云，高分辨下可区分价夸克与其辐射、由胶子分裂产生的海夸克，在很小$x$区域则看到大量软胶子。价夸克占优、辐射能量较高的胶子产生夸克对、软胶子分裂增殖，这三类图景可对应不同的探测条件，如同用不同波长观测触须星系会突出不同结构。$x$和$Q^2$是各自独立的运动学变量，不能从图中的并列箭头推导一方唯一确定另一方。

#figure(grid(columns: (1.18fr, 0.82fr), gutter: 1em, align: horizon,
  stack(dir: ttb, spacing: 0.4em,
    image("pic/ch6/qcd2-imaging-scale.png", width: 100%),
    image("pic/ch6/qcd2-imaging-models.png", width: 100%)),
  image("pic/ch6/qcd2-antennae.jpg", width: 100%),
), caption: [随探针分辨能力变化的核子示意。右为日本国立天文台汇集的多波段触须星系图像。])

对典型尺度的轻味拟合求动量积分，常得到
$
  integral_0^1 x[u+d+overline(u)+overline(d)+s+overline(s)] dd(x)
  approx 0.50 .
$
总动量满足$integral_0^1 x [sum_q(q+overline(q))+g] dd(x)=1$；其余很大部分由胶子承担，尤其在$x lt.tilde 0.1$。高精度HERA数据表明，在小$x$，$F_2(x,Q^2)$随$Q^2$明显增长，而中等$x$近似标度，较大$x$也可能呈负斜率。物理上，若份额为$xi$的夸克辐射胶子，碰撞的低分辨率把$q g$视作整体，高分辨率则区分两者，撞击夸克的份额由$xi$转到较小的$z xi$。胶子分裂成$q overline(q)$进一步增加低$x$的夸克密度，因而改变$F_2$的斜率。

#figure(grid(columns: (0.72fr, 1.28fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-hera-slope.png", width: 100%),
  stack(dir: ttb, spacing: 0.6em,
    image("pic/ch6/qcd2-dis-resolution.png", width: 100%),
    image("pic/ch6/qcd2-scaling-slope.png", width: 100%)),
), caption: [HERA的近似标度区与明显的标度破坏。分辨尺度提高后可以解析夸克辐射，其后果是不同$x$处的$F_2$斜率不同。])

令因子化尺度取$Q$，在领先扭度共线因子化下，DGLAP方程把低尺度PDF演化到高尺度。用$q_S=sum_q(q+overline(q))$并定义$[P ⊗ f](x)=integral_x^1 dd(z)/z P(z) f(x/z)$，
$
  partial/(partial ln Q^2) mat(q_S; g) =
  alpha_s(Q^2)/(2 pi)
  mat(P_(q q), 2 n_f P_(q g); P_(g q), P_(g g)) ⊗ mat(q_S; g).
$
这里$n_f$是参与演化的有效味数，所示矩阵为领头阶；$P_(i j)$给出$j$劈裂至$i$的核。$F_2$主要由夸克加权和给出，因此$partial F_2/partial ln Q^2$含$P_(q q) ⊗ q$和$P_(q g) ⊗ g$。小$x$时胶子驱动项通常显著，可从斜率约束胶子分布，但提取仍需卷积、系数函数和拟合。$partial/(partial ln Q^2)=Q^2 partial/(partial Q^2)$，两种斜率相差已知因子。大横动量喷注和$t overline(t)$产生等过程提供其他胶子约束。标度破坏也依赖$alpha_s(Q^2)$，可把耦合常数和PDF同时拟合。

#figure(image("pic/ch6/qcd2-dglap-splittings.png", width: 82%), caption: [辐射和胶子转化为夸克对的劈裂示意，对应夸克演化中的$P_(q q)$和$P_(q g)$。])

小$x$下的$g -> g g$增加软胶子的密度，也会发生双胶子合并。密度很高时两类过程竞争，有望出现*胶子饱和*。饱和尺度$Q_s(x,A)$分隔稀薄与高密度区，临近该区需要考虑非线性演化。饱和限制密度增长，并不要求任意给定尺度的PDF恒定。RHIC、LHC及电子–离子对撞机可用多种观测量寻找这种现象。

#figure(grid(columns: (1fr, 1fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-splitting-recombination.png", width: 100%),
  image("pic/ch6/qcd2-gluon-density.png", width: 100%),
), caption: [胶子分裂、合并和随分辨率提高而显现的高密度小$x$图像。])
#figure(grid(columns: (0.95fr, 1.05fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-saturation.png", width: 100%),
  image("pic/ch6/qcd2-gluon-fits.png", width: 91%),
), caption: [饱和区与常用演化方程的适用区示意，以及质子和核靶胶子分布约束。])

=== 硬散射高阶与高扭度

// QCD2第46–47页。Eur. Phys. J. C 71, 1579 (2011)；arXiv:1602.03154。
考虑高阶微扰修正时，领头扭度的$F_2$取卷积形式。约定电荷因子和所需$x$因子按所用归一化并入系数或PDF，
$
  F_2^"LT" = sum_(i=q,overline(q),g) C_i ⊗ f_i, quad
  C_i = C_i^((0)) + alpha_s/(2 pi) C_i^((1))
                   +(alpha_s/(2 pi))^2 C_i^((2))+dots .
$
领头阶$C_q^((0))(z)=e_q^2 delta(1-z)$、$C_g^((0))=0$。无质量自旋$1/2$点状部分子满足$F_L^"LO"=F_2-2x F_1=0$；NLO起夸克辐射及胶子初态等给出$F_L prop alpha_s(Q^2)$。若保留靶质量，$F_L=(1+4 M^2 x^2/Q^2)F_2-2x F_1$。H1等对$F_L$的测量可检验高阶项并约束小$x$胶子。

#figure(grid(columns: (0.92fr, 1.08fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-hard-processes.png", width: 100%),
  image("pic/ch6/qcd2-fl-h1.png", width: 100%),
), caption: [DIS领头阶与高阶硬散射图，以及H1纵向结构函数数据与拟合。])

按照算符乘积展开，扭度为维数减去自旋。单部分子硬散射从扭度2开始，含LO、NLO、NNLO等微扰项和DGLAP对数演化。多部分子的关联、与旁观者交换等效应受到$1/Q^(tau-2)$的幂次抑制。常用的现象拟合形式为
$
  F_2(x,Q^2) = F_2^"LT"(x,Q^2)
      [1+C_"HT"(x)/Q^2+O(1/Q^4)].
$
$C_"HT"$为扭度4的有效系数，主导修正在较小$Q^2$及$x -> 1$时更重要。分析中可加较严的$W^2=M^2+Q^2(1-x)/x > 15 "GeV"^2$切选，以便减小共振和高扭度影响。截断微扰级数或改变靶质量修正时，拟合求得的高扭度系数会变化。改变LO或NLO等截断时应比较总结构函数的描述能力。

#figure(image("pic/ch6/qcd2-higher-twist.png", width: 44%), caption: [不同核模型和微扰截断下抽取的$C_"HT"(x)$，示例见arXiv:1602.03154。])

=== 大$x$的$d/u$和中子结构函数

// QCD2第48–52页。
把相同运动学下的电子–质子和电子–中子DIS截面转成$F_2^p,F_2^n$后，有
$
  R_(n p) equiv F_2^n/F_2^p = (U+4D+S)/(4U+D+S).
$
对非负轻味PDF，因分子与分母的电荷权重比在$1/4$和4之间，得到Nachtmann不等式$1/4 <= R_(n p) <= 4$。当小$x$海夸克趋于同位旋对称，即$U approx D$时，$R_(n p) -> 1$。在价夸克占优的大$x$区，忽略海的近似给出
$
  R_(n p) approx (1+4 d/u)/(4+d/u), quad
  d/u approx (4 R_(n p)-1)/(4-R_(n p)).
$
自旋–味$"SU"(6)$对称模型给$d/u -> 1/2$，即$R_(n p) -> 2/3$；标量双夸克占优模型可给$d/u -> 0$，即$R_(n p) -> 1/4$。扰动QCD计数和Dyson–Schwinger方程（DSE）模型给出介于其间的不同极限，涉及自旋和配对结构。

#figure(grid(columns: (0.95fr, 1.05fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-neutron-proton-ratio.png", width: 100%),
  image("pic/ch6/qcd2-large-x-predictions.png", width: 100%),
), caption: [中子与质子$F_2$之比的提取，以及$x -> 1$时$"SU"(6)$、微扰QCD、DSE及标量双夸克预测的位置。])

自由中子会衰变，不能方便地制成通常的高密度固定靶，故用氘靶提供中子。当核子在氘核内的运动和束缚不可忽略时，氘核的结构函数可近似写成
$
  F_2^D approx f_p ⊗ F_2^p + f_n ⊗ F_2^n, quad
  R_D equiv F_2^D/(F_2^p+F_2^n) .
$
此处$F_2^D$按整个核而非平均每核子归一，$f_p,f_n$为核子运动的分布。在简化分析中，$x lt.tilde 0.7$可先忽略部分运动修正；定量分析仍须检验相应误差。$x$接近1时Fermi运动等影响变大，有
$
  F_2^n/F_2^p = (F_2^D/F_2^p)/R_D-1.
$
不同核修正使拟合出的$d/u$在$x -> 1$时差别显著。

#figure(image("pic/ch6/qcd2-large-x-du.png", width: 47%), caption: [不同PDF拟合所给的大$x$比值$d/u$，接近运动学端点时误差增大。])

三种互补实验可以减少这一困难。

+ *BoNUS旁观者标记*。在$e D$碰撞中重建低动量的反冲质子，以选择接近在壳的中子散射并约束其初始Fermi运动。
+ *SoLID宇称破坏DIS*。测量纵向极化电子束的左右手征散射不对称度。光子与$Z^0$交换的干涉具有不同味权重。若以$A_(L R)=(sigma_L-sigma_R)/(sigma_L+sigma_R)$定义符号，并选$g_(A V)^(e q)$为电子轴矢量流、夸克矢量流的低能弱耦合，在忽略海及仅展示该耦合项时，
  $
    A_(L R)^p tilde.op -1/(4 pi alpha) Q^2/v^2
      (12 g_(A V)^(e u)-6 g_(A V)^(e d) d/u)/(4+d/u) .
  $
  $v$是电弱真空期望值。完整不对称度另含随$y$变化的电子矢量、夸克轴矢量项；手征次序反过来则整体反号。
+ *MARATHON镜像核DIS*。分别测量$""^3"H"$与$""^3"He"$。二者的主要核修正近似抵消。同样按整个核计，
  $
    F_2^(3"H") &= F_2^p ⊗ f_p^(3"H") +2 F_2^n ⊗ f_n^(3"H"), \
    F_2^(3"He") &= 2 F_2^p ⊗ f_p^(3"He") +F_2^n ⊗ f_n^(3"He").
  $
  定义$R_(3"H")=F_2^(3"H")/(F_2^p+2F_2^n)$、$R_(3"He")=F_2^(3"He")/(2F_2^p+F_2^n)$及超比值$cal(R)=R_(3"He")/R_(3"H")$。由测量值$r=F_2^(3"He")/F_2^(3"H")$得到
  $
    r = cal(R) (2+R_(n p))/(1+2R_(n p)), quad
    R_(n p) = (2 cal(R)-r)/(2 r-cal(R)).
  $

#figure(grid(columns: (1fr, 1fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-bonus-detector.png", width: 85%),
  image("pic/ch6/qcd2-pv-dis.png", width: 72%),
), caption: [BoNUS旁观者探测器和SoLID宇称破坏DIS中的$gamma$–$Z^0$交换。])

MARATHON在$0.19<x<0.83$改善了$F_2^n/F_2^p$的测量，高$x$数据点落在约0.45附近，接近图中的若干pQCD及DSE预测。实验只达到有限的$x$，所以$x=1$的数值还取决于外推。SoLID的投影图展示了宇称破坏测量补充这一比值的潜力。#link("https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.128.132003")[MARATHON Collaboration, Phys. Rev. Lett. 128, 132003 (2022)]。

#figure(grid(columns: (1fr, 1fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-marathon.jpg", width: 91%),
  image("pic/ch6/qcd2-solid.png", width: 91%),
), caption: [MARATHON测量、实验装置与SoLID探测器、计划精度投影。])

=== Drell–Yan过程与轻味海不对称

// QCD2第53–55页。
Drell–Yan（DY）过程中，两个强子中的夸克与反夸克发生$q overline(q) -> gamma^* -> ell^+ ell^-$。记束流、靶部分子份额为$x_b,x_t$，则轻子对不变质量$M_(ell ell)^2=x_b x_t s$。在领头阶，
$
  upright(d)^2(sigma)/(dd(x_b)dd(x_t)) =
    (4 pi alpha^2)/(9 s x_b x_t)
    sum_q e_q^2
       [q_b(x_b) overline(q)_t(x_t) + overline(q)_b(x_b) q_t(x_t)].
$
$1/9$中的颜色平均与自旋平均的电磁硬截面归一化均已计入。实验以不变质量谱和衰变运动学从$J/psi$、$psi'$、$Upsilon$等共振与组合本底中分离DY连续谱。固定靶前向区常有$x_b >> x_t$，束流价$u$项较大，对质子靶主要选中$overline(u)_p$，对中子选中$overline(u)_n approx overline(d)_p$。氘靶近似为一质子加一中子，所以
$
  sigma^(p D)/(2 sigma^(p p)) approx
     (sigma^(p p)+sigma^(p n))/(2 sigma^(p p))
   approx 1/2 [1+overline(d)(x_t)/overline(u)(x_t)] .
$
精确提取还会计入$d$价夸克、束流反夸克、核修正与高阶贡献。

#figure(grid(columns: (1fr, 1.25fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-drell-yan.png", width: 100%),
  image("pic/ch6/qcd2-mass-spectrum.png", width: 88%),
), caption: [固定靶DY湮灭及区分连续谱、共振峰和本底的双缪子质量谱。])

胶子分裂在忽略轻味质量差时近似味对称。CERN的NA51与Fermilab E866/NuSea实验发现，在如$0.1<x<0.2$的区间内$overline(d)>overline(u)$。一个非微扰解释是质子的介子云包含$p -> n(u d d)+pi^+(u overline(d))$，其中的$pi^+$提供额外$overline(d)$。E866使用$800 "GeV"$质子束，其最高$x$处的中心值曾提示比值可能下降。E906/SeaQuest改用$120 "GeV"$质子束并改善了大$x$区接受度、DY事例率与统计精度。其2021年测量在$x>0.25$未见原来提示的急剧下降，比值在测到的较大$x$仍偏高，与若干介子云解释相容。#link("https://www.nature.com/articles/s41586-021-03282-z")[SeaQuest Collaboration, Nature 590, 561–565 (2021)]。

#figure(grid(columns: (0.95fr, 1.05fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-e866-sea-asymmetry.png", width: 100%),
  image("pic/ch6/qcd2-fixed-target-fnal.jpg", width: 100%),
), caption: [E866/NuSea历史结果与Fermilab固定靶实验设施。])
#figure(image("pic/ch6/qcd2-seaquest.png", width: 59%), caption: [SeaQuest和E866/NuSea的截面比及拟合比较。])

=== 原子核PDF与EMC效应

// QCD2第56–60页。1983年首篇EMC论文的靶是铁和氘。原图亦列之后用Cu、Fe等核靶的数据。
核靶能够提高碰撞率。最初常近似认为原子核的DIS由具有自由核子结构的质子与中子非相干叠加而成。1983年，CERN的European Muon Collaboration（EMC）比较缪子在铁与氘上的每核子$F_2$，发现比值随$x$的变化超出这一近似。SLAC、Jefferson Lab等进一步用电子–原子核散射测量了介质效应。#link("https://inspirehep.net/literature/188925")[EMC Collaboration, Phys. Lett. B 123, 275–278 (1983)]。

#figure(grid(columns: (0.8fr, 1fr, 1.15fr), gutter: 0.8em, align: horizon,
  image("pic/ch6/qcd2-emc-probe.png", width: 100%),
  image("pic/ch6/qcd2-emc-data.png", width: 100%),
  image("pic/ch6/qcd2-jlab-emc-data.png", width: 100%),
), caption: [核内散射示意、历史核靶DIS数据与Jefferson Lab的轻核测量。])

以每核子截面之比$R_(A/D) = (sigma_A/A)/(sigma_D/2)$描述核修正时，常见四种区域。

- 小$x$的*遮蔽*，比值低于1。长相干长度下，探针与不同核子的多重散射可相干干涉。
- $x tilde.op 0.1$附近的*反遮蔽*，某些重核的比值略高于1。其大小和味依赖仍需数据约束。
- $0.3 lt.tilde x lt.tilde 0.7$的狭义*EMC区*，比值通常近似线性下降。原子核内的束缚和核子关联等可共同影响提取的结构函数。
- 大$x$的*Fermi运动*区，静止核子近似失效，核子纵向运动使端点处核截面受到增强。

历史上的$p A$ Drell–Yan数据在所测范围未显示简单介子增强模型所预期的大幅海反夸克增强。它们与DIS共同约束核介质效应，仍允许特定范围中的味和尺度依赖。

#figure(grid(columns: (1fr, 1fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-nuclear-corrections.png", width: 100%),
  image("pic/ch6/qcd2-shadowing.png", width: 77%),
), caption: [原子核修正的四个典型区间及小$x$相干多重散射示意。])

在束缚核子PDF的表述中，写整个核的结构函数为
$
  F_2^A = Z tilde(F)_2^p + N tilde(F)_2^n, quad A=Z+N.
$
其中$tilde(F)$含介质修正。若用$tilde(u),tilde(d)$表示束缚质子的分布，并以同位旋关系构造束缚中子，则每核子的分布例如
$
  u_A=(Z tilde(u)+N tilde(d))/A, quad
  d_A=(Z tilde(d)+N tilde(u))/A, quad s_A=tilde(s).
$
反夸克的分账类似。在全局拟合中，有的输入参数化对$u$、$d$施加相同核修正，可借多种数据逐步放松约束。有的模型预言在中子过量的Pb等核中，$u$的抑制比$d$大。相关比较见Cloët等，Phys. Rev. Lett. 102, 252301 (2009)与109, 182301 (2012)。在核靶SIDIS下，除初态PDF，末态碎裂和传播还会造成介质依赖，可借对轻、重靶及不同强子种类的比较加以区分。

#figure(grid(columns: (1fr, 1.12fr, 0.9fr), gutter: 0.7em, align: horizon,
  image("pic/ch6/qcd2-flavor-emc.png", width: 100%),
  image("pic/ch6/qcd2-nuclear-fits.png", width: 100%),
  image("pic/ch6/qcd2-medium-fragmentation.png", width: 100%),
), caption: [富中子核的味依赖模型、核PDF拟合以及核靶SIDIS的碎裂介质效应。])

单举DIS的Bjorken标度近似揭示点状散射中心。不同味的电弱荷、强子末态鉴别及多种束流，使DIS、SIDIS和DY约束不同的PDF组合。标度破坏可探测胶子，并把高密度小$x$推到可检验的饱和问题。核修正则使自由核子与束缚核子的分布可以由数据加以区分。

// QCD2第61–69页。QCD4目录将核子自旋单列为第4节。
== 核子自旋之谜

=== 自旋分解与极化DIS

// QCD2第61–64页。
核子与夸克的自旋都是$1/2$，胶子自旋为1。早期组分夸克模型把质子自旋归于三个价夸克的耦合。以两个$u$夸克的自旋先耦合到$S_(u u)=1$为例，按一套Clebsch–Gordan相位约定，
$
  ket(p^arrow.t)_"spin" =
    sqrt(2/3) ket((u u)_(1,+1)) ket(d^arrow.b)
   -sqrt(1/3) ket((u u)_(1,0)) ket(d^arrow.t), \
  ket((u u)_(1,+1)) = ket(arrow.t arrow.t), quad
  ket((u u)_(1,0)) = [ket(arrow.t arrow.b)+ket(arrow.b arrow.t)]/sqrt(2).
$
第一、二项表示两个$u$的自旋沿轴对齐和$S_z=0$的三重态，耦合后$J=1/2$、$J_z=+1/2$。相对号随基底相位约定，整个自旋–味波函数还需满足夸克交换的要求。

考虑海和胶子后，沿核子运动方向的自旋投影可按一种分解写为
$
  1/2 = 1/2 Delta Sigma + Delta G + L_q + L_g, quad
  Delta Sigma = sum_q Delta Q_q .
$
$Delta Q_q$是该味夸克、反夸克的螺旋度密度积分，$Delta G$是胶子螺旋度密度积分，$L_q,L_g$为相应轨道角动量贡献。这些分账依赖尺度和所选分解。约30%的夸克螺旋度份额、约50%的胶子份额可作为数量级例子。胶子全积分对未测小$x$敏感，轨道角动量还需要其他观测量约束。

#figure(grid(columns: (1fr, 1fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-spin-models.jpg", width: 100%),
  image("pic/ch6/qcd2-spin-puzzle.jpg", width: 100%),
), caption: [三组分夸克的自旋耦合示意与含海、胶子和轨道运动的核子自旋分账。])

设入射电子与靶质子的自旋沿束流轴平行或反平行，分别记截面为$sigma^(arrow.t arrow.t)$与$sigma^(arrow.t arrow.b)$。和、差分别选出对靶自旋反号的偶、奇部分。定义$Delta sigma=sigma^(arrow.t arrow.b)-sigma^(arrow.t arrow.t)$。单光子交换下，纵向截面差的一种$G_1,G_2$归一化为
$
  upright(d)^2 Delta sigma/(dd(Omega)dd(E'))
    = (4 alpha^2 E')/(M^3 Q^2 E) [M (E+E' cos theta) G_1-Q^2 G_2].
$
非极化截面是两种截面的平均，由$2 W_1 sin^2(theta/2)+W_2 cos^2(theta/2)$乘Mott因子给出。对应的无量纲结构函数为$F_1=M W_1$、$F_2=nu W_2$、$g_1=(nu/M)G_1$和$g_2=(nu^2/M^2)G_2$。

在点状自旋$1/2$的领头阶，令$q_f^(arrow.t)$和$q_f^(arrow.b)$分别为螺旋度与核子相同和相反的第$f$类部分子分布，将相同电荷平方的$q$和$overline(q)$一起计入，便有
$
  F_1(x) &= 1/2 sum_f e_f^2 [q_f^(arrow.t)(x)+q_f^(arrow.b)(x)]
          = 1/2 sum_f e_f^2 q_f(x), \
  g_1(x) &= 1/2 sum_f e_f^2 [q_f^(arrow.t)(x)-q_f^(arrow.b)(x)]
          = 1/2 sum_f e_f^2 Delta q_f(x).
$
分开记同味的夸克与反夸克时，则
$
  (q+overline(q))(x) &= (q^(arrow.t)+overline(q)^(arrow.t))(x)
                       +(q^(arrow.b)+overline(q)^(arrow.b))(x), \
  Delta q^+(x) &= (q^(arrow.t)+overline(q)^(arrow.t))(x)
                       -(q^(arrow.b)+overline(q)^(arrow.b))(x).
$
$Delta Q_q=integral_0^1 Delta q^+(x) dd(x)$，轻味近似给$Delta Sigma=Delta Q_u+Delta Q_d+Delta Q_s$。在考虑虚光子的极化后，纵向虚光子不对称度为
$
  A_1=(g_1-gamma_v^2 g_2)/F_1
       approx g_1/F_1 =
       (sum_f e_f^2 Delta q_f)/(sum_f e_f^2 q_f), quad gamma_v=2 M x/Q .
$
实验的束流轴不对称度为截面差除以截面和，需施加虚光子退极化因子与$g_2$的运动学修正后才能与$A_1$比较。差的符号随平行、反平行次序而变。极化$e p$、$e n$的DIS和SIDIS以及极化$p p$的DY、弱玻色子或喷注等，对各味螺旋度分布和胶子都提供互补约束。螺旋度PDF相比非极化PDF仍有较大误差，特别是在外推到低$x$时。

#figure(grid(columns: (0.75fr, 1.25fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-longitudinal-spin.png", width: 100%),
  image("pic/ch6/qcd2-polarized-fit.png", width: 100%),
), caption: [纵向自旋电子散射的选态及NNPDFpol1.1的$Delta Sigma,Delta g,Delta overline(u),Delta overline(d)$拟合。])

=== 极化质子靶与中子靶

// QCD2第65–66页。参数是课中所用靶装置的运行实例。
固体$"NH"_3$常通过动态核极化得到质子靶。需强磁场和低温维持高极化率，未极化核子的散射造成稀释。极化$""^3"He"$则可作有效中子靶。在其主要$S$波组分，两个质子的自旋大体抵消，核自旋主要由中子承担。$S'$、$D$波和核修正会改变这种关系。利用光抽运和自旋交换可以制备纵向、横向极化的气体靶。

#figure(table(
  columns: (1.03fr, 1.15fr, 1.32fr),
  table.header([参数], [极化$"NH"_3$质子靶], [极化$""^3"He"$有效中子靶]),
  [装置尺度], [约$1.2" m"$宽、$2" m"$高], [外半径$1.83" m"$],
  [磁场], [$5" T"$], [$25$–$30" G"$],
  [靶长], [约$3" cm"$], [$40" cm"$],
  [亮度], [$10^35 "cm"^(-2) "s"^(-1)$], [$10^36 "cm"^(-2) "s"^(-1)$],
  [最高极化率], [$>90%$], [$>70%$],
  [平均极化率], [约$70%$], [约$60%$（$15 mu"A"$时）],
  [稀释因子], [约0.13], [约0.3],
  [靶区运行温度], [约$1" K"$], [约$20 "°C"$],
), caption: [Jefferson Lab的两类极化靶的典型参数。])

高极化率固体氨靶技术由多代装置发展而来，已成为Jefferson Lab常用的极化质子靶，University of Virginia有长期的极化靶研制。极化氦-3靶由陈建平等自1998年开始在Jefferson Lab使用，历史统计已用于13项实验，并预计用于七项以上已批准的$12 "GeV"$实验。较高极化率的氦-3技术也用于医学物理等领域。

#figure(grid(columns: (1fr, 1fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-ammonia-target.png", width: 64%),
  image("pic/ch6/qcd2-helium-target.png", width: 70%),
), caption: [固体氨极化靶及极化氦-3装置。氦核小图给出不同自旋耦合及轨道态组分。])

=== 从一维PDF到三维成像

// QCD2第67–68页。SIDIS调制参见Bacchetta等，JHEP 02 (2007) 093。
QCD的核子波函数包含各部分子的动量、自旋、位置与关联。从第一原理计算实时间、高能散射下的多体波函数十分困难，因此用可与观测量建立联系的相关函数描述其结构。在光前框架，可从依赖$(x,b_perp,k_perp)$的五维Wigner准分布出发。积分掉横动量得到冲量参数分布，积分掉横坐标得到横动量依赖分布（TMD）。$b_perp$、$k_perp$是相互共轭的横向变量，Wigner准分布可以编码二者的关联，但在一般情形下不能当作联合概率密度。进一步对$k_perp$或$b_perp$积分可联系到熟悉的一维共线PDF，对$x$积分则可联系到形状因子。

#figure(image("pic/ch6/qcd2-wigner-map.png", width: 91%), caption: [从核子相关函数到Wigner准分布、TMD、GPD、共线PDF和形状因子的联系。])

TMD保留纵向动量份额$x$与两个横动量分量。在朴素领头阶记号下，
$
  f_1(x) &= integral upright(d)^2(k_perp) f_1(x,k_perp), \
  g_1(x) &= integral upright(d)^2(k_perp) g_(1 L)(x,k_perp), \
  h_1(x) &= integral upright(d)^2(k_perp)
    [h_(1 T)(x,k_perp) + k_perp^2/(2 M^2) h_(1 T)^perp(x,k_perp)] .
$
三者依次是非极化、螺旋度和横向自旋分布。超出简单模型时，横动量积分与共线PDF之间的联系须处理紫外和快度因子化及重整化。

横向极化靶的SIDIS用轻子散射平面作参考，定义末态强子和靶横向自旋的方位角为$phi_h,phi_S$。以$P_T$记靶极化率，两个相反靶自旋方向的事例数（已做亮度归一）为$N^arrow.t,N^arrow.b$。领头扭度的重要调制可写为
$
  A_(U T)(phi_h,phi_S) &= 1/P_T (N^arrow.t-N^arrow.b)/(N^arrow.t+N^arrow.b) \
     &= A_C sin(phi_h+phi_S)+A_S sin(phi_h-phi_S) \
     &quad + A_P sin(3 phi_h-phi_S)+dots .
$
Collins调制的分布–碎裂卷积为$h_1 ⊗ H_1^perp$，Sivers为$f_(1 T)^perp ⊗ D_1$，pretzelosity为$h_(1 T)^perp ⊗ H_1^perp$。它们还带运动学权重，具体符号取决于角度定义。不同的正弦矩提供分离这些分布的办法。#link("https://arxiv.org/abs/hep-ph/0611265")[Bacchetta等，JHEP 02 (2007) 093]。

#figure(grid(columns: (1.08fr, 0.92fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-tmd-matrix.png", width: 100%),
  image("pic/ch6/qcd2-trento-angles.png", width: 100%),
), caption: [领头扭度TMD按核子、部分子的极化分类，以及SIDIS的方位角定义。])

=== GPD、形状因子与角动量求和

// QCD2第69页。原图绘制实光子入射、末态类时虚光子衰变轻子对，对应TCS。
广义部分子分布函数（GPD）在入、出射核子四动量不同的条件下定义。以$Delta = P'-P$、$t=Delta^2$、$xi=-Delta^+/(P'^++P^+)$标记总动量转移与纵向不对称度，$x$为主动部分子的平均份额。四个常用夸克GPD为$H^q,E^q,tilde(H)^q,tilde(E)^q$，前两项对应矢量流、后两项对应轴矢量流。深度虚Compton散射（DVCS）为$gamma^* p -> gamma p'$，其共轭的类时Compton散射（TCS）可用$gamma p -> gamma^* p' -> ell^+ ell^- p'$探测相同的GPD。独举散射提取的是与硬散射核卷积后的振幅，需在分析中求出底层GPD。

当$xi=0$时，对横向动量转移作二维Fourier变换可得到给定$x$下的冲量参数分布。对$x$积分给出味分辨的形状因子，
$
  integral_-1^1 dd(x) H^q(x,xi,t) &= F_1^q(t), quad
  integral_-1^1 dd(x) E^q(x,xi,t)=F_2^q(t), \
  integral_-1^1 dd(x) tilde(H)^q(x,xi,t) &= g_A^q(t), quad
  integral_-1^1 dd(x) tilde(E)^q(x,xi,t)=g_P^q(t).
$
$F_1^q,F_2^q$是Dirac、Pauli形状因子，$g_A^q,g_P^q$是轴矢量和诱导赝标量形状因子。前向极限在$x>0$给$H^q(x,0,0)=q(x)$和$tilde(H)^q(x,0,0)=Delta q(x)$，负$x$对应反夸克。

季向东的求和规则利用能量–动量张量的形状因子，将夸克的总角动量与GPD联系起来，
$
  J_q = 1/2 integral_-1^1 dd(x) x [H^q(x,xi,0)+E^q(x,xi,0)],
  quad L_q^"kin" = J_q-1/2 Delta Q_q .
$
积分中的$xi$依赖相消。采用常见的$H^g(x,0,0)=x g(x)$胶子归一化时，相应结果为
$
  J_g=1/2 integral_0^1 dd(x) [H^g(x,xi,0)+E^g(x,xi,0)], quad
  1/2=sum_q J_q + J_g .
$
胶子份额的$x$权重已包含在$H^g,E^g$的定义中。这样可由总角动量减去夸克螺旋度贡献来约束夸克的动理学轨道角动量。#link("https://arxiv.org/abs/hep-ph/9603249")[季向东，Phys. Rev. Lett. 78, 610 (1997)]。

#figure(grid(columns: (1.15fr, 0.85fr), gutter: 1em, align: horizon,
  image("pic/ch6/qcd2-gpd-matrix.png", width: 100%),
  image("pic/ch6/qcd2-dvcs.png", width: 97%),
), caption: [GPD的极化分类与Compton散射的手提包图。右图所画的出射虚光子衰变为轻子对，对应类时Compton过程。])

// 来源：files/第六章2026-秋-QCD3.pdf。第1页为目录，色荷等内容可对照 Bettini §6.5。
== 色荷 <qcd-color-charge>

// QCD3 第2–4页。按色表示讨论，不沿用图中的正、负色荷类比。
=== 从味多重态到色自由度

早期夸克模型将 $u,d,s$ 放在近似的味 $"SU"(3)_f$ 基本表示中。低位赝标介子（$J^P=0^-$）与矢量介子（$1^-$）各有八重态和单态，基态重子则有 $J^P=(1/2)^+$ 八重态及 $J^P=(3/2)^+$ 十重态。对只含轻味的强子，以 $e$ 为单位的电荷为
$
  Q=I_3+Y/2, quad Y=B+S.
$
$B,S$ 分别为重子数和奇异数。反夸克在符号上加横杠。中性介子中，$eta$ 与 $eta'$ 混合了以下两个味基矢，
$
  eta_8 &= (u overline(u)+d overline(d)-2s overline(s))/sqrt(6), \
  eta_1 &= (u overline(u)+d overline(d)+s overline(s))/sqrt(3).
$
矢量介子可近似采用 $rho^0=(u overline(u)-d overline(d))/sqrt(2)$、$omega approx (u overline(u)+d overline(d))/sqrt(2)$ 和 $phi approx s overline(s)$。$m_s$ 约为 $95 "MeV"$，高于 $u,d$ 约几 $"MeV"$ 的流夸克质量，味对称性存在破缺。引入质量约为 $1.27 "GeV"$ 的粲夸克后，近似味分类可推广到 $"SU"(4)_f$，含介子十五重态和两种自旋的重子二十重态。跨轻味与粲味的质量差使这种分类主要用来组织量子数。

#figure(
  image("pic/ch6/qcd3-flavor3.png", width: 78%),
  caption: [轻味介子的赝标、矢量多重态及重子的八重态和十重态。图上标出奇异数和电荷。],
)
#figure(
  image("pic/ch6/qcd3-flavor4.png", width: 100%),
  caption: [加入粲味后的 $J^P=0^-$ 介子十五重态与 $J^P=(1/2)^+,(3/2)^+$ 重子二十重态。],
)

$Delta^(++)(u u u)$、$Delta^-(d d d)$、$Omega^-(s s s)$ 的基态空间部分对称，三个同味夸克的自旋又可同向。为了满足 Pauli 原理，总波函数须对任意两夸克交换反对称。1964 年，Greenberg 引入额外自由度。用后来发展的色语言可写为
$
  Psi_("total") = psi_("space") chi_("spin") phi_("flavor") xi_("color").
$
令 $xi_("color")$ 反对称就能解决这一矛盾。1965 年，Han 与南部阳一郎提出具有双 $"SU"(3)$ 的三重态模型。1970 年代，Gell-Mann 等人把颜色名称用于这个自由度。现代量子色动力学（QCD）以局域 $"SU"(3)_c$ 描述色自由度，采用红、绿、蓝（$R,G,B$）作为夸克三重态的基。#link("https://doi.org/10.1103/PhysRevLett.13.598")[Greenberg，1964]，#link("https://doi.org/10.1103/PhysRev.139.B1006")[Han 与南部阳一郎，1965]。

#figure(
  image("pic/ch6/qcd3-color-symbols.png", width: 23%),
  caption: [颜色名称是表示空间的记号。反色以互补色显示。],
)

夸克按 $bold(3)$ 变换，反夸克按共轭表示 $overline(bold(3))$ 变换，分别记作 $R,G,B$ 与 $overline(R),overline(G),overline(B)$。QCD 的色规范不变性是精确的。相互作用顶点遵守色流规则，胶子可把色荷从一条线转移到另一条线。具体指出某个夸克为红色依赖所选规范和色基。色顶点对各夸克味采用同一耦合常数，质量项和运动学仍可依赖夸克味。电磁 $"U"(1)$ 的带电表示为一维，其单个生成元的本征值给出粒子电荷。

// QCD3 第5–6页。
=== 规范场、场强与自作用

沿用第五章的写法，设 $e_A$ 是某一带电场的带符号电荷，$D_mu=partial_mu+i e_A A_mu$。QED 的 Lagrange 密度、场强和规范变换为
$
  cal(L)_"QED" &= overline(psi)(i gamma^mu D_mu-m)psi - 1/4 F_(mu nu)F^(mu nu), \
  F_(mu nu) &= partial_mu A_nu-partial_nu A_mu, \
  psi'&=exp(i theta)psi, quad A'_mu=A_mu-1/e_A partial_mu theta.
$
光子势发生一个梯度平移，$F_(mu nu)$ 不变。

对夸克三重态 $q$，定义 $T^a=lambda^a/2$，$G_mu=G_mu^a T^a$。取
$
  D_mu &= partial_mu+i g_s G_mu, \
  G_(mu nu) &= 1/(i g_s)[D_mu,D_nu] \
  &= partial_mu G_nu -partial_nu G_mu + i g_s [G_mu,G_nu], \
  [T^a,T^b]&=i f^(a b c)T^c.
$
以相同的符号约定，分量形式和 QCD 的 Lagrange 密度为
$
  G_(mu nu)^a &= partial_mu G_nu^a-partial_nu G_mu^a-g_s f^(a b c)G_mu^b G_nu^c, \
  cal(L)_"QCD" &= sum_(f) overline(q)_f (i gamma^mu D_mu-m_f)q_f
     -1/4 G_(mu nu)^a G^(a mu nu).
$
对任一局域色转动 $U(x)=exp(i theta^a(x)T^a)$，有
$
  q'&=U q, \
  G'_mu&=U G_mu U^dagger+i/g_s (partial_mu U)U^dagger, \
  D'_mu q'&=U D_mu q, quad G'_(mu nu)=U G_(mu nu)U^dagger.
$
$"tr"(G_(mu nu) G^(mu nu))$ 在共轭变换下不变。QED 的相位变换彼此可交换，$lambda^a$ 所张成的色生成元一般不对易。胶子场强中的二次项与一阶导数项相乘产生三胶子顶点，二次项的平方产生四胶子顶点。杨振宁与 Mills 于 1954 年提出非 Abel 规范场理论。#link("https://doi.org/10.1103/PhysRev.96.191")[杨振宁与 Mills，1954]。

Gell-Mann 矩阵的归一化为 $"tr"(T^a T^b)=delta^(a b)/2$。在基 $(R,G,B)$ 中，八个矩阵可以成对写为
$
  lambda^1=mat(0,1,0;1,0,0;0,0,0), quad
  lambda^2=mat(0,-i,0;i,0,0;0,0,0), \
  lambda^3=mat(1,0,0;0,-1,0;0,0,0), quad
  lambda^4=mat(0,0,1;0,0,0;1,0,0), \
  lambda^5=mat(0,0,-i;0,0,0;i,0,0), quad
  lambda^6=mat(0,0,0;0,0,1;0,1,0), \
  lambda^7=mat(0,0,0;0,0,-i;0,i,0), quad
  lambda^8=1/sqrt(3) mat(1,0,0;0,1,0;0,0,-2).
$

// QCD3 第7–10页。
=== 八种胶子与色流

把 $c_i overline(c)_j$ 看成矩阵单位 $E_(i j) = ket(c_i) bra(c_j)$。色转动作用为 $E_(i j) -> U E_(i j) U^dagger$，把九维空间分解为八维无迹空间与一维迹空间，
$
  bold(3) ⊗ overline(bold(3)) = bold(8) ⊕ bold(1).
$
胶子属于 $bold(8)$ 伴随表示。色流基的六个非对角态和两个无迹对角态可取为
$
  g_1 &= R overline(G),  quad g_2=R overline(B), quad g_3=G overline(R), \
  g_4 &= G overline(B),  quad g_5=B overline(R), quad g_6=B overline(G), \
  g_7 &= (R overline(R)-G overline(G))/sqrt(2), \
  g_8 &= (R overline(R)+G overline(G)-2B overline(B))/sqrt(6).
$
与轻味介子权图类比，三个非对角共轭对为 $g_1$ 与 $g_3$、$g_2$ 与 $g_5$、$g_4$ 与 $g_6$。$g_7$ 类似于 $pi^0$ 的味波函数，$g_8$ 类似于 $eta_8$。非对角的色流分量描述变色过程，例如吸收 $R overline(G)$ 可将 $G$ 变成 $R$。对角分量在同一色线上耦合，$g_7$ 对 $B$ 色的系数为零。

#figure(
  image("pic/ch6/qcd3-color-gluon-weights.png", width: 94%),
  caption: [轻味介子八重态权图与胶子色八重态权图的对应。],
)

候选的第九个组合 $g_0=(R overline(R)+G overline(G)+B overline(B))/sqrt(3)$ 正比于单位矩阵，故属于色单态。QCD 的八个生成元均无迹，$g_0$ 不在其规范场的取值空间内。精确色对称性要求单态与伴随表示分属不同的不可约表示。味对称性破缺则容许具有相同守恒量子数的 $eta_1,eta_8$ 混合。若另设一个可同夸克耦合的无质量 $"U"(1)$ 规范场，才可能产生由该额外荷决定的长程力。

#block(breakable: false)[
  *思考题（多选）* 若胶子存在单态且可以与八重态混合，会出现什么后果？
  - A. 单态胶子不受色禁闭的束缚。
  - B. 单态会与八重态之一发生耦合。
  - C. 原子将不存在。
  - D. 出现超长程强力，宇宙物质将聚成一团。

  原题四项均标为选中。A 体现了单态不携带净色，B 则预设了两个表示可相混。真实 QCD 保持色规范对称性，并无这种混合。即使假设额外的无质量媒介，是否产生长程力仍取决于它对物质的耦合。C、D 还需要对额外荷、力的符号与强度作出约定。
]

// QCD3 第11–16页。
=== 从电荷因子到色因子

在 QED 的交换图中，费米子线入射和出射端的电荷同为 $z_i e$。两个电荷间的散射振幅包含乘积 $z_1 z_2 e^2$，抽出 $4 pi$ 后为 $z_1 z_2 alpha$。其中 $alpha=e^2/(4 pi) approx 1/137$，$e=sqrt(4 pi alpha)$。对电子和 μ 子的弹性散射，电流结构为 $overline(u)_e gamma^mu u_e$ 与 $overline(u)_mu gamma^nu u_mu$，借光子传播子相连。

#figure(
  image("pic/ch6/qcd3-qed-vertices.png", width: 64%),
  caption: [电磁三点顶点与两粒子的光子交换。每条线的电荷数保持不变。],
)

在 QCD 中，单个夸克顶点带有 $g_s(T^a)_(c_j c_i)$。胶子与夸克的相互作用可改变颜色，同时保持夸克味。定义 $alpha_s=g_s^2/(4 pi)$。在色流基中，把 $g_lambda$ 展成 $c_j overline(c)_i$ 的系数 $kappa_lambda^(c_j overline(c)_i)$。由于每个色流基矩阵满足 $"tr"(E_lambda^dagger E_lambda)=1$，换成生成元的归一化须除以 $sqrt(2)$。抽出公共的 $sqrt(4 pi)$ 后，顶点因子写成 $sqrt(alpha_s/2) kappa_lambda^(c_j overline(c)_i)$。完整的色交换振幅可写为
$
  cal(M)_t &prop
    sum_a g_s^2 (T^a)_(c_3 c_1)(T^a)_(c_4 c_2)
      [overline(u)(p_3)gamma^mu u(p_1)] \
   &quad times (g_(mu nu)/t)[overline(u)(p_4)gamma^nu u(p_2)].
$
在非 Hermitian 的色流基中，同一内线的两端取共轭矩阵元，和式为 $alpha_s/2$ 乘两个 $kappa$ 系数乘积之和。反夸克的生成元为 $-(T^a)^*$，对角色因子符号相反，非对角因子还要按共轭色流匹配。

#figure(
  image("pic/ch6/qcd3-qcd-vertices.png", width: 75%),
  caption: [色流表示下的夸克-胶子顶点及双顶点交换。胶子的两条色线分别标注色与反色。],
)
#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    table.header([胶子], [系数一], [系数二], [系数三]),
    [$g_1$], [$kappa_1^(R overline(G))=1$], [], [],
    [$g_2$], [$kappa_2^(R overline(B))=1$], [], [],
    [$g_3$], [$kappa_3^(G overline(R))=1$], [], [],
    [$g_4$], [$kappa_4^(G overline(B))=1$], [], [],
    [$g_5$], [$kappa_5^(B overline(R))=1$], [], [],
    [$g_6$], [$kappa_6^(B overline(G))=1$], [], [],
    [$g_7$], [$kappa_7^(R overline(R))=1/sqrt(2)$], [$kappa_7^(G overline(G))=-1/sqrt(2)$], [],
    [$g_8$], [$kappa_8^(R overline(R))=1/sqrt(6)$], [$kappa_8^(G overline(G))=1/sqrt(6)$], [$kappa_8^(B overline(B))=-2/sqrt(6)$],
  ),
  caption: [八个胶子的非零色流系数。],
)

#figure(
  image("pic/ch6/qcd3-gluon-coefficients.png", width: 57%),
  caption: [色因子标注在色八重态的权图上。],
)

以 $C$ 表示单胶子交换中的两顶点色数值，短程静态势写成 $V(r)=C alpha_s/r$。$R R -> R R$ 可交换 $g_7,g_8$。$B B -> B B$ 只有 $g_8$ 耦合。分别得到
$
  C_(R R) &= 1/2[(1/sqrt(2))^2+(1/sqrt(6))^2]=1/3, \
  C_(B B) &= 1/2(-2/sqrt(6))^2=1/3.
$
同色双夸克属于对称的六重态，两个例子的正号都给出短程排斥。

#figure(
  grid(
    columns: (1.4fr, 1fr),
    gutter: 1em,
    align: horizon,
    image("pic/ch6/qcd3-rr-scattering.png", width: 100%),
    image("pic/ch6/qcd3-bb-scattering.png", width: 100%),
  ),
  caption: [$R R -> R R$ 的两种胶子交换与 $B B -> B B$ 的一种胶子交换。],
)

#block(breakable: false)[
  *思考题（单选）* $q_G+q_G -> q_G+q_G$ 的色因子是多少？
  - A. $1/2$
  - B. $-1/6$
  - C. $1/3$
  - D. 以上都不对。

  选 C。$g_7$ 在 $G overline(G)$ 上的系数是 $-1/sqrt(2)$，$g_8$ 是 $1/sqrt(6)$，故 $C_(G G)=(1/2)(1/2+1/6)=1/3$。
]

// QCD3 第17–21页。
=== 胶子自相互作用、胶球与混杂态

胶子自身带色，可经三胶子顶点分裂。在胶子-胶子散射中，既可用两个三胶子顶点和一条内部胶子线，也有直接的四胶子顶点。

#figure(
  image("pic/ch6/qcd3-gluon-vertices.png", width: 93%),
  caption: [胶子分裂、交换胶子的胶子-胶子散射和直接四胶子作用。],
)

QCD 允许由胶子自由度构成的色单态，称为*胶球*（glueball）。即使胶子在 Lagrange 密度中没有质量项，束缚态仍可有有限质量。纯规范理论中的格点计算给出一系列 $J^(P C)$。课程采用的代表值为 $0^(++)$ 的 $1730 plus.minus 80 "MeV"$、$2^(++)$ 的 $2400 plus.minus 120 "MeV"$ 和 $0^(-+)$ 的 $2590 plus.minus 130 "MeV"$。不同计算的格点输入与定标会使数值不同。在含动力学夸克的 QCD 中，同一组量子数下的胶子与夸克成分可以混合。*混杂强子*（hybrid）含显著的激发胶子自由度，例如用 $q overline(q) g$ 表示其组分结构。借助普通 $q overline(q)$ 难以实现的 $J^(P C)$ 可约束候选态的解释。

#figure(
  grid(
    columns: (1.3fr, 0.55fr),
    gutter: 1em,
    align: horizon,
    image("pic/ch6/qcd3-glueball.png", width: 100%),
    image("pic/ch6/qcd3-hybrid.png", width: 75%),
  ),
  caption: [纯胶子胶球和含激发胶子成分的混杂态示意。],
)
#figure(
  image("pic/ch6/qcd3-glueball-spectrum.png", width: 70%),
  caption: [纯规范格点 QCD 的胶球谱示意。纵轴用最低标量胶球质量 $m_0$ 定标。图据 Physics Reports 873（2020）1–154。],
)

高能实验从多个反应道寻找胶球和混杂态。AMBER 示意的是 pion 束流的衍射产生，PANDA 研究反质子湮灭，Jefferson Lab 的 GlueX 使用光产生，BESIII 可通过富胶子的 $J slash psi$ 辐射衰变寻找候选态。BaBar、RHIC 与 LHC 也开展过相关搜寻。判定内部成分需要把产额、量子数、多个衰变道和格点预期结合起来。

#figure(
  image("pic/ch6/qcd3-glueball-channels.png", width: 100%),
  caption: [AMBER、PANDA、GlueX 与 BESIII 所用的不同初态和产生机制。],
)
#figure(
  image("pic/ch6/qcd3-gluex-setup.jpg", width: 96%),
  caption: [GlueX 的光子束线、探测器分层和实验装置。电子束通过金刚石辐射体产生光子，标记谱仪用于确定光子能量。],
)

*如何检验胶球成分。* 常见线索有三类。胶子耦合对味普适，衰变可能体现味单态 $(u overline(u)+d overline(d)+s overline(s))/sqrt(3)$ 的规律。光子直接耦合电荷，胶球到双光子的衰变通常需要通过带电的中间态，因而可能受抑。$J slash psi -> gamma g g$ 之类的富胶子过程有利于产生含胶子成分的态。比较分支比时还要计入相空间、味对称性破缺及混合。

#figure(
  image("pic/ch6/qcd3-x2370-probes.png", width: 100%),
  caption: [味单态衰变、经带电圈到双光子及在富胶子衰变中产生胶球的三类示意。],
)

2026 年，BESIII 利用 $10^10$ 个 $J slash psi$ 事例，通过 $J slash psi -> gamma K_S^0 K_S^0 pi^0$ 寻找 $X(2370) -> K^*(892)^0 overline(K)^0 + "c.c."$。未发现显著信号，给出该级联分支比乘积小于 $2.7 times 10^(-6)$（$90%$ 置信水平）。BESIII 将该道的抑制解释为味单态的迹象，并结合质量、$J^(P C)=0^(-+)$、在 $J slash psi$ 辐射衰变中的较高产额、与 $eta_c$ 类似的若干衰变模式、较小的部分衰变宽度及到 $omega,phi$ 的辐射衰变抑制，提出最低 $0^(-+)$ 胶球可能是 $X(2370)$ 的主成分。#link("https://arxiv.org/abs/2607.20366")[BESIII，arXiv:2607.20366]。

#figure(
  grid(
    columns: (0.86fr, 1.14fr),
    gutter: 1em,
    align: horizon,
    image("pic/ch6/qcd3-x2370-mass.png", width: 100%),
    image("pic/ch6/qcd3-x2370-production.png", width: 100%),
  ),
  caption: [BESIII 的 $pi^+ pi^- eta'$ 不变质量谱（箭头指 $X(2370)$）和 $J slash psi$ 辐射衰变产生胶子成分的示意。],
)

Di Ben、Li-Ke Yang 与 Bing-Song Zou 提出另一种解释。$Sigma overline(Sigma)$ 分子态方案也能解释所讨论的性质。质量谱上的结构可与重子-反重子阈值对照，图中同时标出了 $Lambda overline(Lambda)$ 与 $Sigma overline(Sigma)$ 两种分子态归属。质量接近和前述衰变模式需要由可区别两种方案的通道、线形与分支比继续检验。#link("https://arxiv.org/abs/2609.01342")[Ben、Yang 与 Zou，arXiv:2609.01342]。

#figure(
  grid(
    columns: (1fr, 1.1fr),
    gutter: 1em,
    align: horizon,
    image("pic/ch6/qcd3-x2370-sigma.png", width: 97%),
    image("pic/ch6/qcd3-x2370-molecular.png", width: 100%),
  ),
  caption: [向 $Sigma overline(Sigma)$ 衰变的路径与分子态方案对质量谱的标注。箭头表示候选归属。],
)

// QCD3 第22–24页。
== 色束缚态 <qcd-color-singlets>

=== 介子的色单态

强子作为可观测的孤立态必须色中性。QCD 的色中性指态矢量在整体色转动下不变，属于 $"SU"(3)_c$ 的单态表示。由于 $bold(3) ⊗ overline(bold(3))$ 含一个单态，一个夸克与一个反夸克可以组成普通介子。其归一化色波函数为
$
  ket((q overline(q))_1) =
    1/sqrt(3) (ket(R overline(R))+ket(G overline(G))+ket(B overline(B))).
$
也可用 $(q^i overline(q)_i)/sqrt(3)$ 表示，因为 $U^dagger U=1$，收缩通过色转动保持不变。每个基态分量中夸克和反夸克的颜色与反颜色相配。其相干叠加才具有整体的色不变性。在色交换过程中，$B overline(B)$ 可转为 $R overline(R)$ 或 $G overline(G)$，整体仍在单态中。

#figure(
  image("pic/ch6/qcd3-meson-representations.png", width: 96%),
  caption: [三重态和反三重态的直积分解为无迹色八重态和有迹色单态。图上的八重态采用另一组等价的基。],
)

#block(breakable: false)[
  *思考题（多选）* 关于普通介子系统中的正、反夸克，选择正确说法。
  - A. 可以有不同的正、反颜色。
  - B. 必须具有相同的正、反颜色。
  - C. 颜色不随时间改变。
  - D. 颜色可以改变。

  选 B、D。这里的「相同」指固定色基中每项都是同一个基本色和它的反色。可发生变色，同时整态仍是色单态。
]

// QCD3 第25–26页。
=== 单胶子交换下的介子吸引

为计算介子单态的色因子，只需逐项求一个初态分量的振幅，再用色轮换对称性补齐另外两个初态分量。取 $B overline(B)$。它可经 $g_8$ 保持原色，经 $g_2$ 变为 $R overline(R)$，经 $g_4$ 变为 $G overline(G)$。将反夸克的生成元带来的负号与每对顶点的 $1/2$ 计入，初末态各有 $1/sqrt(3)$ 的归一化，于是
$
  C_(q overline(q),1)
  &= 3 (1/sqrt(3))^2 1/2 [(-2/sqrt(6))(2/sqrt(6))-1-1] \
  &= 1/2 (-4/6-1-1) = -4/3.
$
交换项 $-1$ 分别来自 $g_2$ 和 $g_4$，所以只算保持原色的对角元会漏掉这两项。短程势 $V_(q overline(q),1)(r)=-4 alpha_s/(3r)$ 为吸引势。

#figure(
  image("pic/ch6/qcd3-meson-exchange.png", width: 96%),
  caption: [从 $B overline(B)$ 出发可到达介子色波函数中的三个分量。夸克与反夸克的顶点因子都已标出。],
)
#figure(
  image("pic/ch6/qcd3-meson-colors.png", width: 44%),
  caption: [三种色和相配的反色的色通量示意。],
)

// QCD3 第27–31页。
=== 重子、双夸克与反对称色态

两个夸克的色表示分解为
$
  bold(3) ⊗ bold(3) = bold(6) ⊕ overline(bold(3)).
$
六重态对称，含 $R R$、$G G$、$B B$ 及三个异色对的对称叠加。反三重态由 $(G B-B G)/sqrt(2)$、$(B R-R B)/sqrt(2)$、$(R G-G R)/sqrt(2)$ 张成。用 Levi-Civita 张量将反对称的两个基本指标收缩后，留下一个反三重态指标。两个夸克可处于这种双夸克（diquark）关联，与第三个夸克组成单态。
$
  (bold(3) ⊗ bold(3)) ⊗ bold(3)
    &= (bold(6) ⊗ bold(3)) ⊕ (overline(bold(3)) ⊗ bold(3)) \
    &= (bold(10) ⊕ bold(8)) ⊕ (bold(8) ⊕ bold(1)).
$

#figure(
  image("pic/ch6/qcd3-diquark-representations.png", width: 98%),
  caption: [两个夸克的色三重态直积。对称六重态与反三重态分别以不同权图标出。],
)
#figure(
  image("pic/ch6/qcd3-baryon-representations.png", width: 97%),
  caption: [双夸克的色反三重态与第三个夸克可构成重子色单态。下方用 $Lambda$ 和三夸克场的图像示意。],
)

三个夸克的归一化色单态为
$
  ket((q q q)_1)
    &= 1/sqrt(6) sum_(i,j,k) epsilon_(i j k) ket(c_i c_j c_k) \
    &= 1/sqrt(6) (ket(R G B)+ket(G B R)+ket(B R G) \
    &quad - ket(R B G)-ket(B G R)-ket(G R B)).
$
三个颜色都不同，任意交换两个色指标时都变号。在任一选定的夸克对 $(i,j)$ 中，颜色处于反三重态。以 $R B$ 分量为例，可交换 $g_8$ 保持颜色，也可交换非对角胶子使 $R B -> B R$。六个初态分量的贡献相同。交换末态的反对称系数使第二项变号，总色因子为
$
  C_(q q,overline(bold(3)))
    &=6 (1/sqrt(6))^2 1/2 [(1/sqrt(6))(-2/sqrt(6))-1] \
    &= 1/2 (-2/6-1)=-2/3 .
$
这解释了反三重态中两个夸克的短程吸引，强度是 $q overline(q)$ 色单态的一半。以反三重态作为一个整体时，它和第三个色三重态还可组成单态。反重子交换所有色和反色，得到共轭的单态。

#figure(
  image("pic/ch6/qcd3-baryon-exchange.png", width: 96%),
  caption: [同一个 $R B$ 初态下保持颜色和交换颜色的两项贡献，右图为六个色分量的符号。],
)
#figure(
  image("pic/ch6/qcd3-baryon-colors.png", width: 80%),
  caption: [重子与反重子的配色示意。右图的 $u,d,d$ 表示中子的价味组成，其颜色分配仍需作反对称叠加。],
)

也可用二次 Casimir 算符校验。令 $T_i dot T_j = sum_a T_i^a T_j^a$。在给定两体不可约表示 $R_(i j)$ 中，
$
  T_i dot T_j=1/2 [C_2(R_(i j))-C_2(R_i)-C_2(R_j)].
$
$C_2(bold(1))=0$，$C_2(bold(3))=C_2(overline(bold(3)))=4/3$，$C_2(bold(6))=10/3$。把 $R_(i j)$ 依次取色单态、反三重态和六重态，便分别得到 $-4/3,-2/3,+1/3$。

#block(breakable: false)[
  *思考题（多选）* 选择正确表述。
  - A. 介子中正、反夸克颜色必须相反。
  - B. 重子的三个夸克必须是不同颜色。
  - C. 不存在由两个夸克单独组成的强子，因为 $q q$ 无法组成色单态。
  - D. 介子中夸克的颜色永远不变。

  选 A、B、C。A、B 是固定色基下对每个非零波函数分量的约束。D 忽略了胶子交换可以同时改变配对中的两个色指标。
]

// QCD3 第32–38页。
=== 色磁相互作用与超精细分裂

氢原子中，电子与质子的磁矩可写成 $bold(mu)_i=g_i q_i bold(S)_i/(2m_i)$。在 $S$ 波的 Fermi 接触相互作用下，
$
  Delta E_"hf" prop -bold(mu)_e dot bold(mu)_p prop -q_e q_p bold(S)_e dot bold(S)_p.
$
$q_e q_p<0$，自旋三重态 $attach(S,tl:3)_1$ 比单态 $attach(S,tl:1)_0$ 高。该超精细间隔远小于普通原子跃迁间隔。自旋-轨道耦合与外磁场进一步带来精细结构与 Zeeman 分裂，分别对应图中的两组分支。

#figure(
  image("pic/ch6/qcd3-hydrogen-zeeman.png", width: 87%),
  caption: [氢原子的自旋-轨道分支及弱磁场中的反常 Zeeman 分裂。电子-质子磁矩耦合的超精细结构由正文中的接触项给出。],
)

普通 $L=0$ 介子的两个自旋 $1/2$ 可耦合为矢量三重态 $attach(S,tl:3)_1$ 或赝标单态 $attach(S,tl:1)_0$。$K^*$ 与 $K$ 的间隔约 $0.4 "GeV"$，第 40 页以 $395 "MeV"$ 作为估算值。八重态核子和十重态 $Delta$ 的代表间隔 $m(Delta)-m(p)$ 约为 $293 "MeV"$。重子是三体系统，分类按总自旋 $J=1/2,3/2$，八重态中也可有自旋为一的夸克对子，须对三个对子求和。

#figure(
  image("pic/ch6/qcd3-kaon-hyperfine.png", width: 97%),
  caption: [赝标介子和矢量介子多重态，圈出 $K$ 与 $K^*$ 的代表质量。],
)
#figure(
  image("pic/ch6/qcd3-baryon-hyperfine.png", width: 97%),
  caption: [轻重子八重态、十重态及 $p$ 和 $Delta^+$ 的代表质量。],
)

单胶子交换的非相对论约化产生类似的自旋-自旋项。令 $bold(sigma)_i=2bold(S)_i$，在树级 Dirac 耦合中，色磁矩按 $bold(mu)_(c i)^a=(g_s/(2m_i)) bold(sigma)_i T_i^a$ 计。接触势可写为
$
  V_(i j)^("ss")(bold(r)_(i j))
  = - (8 pi alpha_s)/(3m_i m_j)(T_i dot T_j)(bold(S)_i dot bold(S)_j) delta^3(bold(r)_(i j)).
$
$S$ 波期望值还依赖原点附近的波函数。为了与质量差的课堂估算对应，记
$
  Delta E_(i j)=-K_(i j) alpha_s C_(i j) 2 chevron.l bold(S)_i dot bold(S)_j chevron.r,
  quad K_(i j)= (4 pi)/(3m_i m_j) chevron.l delta^3(bold(r)_(i j)) chevron.r.
$
这个式子区分了色因子、质量、空间波函数及自旋耦合。色磁作用随 $alpha_s$ 增强。与第五章的电子反常磁矩最低阶 $a_e=(g-2)/2 approx alpha/(2 pi)$ 一并比较时，应区分电子顶点的辐射修正和两个磁矩之间的交换，氢的超精细结构在树级已有贡献。

对介子，
$
  chevron.l bold(J)^2 chevron.r
    &= chevron.l (bold(S)_1+bold(S)_2)^2 chevron.r, \
  2 chevron.l bold(S)_1 dot bold(S)_2 chevron.r
    &= J(J+1)-s_1(s_1+1)-s_2(s_2+1) = J(J+1)-3/2.
$
$J=0$、$J=1$ 的值分别为 $-3/2$ 与 $+1/2$。代入 $C_(q overline(q),1)=-4/3$ 得
$
  m(attach(S,tl:3)_1)-m(attach(S,tl:1)_0)
    = -K_(q overline(q)) alpha_s (-4/3) (1/2+3/2)
    = 8/3 K_(q overline(q)) alpha_s .
$
对重子，
$
  Sigma_S &= 2 chevron.l bold(S)_1 dot bold(S)_2 + bold(S)_2 dot bold(S)_3
    + bold(S)_3 dot bold(S)_1 chevron.r \
  &= J(J+1)- sum_(i=1)^3 s_i(s_i+1)= J(J+1)-9/4.
$
$J=1/2$ 给 $-3/2$，$J=3/2$ 给 $+3/2$。给各对等效的 $K_(q q)$ 并用 $C_(q q,overline(bold(3)))=-2/3$，近似得到
$
  m(bold(10))-m(bold(8))=-K_(q q) alpha_s (-2/3)(3/2+3/2)
    = 2 K_(q q) alpha_s.
$
两种质量分裂都为正。若为对照取两体系相同的 $K$ 与 $alpha_s$，介子与重子的质量差之比为 $4/3$，定性符合 $K^*-K$ 大于 $Delta-p$。实际比较不同味和不同体系时，$K$ 与 $alpha_s$ 的有效取值会随能标和波函数改变。

// QCD3 第39–40页。
=== 电磁与色相互作用的比较

#figure(
  table(
    columns: (0.73fr, 1fr, 1.15fr),
    table.header([性质], [QED], [QCD]),
    [规范群], [$"U"(1)$，Abel 群], [$"SU"(3)_c$，非 Abel 群],
    [场量子], [一种电中性光子], [八种胶子，按色伴随表示变换],
    [树级自作用], [纯 Maxwell 项给出二次场强，没有三、四光子顶点], [场强的对易子项产生三、四胶子顶点],
    [规范与可观测量], [固定规范方便计算，物理截面和电荷的取值保持不变], [固定规范亦可计算，物理截面规范不变。孤立可见的强子是色单态，单个红、绿、蓝分量依赖色基],
  ),
  caption: [Abel 与非 Abel 规范理论的顶点和可观测量。],
)

#block(breakable: false)[
  *思考题（主观）* 如何理解 $M(K^*)-M(K)=395 "MeV"$ 大于 $M(D^*)-M(D)=142 "MeV"$？$M(B^*)-M(B)$ 又是多少？

  对重-轻介子，接触项带有 $1/(m_Q m_q)$。当重夸克质量 $m_Q$ 增大、轻自由度分布变化较小时，超精细间隔大致按 $1/m_Q$ 下降。不同体系的 $alpha_s$ 与原点波函数也会变化。由 $m_(B^*) approx 5325 "MeV"$ 和 $m_B approx 5279 "MeV"$ 估算，$M(B^*)-M(B)$ 约 $45 "MeV"$，小于粲介子的对应间隔。
]

// QCD3 第41–45页。
=== 多夸克候选态与可检验的内部结构

色约束适用于任意数目的夸克和胶子。例如，两个 $q overline(q)$ 色单态相乘可形成总色单态，也可以先让两个夸克配成 $overline(bold(3))$、两个反夸克配成 $bold(3)$，再收缩为单态。四夸克候选态 $q q overline(q) overline(q)$、五夸克候选态 $q q q q overline(q)$ 和六夸克双重子候选体系均与色单态条件相容。对同一组量子数，紧致多夸克态、邻近阈值的强子分子态及重散射等机制可能产生可比较的信号。格点研究与实验谱共同约束这些解释。

#figure(
  image("pic/ch6/qcd3-exotic-compositions.png", width: 96%),
  caption: [普通介子和重子、四夸克、五夸克、双重子、强子分子、胶球和混杂态的组分图解。],
)
#figure(
  image("pic/ch6/qcd3-exotic-history.png", width: 100%),
  caption: [Liupan An 整理的重味奇异强子候选态时间图。年表为选录，保留标注的实验合作组和发现年份。],
)

*含粲四夸克候选态。* 在 $e^+e^-$ 反应中，BESIII 观察到 $pi^± J slash psi$ 谱的 $Z_c(3900)$ 和 $pi^± h_c$ 谱的 $Z_c(4020)$。带电粲偶素样峰同时含隐粲与非零电荷，单纯的 $c overline(c)$ 价组成无法提供这些量子数。LHCb 的 $T_(c c)^+$ 在 $D^0D^0pi^+$ 谱中出现，靠近 $D^{*+}D^0$ 阈值，其开粲量子数支持 $c c overline(u) overline(d)$ 的四夸克价组分。#link("https://arxiv.org/abs/1303.5949")[BESIII，$Z_c(3900)$]，#link("https://arxiv.org/abs/1309.1896")[BESIII，$Z_c(4020)$]，#link("https://arxiv.org/abs/2109.01038")[LHCb，$T_(c c)^+$]。

#figure(
  image("pic/ch6/qcd3-zc-spectra.png", width: 93%),
  caption: [BESIII 的带电 $Z_c(3900)$、$Z_c(4020)$ 信号，图中同时保留拟合、背景与边带。],
)
#figure(
  grid(
    columns: (1.5fr, 0.56fr),
    gutter: 1em,
    align: horizon,
    image("pic/ch6/qcd3-tcc-spectrum.png", width: 100%),
    image("pic/ch6/qcd3-exotic-artists.png", width: 100%),
  ),
  caption: [LHCb 的 $D^0D^0 pi^+$ 谱和开粲阈值。右为另一含粲四夸克组分的示意图。],
)

*全粲候选态。* CMS 的双 $J slash psi$ 谱与 ATLAS 的 $J slash psi+psi(2S)$ 谱出现全粲候选结构。2025 年 CMS 利用两束 $J slash psi$ 衰变为四个 μ 子的角分布，测得三个候选态 $X(6600),X(6900),X(7100)$ 的宇称和电荷共轭均与 $+1$ 一致。自旋与 $J=2$ 相容，排除 $J=0$ 的置信水平为 $95%$，排除 $J=1$ 为 $99%$。角分布使用两矢量介子的螺旋度与各自衰变角，对内部四夸克组分的排列仍要结合其他可观测量。#link("https://arxiv.org/abs/2506.07944")[CMS，arXiv:2506.07944]。

#figure(
  grid(
    columns: (1fr, 0.95fr),
    gutter: 0.8em,
    align: horizon,
    image("pic/ch6/qcd3-cms-dijpsi.png", width: 100%),
    image("pic/ch6/qcd3-atlas-dicharmonium.png", width: 100%),
  ),
  caption: [CMS 与 ATLAS 的双粲偶素质量谱。两幅历史图都保留原实验的 Preliminary 标记，碰撞能量均为 $13 "TeV"$。],
)
#figure(
  grid(
    columns: (1.6fr, 0.64fr),
    gutter: 1em,
    align: horizon,
    image("pic/ch6/qcd3-cms-exotic-fit.png", width: 100%),
    image("pic/ch6/qcd3-all-charm-model.png", width: 100%),
  ),
  caption: [CMS 后续分析中三个全粲峰的双 $J slash psi$ 谱拟合，右为 $c c overline(c) overline(c)$ 示意。],
)
#figure(
  image("pic/ch6/qcd3-cms-exotic-angles.png", width: 96%),
  caption: [两组 $J slash psi -> mu^+mu^-$ 角度及两种四夸克组分排列。$lambda_(1,2)$ 为两矢量介子的螺旋度，$Omega_(1,2)$ 表示相应衰变方向。],
)

*隐粲五夸克候选态。* 2019 年，LHCb 在 $Lambda_b^0 -> J slash psi p K^-$ 的 $J slash psi p$ 谱中发现 $P_c(4312)^+$，显著性为 $7.3 sigma$。原有的 $P_c(4450)^+$ 结构被分辨为 $P_c(4440)^+$ 和 $P_c(4457)^+$ 两个窄峰，两峰描述的显著性为 $5.4 sigma$。它们的最低价味组成是 $u u d c overline(c)$，靠近 $Sigma_c^+ overline(D)^0$ 与 $Sigma_c^+ overline(D)^(*)^0$ 阈值。分子图把近阈结构画成开粲重子与反粲介子，紧致图则把五个价组分画在同一色中性体系中。两类结构都可能经过重排产生 $J slash psi p$，需要借助自旋宇称、多个产生和衰变道进一步辨认。#link("https://arxiv.org/abs/1904.03947")[LHCb，arXiv:1904.03947]。

#figure(
  grid(
    columns: (1.8fr, 1fr),
    gutter: 0.9em,
    align: horizon,
    image("pic/ch6/qcd3-lhcb-pc-spectrum.png", width: 100%),
    image("pic/ch6/qcd3-lhcb-pc-models.png", width: 100%),
  ),
  caption: [LHCb 隐粲五夸克峰、邻近阈值及强子分子与紧致五夸克的两种组分示意。],
)

// QCD4 第1页为目录。第2–3页复习QED有效电荷及其提取。
== 强耦合常数的跑动 <qcd-running>

=== QED的参照

量子场论将不同能标下的辐射修正吸收到有效耦合中。取正的硬尺度平方$Q^2$，比较同一有效理论在参考尺度$mu$和$Q$处的耦合。在一圈领头对数近似下，QED给出
$
  alpha(Q^2)=alpha(mu^2)/(1-frac(z_f alpha(mu^2),3pi)ln(Q^2/mu^2)),
  quad z_f=sum_f N_(c,f) e_f^2 .
$
这里$e_f$是以$e$为单位的电荷，$N_(c,f)$是色重数。在$10 "GeV"< Q <100 "GeV"$的示例区间，计入$e,mu,tau$和$u,d,s,c,b$，有
$
  z_f=3+3 times 4/9 times 2+3 times 1/9 times 3=20/3,
  quad alpha^(-1)(Q^2)=alpha^(-1)(mu^2)-z_f/(3pi)ln(Q^2/mu^2).
$
能标远高于$2m_f$时，可以在领头对数计数中纳入相应费米子。实验测量截面、能级或磁矩，再用理论计算拟合$alpha$。低能电子磁矩与QED计算结合，可以高精度确定$alpha(0)$。例如2006年由电子磁矩得到的$alpha$相对精度约为$0.7$ ppb，磁矩测量的相对精度约为$0.7$ ppt。2010年CODATA调整值为$alpha^(-1)=137.035999074(44)$。前者是单项测量的精度，后者是常数评估值。#footnote[Gabrielse等，#link("https://doi.org/10.1103/PhysRevLett.97.030802")[Phys. Rev. Lett. 97, 030802 (2006)]。Mohr、Taylor与Newell，#link("https://doi.org/10.1103/RevModPhys.84.1527")[Rev. Mod. Phys. 84, 1527 (2012)]。]
// 第3页投影片给 137.035999074(94)，中心值对应CODATA 2010，正式评估的不确定度是(44)。

#figure(
  grid(columns: (1fr, 0.75fr), gutter: 1em, align: center + horizon,
    stack(dir: ttb, spacing: 0.7em,
      image("pic/ch6/qcd4-qed-loop-series.png", width: 100%),
      image("pic/ch6/qcd4-qed-running-charge.png", width: 100%),
    ),
    image("pic/ch6/qcd4-qed-running-data.png", width: 100%),
  ),
  caption: [QED高阶修正、真空极化插入及跑动$alpha$与定值假设的比较],
)

// QCD4 第4–8页。
=== 夸克屏蔽与胶子反屏蔽

定义强耦合常数$alpha_s=g_s^2/(4pi)$。夸克-反夸克圈的真空极化给出类似QED的屏蔽作用。胶子携带色荷，自身有三胶子和四胶子耦合，所以QCD还包含纯胶子回路及非Abel的顶点修正。完整的规范不变计算给出相反符号的规范场贡献，在物理味数下由反屏蔽主导。远距离分辨的有效色耦合更强，短距离分辨的有效色耦合更弱。

#figure(
  stack(dir: ttb, spacing: 0.7em,
    image("pic/ch6/qcd4-qcd-loop-series.png", width: 82%),
    image("pic/ch6/qcd4-qcd-vertex-series.png", width: 88%),
  ),
  caption: [QCD高阶修正示意。除夸克圈外，胶子传播与顶点还受到胶子自作用的修正],
)

#figure(
  grid(columns: (1fr, 1fr), gutter: 1em, align: center + horizon,
    image("pic/ch6/qcd4-screening.png", width: 100%),
    image("pic/ch6/qcd4-magnetic-analogy.png", width: 95%),
  ),
  caption: [屏蔽与反屏蔽示意。抗磁响应削弱外磁场，顺磁响应增强外磁场，可以类比两种响应的符号],
)

#figure(
  stack(dir: ttb, spacing: 0.6em,
    image("pic/ch6/qcd4-model-illustrations-1.png", width: 81%),
    image("pic/ch6/qcd4-model-illustrations-2.png", width: 64%),
  ),
  caption: [两组生成式插图，依次出自Google Nano Banana Pro和ChatGPT 5.2，仅用于说明屏蔽方向],
)

在QED的屏蔽示意中，靠近中心正电荷的一侧应由负电荷贡献。色荷的两体作用取决于所处的色表示。色算符$T_1^a T_2^a$在不同表示中具有不同的本征值，决定交换势的符号。跑动方程描述固定理论中相互作用强度如何随探测尺度改变。

// QCD4 第8–12页。
=== 一圈跑动、夸克阈值和QCD标度

对$"SU"(3)_C$，设$n_f$为活跃夸克味数。一圈系数和跑动方程为
$
  beta_0&=11-2/3 n_f=(33-2n_f)/3, \
  (dif alpha_s)/(dif ln Q^2)&=-beta_0/(4pi) alpha_s^2+O(alpha_s^3), \
  alpha_s^(-1)(Q^2)&=alpha_s^(-1)(mu^2)+(33-2n_f)/(12pi)ln(Q^2/mu^2), \
  alpha_s(Q^2)&=alpha_s(mu^2)/(1+alpha_s(mu^2)(33-2n_f)/(12pi)ln(Q^2/mu^2)).
$
$33$来自规范场的反屏蔽项，$-2n_f$来自夸克圈。由于物理上$n_f<=6$，$beta_0>0$，在微扰区增大$Q$使$alpha_s$变小。这就是Gross、Politzer和Wilczek于1973年阐明的*渐近自由*，三人获2004年Nobel物理学奖。#footnote[Gross与Wilczek，#link("https://doi.org/10.1103/PhysRevLett.30.1343")[Phys. Rev. Lett. 30, 1343 (1973)]。Politzer，#link("https://doi.org/10.1103/PhysRevLett.30.1346")[Phys. Rev. Lett. 30, 1346 (1973)]。]

#figure(image("pic/ch6/qcd4-nobel.png", width: 69%), caption: [从左至右为Frank Wilczek、David Gross和David Politzer])

参考尺度$mu$可选择，实验输入决定的是给定重整化方案和尺度上的$alpha_s(mu^2)$。对不同的运动学过程，可选量级相近的正硬尺度，例如类空散射的$-q^2$或高能湮灭的$s$。领头对数公式可使用相同的正尺度变量，实际可观测量仍有各自的类空或类时系数函数。夸克质量远小于硬尺度时可视为活跃味。跨过重夸克质量区域时，在相应的匹配尺度连接不同$n_f$的有效理论。

将参考尺度与耦合组合成具有质量量纲的积分常数$Lambda_"QCD"$，
$
  Lambda_"QCD"^2(n_f)&=mu^2 exp(-12pi/((33-2n_f) alpha_s(mu^2))), \
  alpha_s(Q^2)&=12pi/((33-2n_f) ln(Q^2/Lambda_"QCD"^2)).
$
固定$n_f$时，$alpha_s^(-1)$对$ln Q^2$为直线。改变$n_f$会改变斜率。用各味数区间对应的$Lambda_"QCD"^(n_f)$并做阈值匹配，可在领头阶接起这些直线。常见历史数值约为$Lambda^(5)=215 "MeV"$、$Lambda^(4)=300 "MeV"$、$Lambda^(3)=340 "MeV"$，具体数值随微扰阶数和方案而异。$Lambda_"QCD"$标定从可用微扰的高能区进入非微扰区的典型尺度。

#figure(image("pic/ch6/qcd4-perturbation-series.png", width: 78%), caption: [用树图和高阶图组织微扰振幅。每增加一个量子回路，通常多一阶小耦合])

对固定过程，振幅可示意为$cal(M)_(f i)=alpha cal(M)_"LO"+alpha^2 sum_j cal(M)_(1 j)+dots$，具体起始阶由顶点数决定。低能QED中$alpha approx 1/137$，只要没有大的对数或其他增强，低阶项通常已给出良好近似。QCD在$Q>>Lambda_"QCD"$时可用微扰。把一圈式推到$Q=Lambda_"QCD"$时，分母形式上为零，说明近似已失效。低能强子物理可以用格点QCD进行非微扰计算，也可以用手征有效理论在低能自由度中重新选择小展开参数。全息QCD是另一类模型方法。

// QCD4 第13–15页。右图的 PDG 汇总采用当时发表值。
=== 如何从实验提取$alpha_s$

正负电子湮灭在远离共振和重味阈值、且电弱效应可忽略时，
$
  R(s)=(sigma(e^+ e^- arrow "hadrons"))/(sigma(e^+ e^- arrow mu^+ mu^-))
  =3 sum_q e_q^2 (1+alpha_s(s)/pi+O(alpha_s^2)).
$
用三色和可产生的夸克电荷平方和预测台阶，再由截面相对台阶的偏离提取$alpha_s$。三喷注率在领头阶正比于$alpha_s$，因为比$q overline(q)$态多出一次硬辐射。四喷注还可由双胶子辐射、三胶子顶点和胶子裂变为夸克对产生。喷注定义、事件选择和高阶理论都参与实际拟合。

#figure(image("pic/ch6/qcd4-r-data.png", width: 88%), caption: [正负电子湮灭的$R$值、夸克阈值阶梯以及共振峰])

#figure(
  grid(columns: (1.17fr, 0.83fr), gutter: 0.7em, align: center + horizon,
    image("pic/ch6/qcd4-jets.png", width: 100%),
    image("pic/ch6/qcd4-hera-f2.png", height: 7.9cm),
  ),
  caption: [喷注事例及其部分子图，和HERA等实验在固定$x$处测得的$F_2$标度破坏],
)

喷注图所处的部分子层面还可比较胶子交换与光子交换的角分布。例如无质量、不同味夸克的$t$道弹性散射，令$Q^2=-hat(t)$，
$
  (dif sigma)/(dif Q^2)
  =(4pi alpha_s^2)/(9Q^4) [1+(1-Q^2/hat(s))^2].
$
这是两个夸克的部分子散射式，$4/9$来自颜色求和与平均。$e^+e^-$湮灭的喷注率应用相应的湮灭振幅和多体相空间。
// QCD4 第14页将上式放在正负电子喷注图下。按 \hat s 和 Q^2 形式，它是不同味夸克散射的 Born 结果。

固定Bjorken $x$时结构函数随$Q^2$的演化对$alpha_s$敏感，需要结合PDF用DGLAP演化拟合。各测量的灵敏度不同。$R$与$tau$的强子宽度的最低阶修正常写成$1+O(alpha_s)$，三喷注率的领头项为$O(alpha_s)$，矢量重夸克偶素湮灭到三胶子的短程宽度含$alpha_s^3$。还可以结合格点计算、重夸克偶素、强子对撞机等结果。PDG 2023汇总的世界平均为$alpha_s(M_Z^2)=0.1180 plus.minus 0.0009$。#footnote[#link("https://pdg.lbl.gov/2024/reviews/rpp2024-rev-qcd.pdf")[Particle Data Group, Quantum Chromodynamics，2024版]。]

#figure(
  grid(columns: (0.8fr, 1.2fr), gutter: 0.9em, align: center + horizon,
    image("pic/ch6/qcd4-qed-qcd-coupling.png", height: 5.65cm),
    image("pic/ch6/qcd4-pdg-running.png", width: 100%),
  ),
  caption: [跨尺度比较QED与QCD耦合，以及不同过程提取的$alpha_s$。低能示意图中的强耦合外推只反映趋势],
)

// QCD4 第16–22页。
=== 反屏蔽、禁闭和强子化

从反屏蔽图像看，向更长距离观察会分辨到更强的有效色耦合。以基本表示的独立夸克为外部色源，非微扰真空使它周围形成色场。物理可观测的强子可以是颜色单态$q overline(q)$，也可以是颜色波函数全反对称的$q q q$态。色单态组合的长距离场可被屏蔽，具有有限能量。在含动力学夸克的QCD中，单个被拉出的色源会经产生额外夸克对重组成强子。渐近自由和禁闭分别描述短距和长距，单独把微扰耦合外推到低能无法推出禁闭。

#figure(
  grid(columns: (1fr, 1fr), gutter: 0.9em, align: center + horizon,
    image("pic/ch6/qcd4-color-clouds.png", width: 100%),
    image("pic/ch6/qcd4-meson-fields.png", width: 100%),
  ),
  caption: [介子和重子的色单态示意，以及介子中夸克、反夸克之间的色场],
)

对普通电荷，静态电场向空间展开，场能密度随距离降低。质量为$m$的媒介子给出$exp(-m r)/r$型静态势，Coulomb势对应$m=0$。重夸克和重反夸克的势常用Cornell形式近似，
$
  V_(q overline(q))(r)=-4 alpha_s/(3r)+kappa r + "常数".
$
短距项来自单胶子交换，$4/3$是单态的色因子。长距场能集中在色流管。流管延长时横截面约保持不变，能量随$r$增长，张力$kappa$给出单位长度的场能。实际距离的典型尺度约$1 "fm"$，与具体强子或外源能量有关。

#figure(
  grid(columns: (1fr, 1fr), gutter: 1em, align: center + horizon,
    image("pic/ch6/qcd4-electric-field.png", width: 100%),
    image("pic/ch6/qcd4-flux-tube.png", width: 100%),
  ),
  caption: [正反电荷的电场线随距离展开。正反色源之间形成狭窄色流管，且可因成对产生而断裂],
)

高能探针把介子中的夸克打离反夸克时，存入流管的能量足够大就可产生一个额外的$q overline(q)$对，原来的两端分别与新生色源组成介子。重子可用三条色流管在交汇处相接的图像。在初始能量较高时，多次裂变和成对产生把部分子演化成强子喷注，这一过程称为*强子化*。DIS中的硬散射分辨的是小距离，硬过程可以把入射部分子近似成准自由粒子。散射后的颜色仍通过辐射和强子化重组。软辐射通常更丰富，既因为相应耦合较大，也与辐射矩阵元的软、共线增强有关。

#figure(
  grid(columns: (1fr, 1.06fr), gutter: 0.7em, align: center + horizon,
    image("pic/ch6/qcd4-hadronization-stages.png", width: 100%),
    image("pic/ch6/qcd4-hadronization-jet.png", width: 100%),
  ),
  caption: [色流管多次断裂以及正负电子湮灭后的部分子簇射与强子化],
)

// QCD4 第23–24页。
=== OZI压低与重夸克偶素衰变

*Okubo–Zweig–Iizuka规则（OZI规则）*指只有胶子线连接初、末态，原有的夸克线必须湮灭的强子振幅往往受到压低。典型例子是隐藏奇异、粲或底的矢量介子$phi(s overline(s))$、$J slash psi(c overline(c))$、$Upsilon(b overline(b))$衰变到不含相应重味或奇异味的轻强子末态。$J slash psi$的开粲通道在运动学上关闭，
$
  M_(J slash psi) approx 3096.90 "MeV" < 2 M_(D^0), quad M_(D^0) approx 1864.84 "MeV".
$

#figure(
  grid(columns: (1fr, 1fr), gutter: 0.7em, align: center + horizon,
    image("pic/ch6/qcd4-ozi-forbidden-by-mass.png", width: 100%),
    image("pic/ch6/qcd4-ozi-three-gluon.png", width: 100%),
  ),
  caption: [左为保留粲夸克线的开粲道，其阈值高于$J slash psi$。右为经三胶子到轻强子的示意，图中$C=0$表示净粲量],
)

- 单胶子属于颜色八重态，无法承接颜色单态的初态。
- 色单态的双胶子具有正电荷共轭宇称，与$J^(P C)=1^(--)$不符。两个相同无质量矢量玻色子的在壳态也受Landau–Yang定理限制。
- 三胶子可组合成颜色单态和所需的负电荷共轭宇称、$J=1$。每个顶点给出一个$g_s$，所以领头短程宽度正比于$alpha_s^3$，还含偶素波函数和相空间等因素。在母粒子静止系，三个胶子的能量之和为$m_V$，单个胶子的典型能量量级为$m_V/3$。对用于计算领头短程宽度的在壳胶子，四动量平方为零。

只做耦合数量级比较，以矢量介子的质量为典型硬尺度，$0.5^3 approx 0.13$、$0.3^3 approx 0.03$、$0.2^3=0.008$依次示意$phi$、$J slash psi$和$Upsilon$。它们不是三种粒子的预测分支比。$phi$所处的低能区尤其需要非微扰描述。

// QCD4 第25–28页。
== 强子质量的起源 <qcd-hadron-mass>

=== 流夸克质量、组分质量和质子质量

*流夸克质量*是QCD拉格朗日密度中$-m_q overline(q)q$的重整化参数。标准模型的夸克质量源于Yukawa耦合及电弱对称性破缺。低能QCD保留有效质量项，质量随重整化方案与尺度而跑动。*组分质量*是低能夸克模型中的有效参数，吸收了一部分来自强相互作用的动力学效应。禁闭使得流夸克质量须借助强子性质、截面或格点计算等间接确定。对$c,b,t$，质量可提供高于$Lambda_"QCD"$的硬尺度。对$u,d,s$，束缚态的非微扰效应尤其重要。

#figure(
  grid(columns: (0.43fr, 1.57fr), gutter: 0.8em, align: center + horizon,
    image("pic/ch6/qcd4-old-quark-masses.png", width: 100%),
    image("pic/ch6/qcd4-quark-masses-pdg2022.png", width: 100%),
  ),
  caption: [不同历史汇编中的夸克量子数和质量。右表的PDG 2022数值须结合各味所用的质量定义和尺度理解],
)

基态氢原子的质量可以拿来比较。以相距无穷远的电子和质子为零相互作用能，
$
  m_"H"=m_p+m_e+E_a, quad E_a approx -13.6 "eV".
$
这里存在可分离组分的参考态。质子约$0.94 "GeV"$，取流质量之和$2m_u+m_d$只约$8$–$9 "MeV"$。质子没有三个静止、彼此远离的自由夸克作为物理参考态。把三价夸克限制在很小的区域，会增大动量和动能。若将三个互补色源重叠，长距离色场可减少，在有限半径处则有夸克运动、胶子场及相互作用能。用$3 Lambda_"QCD"$估算得到约$1 "GeV"$，反映了强相互作用产生质量的典型量级。其他由轻夸克构成的强子同样受到非微扰动力学支配。

#figure(image("pic/ch6/qcd4-mass-dressing.png", width: 57%), caption: [夸克的动量依赖动力学质量函数。图示不同流质量输入下的低动量增强，含手征极限])

*问题*　“97%的质子质量来自色场能量”应怎样理解？

流质量的简单求和说明质子的质量主要由QCD动力学产生。这个估计无法分辨夸克能量、海夸克质量矩阵元、胶子能量和迹反常各自的贡献。定量比较需要给出能量-动量张量分解、重整化方案及尺度。

// QCD4 第29–31页。
=== 能量-动量张量与质量分解

取相对论态归一化，质子前向矩阵元满足$chevron.l P | T^(mu nu) | P chevron.r=2 P^mu P^nu$，取迹后为$2 M_N^2$。QCD中压缩或膨胀尺度的经典对称性会受到量子重整化的修正。设$beta(g_s)=mu dif g_s/dif mu$、$gamma_(m_f)=-mu dif ln m_f/dif mu$，有
$
  T^mu_mu &= beta(g_s)/(2g_s) G_(rho sigma)^a G^(a rho sigma) \
    &quad + sum_(f=u,d,s,c,b,t) (1+gamma_(m_f)) m_f overline(q)_f q_f .
$
前一项是由耦合的跑动产生的*迹反常*贡献。后一项包含显式质量及其反常维数。在低能有效理论中，可将重夸克去耦并把其效应匹配到低能算符。夸克动能的分解需要使用完整张量及其无迹部分。

在季向东的静止系质量分解中，记
$
  M_N=M_q+M_m+M_g+M_a ,
$
依次表示夸克能量项、显式质量项、胶子能量项和迹反常项。图示约$38%$、$8%$、$31%$、$23%$。显式轻夸克质量贡献量级约$100 "MeV"$，涉及价和海的强子矩阵元。各项依赖分解约定，尤其夸克与胶子无迹项须注明重整化方案与尺度。分辨这些项需要计算能量-动量张量的矩阵元。例如 Yang 等在$overline("MS")$方案、$mu=2 "GeV"$的格点结果，按同样次序给出$32(4)(4)%$、$9(2)(1)%$、$36(5)(4)%$和$23(1)(1)%$。#footnote[季向东，#link("https://doi.org/10.1103/PhysRevLett.74.1071")[Phys. Rev. Lett. 74, 1071 (1995)]。Yang等，#link("https://doi.org/10.1103/PhysRevLett.121.212001")[Phys. Rev. Lett. 121, 212001 (2018)]。]

#figure(image("pic/ch6/qcd4-proton-mass-pie.png", width: 59%), caption: [用能量-动量张量分解质子质量的示意比例])

Jefferson Lab的A厅SoLID、B厅CLAS12、C厅$J slash psi$-007和D厅GlueX有相关的阈值产生计划与测量。GlueX的2019年结果给出了阈值附近$J slash psi$光生截面。EIC的物理目标也包括用核子的胶子结构研究质子质量的起源。#footnote[GlueX Collaboration，#link("https://doi.org/10.1103/PhysRevLett.123.072001")[Phys. Rev. Lett. 123, 072001 (2019)]。]

#figure(image("pic/ch6/qcd4-jlab-halls.jpg", width: 97%), caption: [Jefferson Lab四个实验厅及其相关$J slash psi$产生、类时Compton散射与极化测量计划])

=== 由束缚能估计质子尺度

用简单模型估计量级。让三个相对论性夸克位于等边三角形的顶点，边长为$x$。取色场能量约$k x$，每个夸克典型动量$p$，以$p x approx 1$表示量子局域化的代价，
$
  E(x)=3p+k x approx 3/x + k x, \
  (dif E)/(dif x) |_(x=x_p)=-3/x_p^2+k=0, quad k=3/x_p^2.
$
$E''(x_p)=6/x_p^3>0$，故$x_p$使能量极小。令$m_p approx E(x_p)=6/x_p approx 1 "GeV"$，三角形外接圆半径
$
  r_p=x_p/sqrt(3)=6/(sqrt(3) m_p) approx 0.7 "fm",
$
已用$hbar c approx 0.1973 "GeV fm"$换算。这里得到的是束缚尺度的数量级。实测半径需要先指定探针所耦合的算符。

#figure(image("pic/ch6/qcd4-proton-triangle.png", width: 29%), caption: [三个价夸克等距时的几何关系$r_p=x_p/sqrt(3)$])

// QCD4 第32–36页。第36页复用阈值光生图和截面式，新增D项与压力、剪切应力的关系。
=== 近阈$J slash psi$产生与引力形状因子

电磁形状因子参数化电流算符在不同动量质子态之间的矩阵元。*引力形状因子*（gravitational form factors，GFFs）相应地参数化能量-动量张量的矩阵元。对$q$和$g$分量，$A_(q,g), B_(q,g), D_(q,g)=4C_(q,g)$描述动量、角动量和机械结构，分别在有关矩阵元中的不同Lorentz结构前出现。对分量$i=q,g$，$A_i(0)$是给定尺度上的前向动量分数，总角动量贡献为$J_i=[A_i(0)+B_i(0)]/2$。

重矢量偶素的近阈值光生或电生可探测胶子结构。以$gamma p arrow J slash psi p$为例，光子耦合到重夸克对，质子一侧由胶子算符描述。近阈值大偏斜度下，保留主要的自旋2算符并简化自旋结构，可用如下模型形式拟合截面，
$
  (dif sigma)/(dif t) =
  cal(N) e^2/(64pi (s-M_N^2)^2)
  abs(A_g(t)+eta^2 D_g(t))^2/A_g(0)^2 .
$
$eta$为表征纵向动量差的偏斜变量，$s$为光子-质子的总能量平方，$t$为质子动量转移平方。$cal(N)$含偶素产生的归一化。完整分析依赖因子化、所用GPD或模型，以及保留的自旋项。#footnote[Y. Guo、季向东与Y. Liu，#link("https://doi.org/10.1103/PhysRevD.103.096010")[Phys. Rev. D 103, 096010 (2021)]。]

#figure(image("pic/ch6/qcd4-photoproduction.png", width: 63%), caption: [光生矢量介子的胶子交换示意。重$J slash psi$提供探测胶子结构的硬尺度])

在$J slash psi$-007实验中，电子束产生的轫致辐射光子打到质子靶，用HMS与SHMS谱仪记录$J slash psi arrow e^+ e^-$的轻子对，重建$gamma p arrow J slash psi p$。Duran等将不同$E_gamma$区间的截面按两类胶子模型比较。对$A_g(t)$、$C_g(t)$可采用三极点（tripole）参数化，指数是$3$，
$
  A_g(t)=A_g(0)/(1-t/m_A^2)^3, quad
  C_g(t)=C_g(0)/(1-t/m_C^2)^3 .
$
同一分析中，单独拟合部分截面的偶极曲线可作对照。两个胶子模型拟合均采用CT18输入$A_g(0)=0.414(8)$。由$A_g'(0)=3 A_g(0)/m_A^2$及两种半径的定义，得到
$
  chevron.l r_m^2 chevron.r_g
    &=6 A_g'(0)/A_g(0)-6 C_g(0)/(M_N^2 A_g(0))
     =18/m_A^2-6 C_g(0)/(M_N^2 A_g(0)), \
  chevron.l r_s^2 chevron.r_g
    &=6 A_g'(0)/A_g(0)-18 C_g(0)/(M_N^2 A_g(0))
     =18/m_A^2-18 C_g(0)/(M_N^2 A_g(0)).
$
前者对应胶子能量分布定义下的质量半径，后者为标量半径。用GPD拟合值提取这些半径还涉及对分量能量-动量张量的近似。上式给出的单位为$"GeV"^(-2)$。

#figure(
  stack(dir: ttb, spacing: 0.65em,
    grid(columns: (0.75fr, 1.25fr), gutter: 0.65em, align: center + horizon,
      image("pic/ch6/qcd4-jpsi-007-reaction.png", width: 100%),
      image("pic/ch6/qcd4-jpsi-007.jpg", width: 100%),
    ),
    image("pic/ch6/qcd4-jpsi-007-photo.jpg", width: 100%),
  ),
  caption: [Hall C的$J slash psi$-007光生反应、HMS与SHMS谱仪和现场照片],
)

#figure(
  grid(columns: (1fr, 1fr), gutter: 0.8em, align: center + horizon,
    image("pic/ch6/qcd4-jpsi-gff.png", height: 8.8cm),
    image("pic/ch6/qcd4-jpsi-differential.png", height: 10cm),
  ),
  caption: [左为不同分析得到的胶子$A_g$、$D_g$。右为分光子能量区间的微分截面和模型拟合],
)

#figure(
  text(9pt, table(
    columns: (1.17fr, 0.7fr, 1fr, 1fr, 1.12fr, 1.06fr, 1.06fr),
    align: (left, center, center, center, center, center, center),
    table.header([方法], [$chi^2/"n.d.f."$], [$m_A$ (GeV)], [$m_C$ (GeV)], [$C_g(0)$], [$r_(m,g)$ (fm)], [$r_(s,g)$ (fm)]),
    [全息QCD], [$0.925$], [$1.575 plus.minus 0.059$], [$1.12 plus.minus 0.21$],
      [$-0.45 plus.minus 0.132$], [$0.755 plus.minus 0.035$], [$1.069 plus.minus 0.056$],
    [GPD], [$0.924$], [$2.71 plus.minus 0.19$], [$1.28 plus.minus 0.5$],
      [$-0.20 plus.minus 0.11$], [$0.472 plus.minus 0.042$], [$0.695 plus.minus 0.071$],
    [格点QCD], [—], [$1.641 plus.minus 0.043$], [$1.07 plus.minus 0.12$],
      [$-0.483 plus.minus 0.133$], [$0.7464 plus.minus 0.025$], [$1.073 plus.minus 0.066$],
  )),
  caption: [Duran等（2023）给出的胶子GFF参数及两类半径。全息QCD和GPD的形状函数均用三极点形式],
)

通常引用的质子电荷半径约$0.84 "fm"$。全息拟合与表列格点计算的胶子质量半径较小，标量半径较大，对应下图的内核和外层示意。表中GPD拟合的标量半径则较小。有限的$t$覆盖和分辨率使$t=0$外推有模型依赖，比较时应同时报告所用拟合。#footnote[Duran等，#link("https://doi.org/10.1038/s41586-023-05730-4")[Nature 615, 813–816 (2023)]。]

#figure(image("pic/ch6/qcd4-proton-regions.png", width: 40%), caption: [按全息拟合与相近的格点结果绘制的能量内核、电荷区和较外层标量分布示意])

// QCD4 第36–39页。压力与剪切应力的提取使用DVCS。时空局域密度按Breit系定义。
=== 压力、剪切应力与DVCS

取Breit系，$Delta^0=0$、$t=-bold(Delta)^2$。对静态、无极化的球对称核子，把空间能量-动量张量分为各向同性压力与无迹的剪切部分，
$
  T^(i j)(bold(r)) = delta^(i j) p(r) +
    (r^i r^j/r^2-1/3 delta^(i j)) s(r).
$
令$tilde(D)(r)$为$D(t)$的三维Fourier变换，有
$
  tilde(D)(r)&=integral (dif^3 bold(Delta))/(2pi)^3
      exp(-i bold(Delta) dot.op bold(r))D(-bold(Delta)^2), \
  p(r)&=1/(6M_N r^2) dif/(dif r) [r^2 dif/(dif r) tilde(D)(r)], \
  s(r)&=-1/(4M_N) r dif/(dif r)[1/r dif/(dif r) tilde(D)(r)] .
$
若整体能量-动量张量守恒，且边界处的张量充分衰减，积分$integral_0^infinity dif r r^2 p(r)=0$。中心的向外压力与外层的向内压力取得整体平衡。这一表达适用于守恒的总能量-动量张量。对单独的夸克或胶子分量，夸克与胶子可以交换动量，矩阵元允许有额外的各向同性$overline(C)_i$项。下面的DVCS分析忽略该项来提取夸克应力。

近阈$J slash psi$光生对胶子GFF敏感。深度虚Compton散射（DVCS）则可经GPD约束电荷加权的夸克$D$项。记Compton形状因子为$cal(H)(xi,t)$。合并正负$x$后，可把固定$t$的领头阶色散关系写成
$
  Re cal(H)(xi,t) = cal(C)(t)
     + cal(P) integral_0^1 dif x
     (1/(xi-x)-1/(xi+x)) I_H(x,t).
$
$cal(P)$为主值，$I_H$为用此式归一化的虚部输入，$cal(C)$是与$D$项有关的减除函数。相比直接重建整个$(x,xi,t)$空间，这种方法用不同$xi,t$下可测的截面和不对称性约束幅度，再通过参数化限制外推。
// QCD4 第37页写积分为−1至1，需同时约定负x延拓和归一化；此处采用Burkert等使用的0至1表示。
// 原资料中减除函数也记作D(t)，提取的电荷加权夸克量与总张量的机械D项需注明转换。

#figure(
  grid(columns: (1fr, 0.9fr), gutter: 0.9em, align: center + horizon,
    image("pic/ch6/qcd4-dvcs-emt.png", width: 100%),
    image("pic/ch6/qcd4-dvcs-d-fit.png", width: 100%),
  ),
  caption: [能量-动量张量的探针构想、DVCS的handbag图和从数据拟合的$D$项],
)

用多极点式$D(t)=D(0)(1-t/M_D^2)^(-a)$参数化，Burkert、Elouadrhiri和Girod在2021年的分析给出
$
  D(0)&=-1.47 plus.minus 0.06 plus.minus 0.14, \
  M_D^2&=(1.02 plus.minus 0.13 plus.minus 0.21) "GeV"^2, \
  a&=2.76 plus.minus 0.23 plus.minus 0.48 .
$
两组不确定度分别为拟合和系统误差。拟合中心附近的向外压力约$10^35 "Pa"$，可与典型中子星内部压力作数量级比较，约高一个数量级。向外到一定距离后，压力转为束缚性的向内分布。剪切力的方向约在$r=0.45 "fm"$改变。图给出$r approx 0.55 "fm"$附近的极大区域，论文正文为约$0.55 "fm"$，摘要约为$0.6 "fm"$，最大剪切力约$40 plus.minus 20 "MeV/fm"$。$40 "MeV/fm" approx 6.4 times 10^3 "N"$，约相当于地球表面$650 "kg"$物体的重力。该结果描述所用空间分布定义及拟合下的尺度。#footnote[Burkert、Elouadrhiri与Girod，#link("https://doi.org/10.1038/s41586-018-0060-z")[Nature 557, 396–399 (2018)]，以及#link("https://arxiv.org/abs/2104.02031")[arXiv:2104.02031 (2021)]。]

#figure(
  grid(columns: (1fr, 1fr), gutter: 0.8em, align: center + horizon,
    image("pic/ch6/qcd4-pressure-curves.png", width: 100%),
    image("pic/ch6/qcd4-pressure-map.png", width: 100%),
  ),
  caption: [DVCS分析所得的径向压力及对应的方向场。色带反映拟合和外推的不确定度],
)

#figure(
  grid(columns: (1fr, 1fr), gutter: 0.8em, align: center + horizon,
    image("pic/ch6/qcd4-shear-curves.png", width: 100%),
    image("pic/ch6/qcd4-shear-map.png", width: 100%),
  ),
  caption: [径向加权的剪切应力和方向场],
)

#figure(image("pic/ch6/qcd4-pressure-cover.png", height: 4.45cm), caption: [质子内部压力的实验报道示意图])

*思考题*　这里的压力、应力，与统计力学、流体力学和经典力学中的压力、应力有哪些共通点与不同点？

三者均用空间张量描述单位面积上的力或动量通量，压力是各向同性部分，剪切是各向异性的部分。流体的局域压强通常来自宏观粗粒化和状态方程，流体剪切还可包含黏性引起的耗散。这里取的是单个稳定量子束缚态的能量-动量张量矩阵元，经形状因子变换得到，反映平衡态内部的应力，依赖所采用的参考系和空间密度定义。

// QCD4 第40–42页。
== 量子真空 <qcd-vacuum>

经典场在无源、无辐射的理想区域可以取零，量子场的真空是最低能态。它可具有零的一点期望值和非零的两点或高阶关联。源周围的真空极化可经有外腿的圈图进入传播子，真空自身的关联在无外源时仍有量子涨落。闭合虚粒子线是微扰展开中的表示。在有相互作用的理论中，也可通过规范不变的真空期望值及关联函数讨论非微扰涨落。

#figure(
  stack(dir: ttb, spacing: 0.6em,
    image("pic/ch6/qcd4-vacuum-quark-lepton.png", width: 53%),
    image("pic/ch6/qcd4-vacuum-quark-gluon.png", width: 68%),
    image("pic/ch6/qcd4-vacuum-gluon.png", width: 74%),
  ),
  caption: [真空图的示意。从上到下为费米子闭环、带相互作用的闭环及纯胶子过程],
)

若只用粒子对创建能标$Delta E approx 2m c^2$作量纲估计，可取特征时间和长度
$
  Delta t tilde.op hbar/(2 m c^2), quad c Delta t tilde.op (hbar c)/(2 m c^2).
$
电子-正电子对以$2m_e c^2 approx 1 "MeV"$估算，给出约$6.6 times 10^(-22) "s"$与$200 "fm"$。若代入轻流夸克质量，会得到数十$"fm"$。这种估计不能解释成虚粒子的可测寿命，尤其禁闭尺度之外无法使用自由流夸克的传播长度。光子也可出现在带电费米子的圈图中。胶子无显式质量且有自作用，所以即使无费米子也有纯规范场的涨落。无质量的拉格朗日场与物理色单态谱的能隙是两个层面的性质。

短距离、短时间探针可分辨更细的场关联。格点QCD算出规范场组态，再以局部场强等规范不变量显示真空涨落。下图为约$2 "fm"$尺度盒中的胶子场作用量密度示意，代表数值组态的可视化。

#figure(image("pic/ch6/qcd4-lattice-vacuum.jpg", width: 63%), caption: [Derek Leinweber的格点QCD真空可视化。亮区表示胶子场局部作用量密度较高])

// QCD4 第44页为补充分隔。第45–50页保留格点计算和色交换两组补充。
== 补充

=== 格点QCD与轻强子质量谱

$u,d,s$组成的许多强子的能量尺度与$Lambda_"QCD"$可比，低阶微扰无法求出轻强子谱。格点QCD将Euclid时空离散化，夸克场定义在格点，规范场由连接相邻格点的链变量表示。数值积分生成规范场组态，对强子插值算符求两点相关函数。对零三动量、非简并的稳定基态，
$
  C(t)=sum_n Z_n exp(-E_n t)
     arrow.r[t "大"] Z_0 exp(-M_H t).
$
取足够大的Euclid时间，或对多个激发态作联合拟合，可由相关函数衰减提取能量。格距外推、体积效应、夸克质量插值或外推及统计误差都需受控制。有强衰变的共振还需从多强子能级分析散射。随并行计算的发展，达到每秒$10^12$次浮点运算的计算设备已经能支持典型轻强子质量的百分数级比较。

#figure(image("pic/ch6/qcd4-lattice-spectrum.png", width: 82%), caption: [Budapest–Marseille–Wuppertal合作组的轻强子谱。蓝色空心点为定标输入，红色为格点结果，黑线与框分别示意实验峰位和宽度])

上图将输入的$pi$、$K$、$Xi$质量与预测的轻矢量介子、核子及重子谱并列。格点结果和实验谱的一致性展示了从QCD参数定量计算低能强子质量的途径。#footnote[Dürr等，#link("https://doi.org/10.1126/science.1166844")[Science 322, 1198–1202 (2008)]。]

=== 重子内部色交换

以中子的价味$u d d$为例。初态三个夸克分别取红、绿、蓝，红色$d$发出携带红-反蓝色流的胶子后变为蓝色。另一蓝色$d$吸收它而变成红色，绿色$u$旁观。两个$d$的颜色交换，味和体系的总颜色量子数守恒。图中每一帧只画一种色配置，完整颜色单态仍是对三种颜色指派的反对称叠加。

#figure(
  grid(columns: (1fr, 1fr, 1fr, 1fr), gutter: 0.4em, align: center + horizon,
    image("pic/ch6/qcd4-color-exchange-1.png", width: 100%),
    image("pic/ch6/qcd4-color-exchange-2.png", width: 100%),
    image("pic/ch6/qcd4-color-exchange-3.png", width: 100%),
    image("pic/ch6/qcd4-color-exchange-4.png", width: 100%),
  ),
  caption: [从左到右为两种颜色的$d$夸克通过交换一个胶子交换颜色的过程],
)

// QCD4 第43页的回顾结合全章的符号和顺序编写。
== 本章小结

=== 从强子末态到部分子

正负电子湮灭实验以$mu^+ mu^-$截面为基准。强子截面的共振峰显示束缚态，连续区$R$值的阈值台阶和三色因子检验夸克的电荷与颜色，硬胶子辐射可形成第三条喷注。弹性电子-核子散射约束电磁形状因子和电荷半径。深度非弹性散射用$x,Q^2$分辨内部的准自由散射中心，标度破坏进一步约束胶子分布与$alpha_s$。

PDF描述部分子的纵向动量。$d/u$在$x arrow 1$附近的表现、海夸克$overline(d)/overline(u)$、小$x$胶子及饱和、核PDF和EMC效应各需不同实验区分。极化PDF约束部分子的螺旋度贡献，TMD分辨横向动量，GPD将动量分数与动量转移联系起来，提供核子成像与轨道角动量的途径。

=== 从色相互作用到强子谱

色$"SU"(3)_C$的八个胶子带色并有自作用。颜色单态可以由$q overline(q)$、$q q q$、胶子或更多部分子组合。不同通道的色因子、色磁超精细作用和衰变阈值帮助理解常规谱及多夸克候选态。胶球、混杂态和多夸克态的判别需要比较量子数、产额与衰变道。

=== 从跑动到质量和真空

胶子反屏蔽胜过夸克屏蔽，因而$alpha_s$随硬尺度升高而减小。短距的渐近自由支持部分子图景，长距的色流管和强子化与禁闭相联系。质子质量主要由QCD动力学产生。能量-动量张量提供定量分解，引力形状因子约束质量半径、标量半径与内部应力，格点计算还能研究轻强子质量谱与真空关联。手征有效理论与夸克胶子等离子体是进一步研究低能与高温QCD的方向。
