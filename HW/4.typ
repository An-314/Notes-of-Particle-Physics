#import "@preview/scripst:1.1.2": *

#show: scripst.with(
  title: [粒子物理第4次作业],
  author: "AnZreww",
  time: "2026年11月",
  cb-counter-depth: 1,
  matheq-depth: 1,
  font-size: 13pt,
  par-leading: 0.6em,
  counter-depth: 1,
)
#set math.equation(numbering: none)

// Bettini, Introduction to Elementary Particle Physics, 3rd ed. (2024),
// Chapter 4, Problems, pp. 179–181 (PDF pp. 197–199).
// Exercise 4.13: the restriction "I = 0" is removed as assigned.
#let ex(num, body) = block(breakable: true)[
  #exercise(count: false, subname: [#num], body)
]

#ex("4.1")[
  Consider the following three states: $pi^0$, $pi^+ pi^+ pi^-$ and $rho^+$. Define which of them is a $G$-parity eigenstate and, in this case, give the eigenvalue.
]

#solution[

  $G$ 宇称是由 $C$ 宇称和同位旋 $I$ 的第三分量 $I_2$ 定义的
  $
    G=C exp(i pi I_2)
  $
  对具有确定同位旋 $I$ 的中性成员的非奇异介子同位旋多重态，$G$ 宇称可以写为
  $
    G=(-1)^I C
  $
  #newpara()
  *（1）$pi^0$。* pion 是 $I=1$ 多重态，中性成员有 $C=+1$，所以
  $
    G_(pi^0)=-1
  $
  #newpara()
  *（2）$pi^+ pi^+ pi^-$。* 每个 pion 均有 $G=-1$。多 pion 态的本征值是各个因子的乘积，
  $
    G_(3pi)=(-1)^3=-1
  $
  #newpara()
  *（3）$rho^+$。* $rho$ 是 $I=1$ 多重态；其中 $rho^0$ 的量子数为 $J^(P C)=1^(--)$，故
  $
    G_rho=(-1)(-1)^1=+1,
    quad G_(rho^+)=+1
  $
  因而题列三个态*都是* $G$ 本征态，本征值依次为 $-1,-1,+1$。
]

#ex("4.5")[
  In a bubble chamber experiment on a $K^-$ beam, a sample of events of the reaction $K^- + p -> Lambda^0 + pi^+ + pi^-$ is selected. A resonance is detected both in the $Lambda^0 pi^+$ and $Lambda^0 pi^-$ mass distributions. In both, the mass of the resonance is $M = 1385 "MeV"$ and its width $Gamma = 50 "MeV"$. It is called $Sigma(1385)$. (a) What are the strangeness, the hypercharge, the isospin and its third component of the resonance $Lambda^0 pi^+$? (b) If the study of the angular distributions establishes that the orbital angular momentum of the $Lambda^0 pi$ systems is $L=1$, what are the possible spin parity values $J^P$?
]

#solution[

  *（a）$Lambda^0 pi^+$ 共振。* $Lambda$ 的重子数、奇异数和同位旋分别为 $cal(B)_Lambda=1$、$S_Lambda=-1$、$I_Lambda=0$；pion 的 $cal(B)_pi=S_pi=0$、$I_pi=1$。共振衰变为这一末态，故
  $
    cal(B)_R=1, quad S_R=-1, quad Y_R=cal(B)_R+S_R=0
  $
  因为 $0 ⊗ 1=1$，$Lambda pi$ 的同位旋只能是1。对 $Lambda pi^+$ 有
  $
    S_R=-1, quad Y_R=0, quad I_R=1, quad I_(3,R)=+1
  $
  由 $Q=I_3+Y/2$，其电荷为 $+1$，即 $Sigma^+(1385)$。
  // 在 $Lambda pi^-$ 质量谱中的伙伴则有 $I_3=-1$，对应同一个同位旋三重态中的 $Sigma^-(1385)$。

  // 宽度 $Gamma=50 "MeV"$ 对应极短寿命 $tau=hbar/Gamma approx 1.32 times 10^(-23) "s"$，与强共振的解释一致；因此以上使用的是强衰变的同位旋守恒近似。

  *（b）轨道角动量为 $L=1$。* $Lambda$ 的自旋宇称为 $(1/2)^+$，pion 为 $0^-$，所以两者总自旋为 $s=1/2$。与 $L=1$ 耦合，可得
  $
    J in {abs(L-s),L+s}={1/2,3/2}
  $
  末态宇称为
  $
    P_R=P_Lambda P_pi (-1)^L=(+1)(-1)(-1)=+1
  $
  因此
  $
    J^P=(1/2)^+ "或" (3/2)^+
  $
  // 仅知道 $L=1$ 还不能在两个可能自旋之间作出选择；实际 $Sigma(1385)$ 的 $(3/2)^+$ 指认需要额外的角分布等实验信息。
]

#ex("4.7")[
  State the three reasons forbidding the decay $rho^0 -> pi^0 pi^0$.
]

#solution[
  取 $rho^0$ 的已知量子数 $I=1,J^(P C)=1^(--)$，两 pion 的自旋均为零。

  *（1）角动量与 Bose 统计不相容。* 要守恒总角动量，两个 pion 的相对轨道角动量必须为 $l=J_rho=1$。空间波函数的交换因子为 $(-1)^l=-1$，但两粒子是相同的自旋零玻色子，完整末态必须交换对称，所以不能形成这个奇数 $l$ 的 $pi^0 pi^0$ 态。

  *（2）$C$ 宇称不守恒。* $rho^0$ 有 $C=-1$，而每个 $pi^0$ 有 $C=+1$。对两个 $pi^0$，电荷共轭不交换它们的空间位置，因而
  $
    C_(pi^0 pi^0)=(+1)^2=+1 != C_rho=-1
  $
  所以守恒 $C$ 的强或电磁作用都禁止这一衰变。

  *（3）同位旋 Clebsch–Gordan 系数为零。* 强作用要求两个 pion 耦合到初态的 $I=1,I_3=0$，但
  $
    ket(1\,0)_(pi pi)=1/sqrt(2)(ket(pi^+ pi^-)-ket(pi^- pi^+))
  $
  不含 $pi^0 pi^0$ 成分，等价地
  $
    ⟨1\,0;1\,0|1\,0⟩=0
  $
  因此同位旋守恒的强相互作用振幅为零。
]

#ex("4.8")[
  The $rho^0$ has spin 1; the $f^0$ meson has spin 2. Both decay into $pi^+ pi^-$. Is the $pi^0 gamma$ decay forbidden for one of them, for both, or for none?
]

#solution[

  在强或电磁作用守恒 $C$ 的近似下，由观测到的 $pi^+ pi^-$ 衰变可确定母粒子的 $C$。两个 pion 都无自旋，故相对轨道角动量为 $l=J$；电荷共轭交换 $pi^+$、$pi^-$，给出
  $
    C_(pi^+ pi^-)=(-1)^l=(-1)^J
  $
  因此
  $
    C_rho=-1, quad C_f=+1
  $
  #newpara()
  另一方面，$pi^0 gamma$ 的两个粒子均为自身的反粒子，故其 $C$ 为
  $
    C_(pi^0 gamma)=C_(pi^0) C_gamma=(+1)(-1)=-1
  $
  于是
  $
       rho^0 -> pi^0 gamma & : quad "电磁作用允许" \
    f^0(J=2) -> pi^0 gamma & : quad "违反C，电磁作用禁戒"
  $
]

#ex("4.11")[
  A low-energy antiproton beam is introduced into a bubble chamber. Two exposures are made, one with the chamber full of liquid hydrogen (to study the interactions on protons) and one with the chamber full of liquid deuterium (to study the interactions on neutrons). The beam energy is such that the antiprotons come to rest in the chamber. We know that the stopped antiprotons are captured in an ‘antiproton’ atom and, when they reach an S wave, annihilate. The $overline(p) p$ and $overline(p) n$ in S wave are, in spectroscopic notation, the triplet $""^3 S_1$ and the singlet $""^1 S_0$. List the possible values of the total angular momentum and parity $J^P$ and isospin $I$. Establish what are the eigenstates of $C$ and those of $G$ and give the eigenvalues. What are the quantum numbers of the possible initial states of the process $overline(p) n -> pi^- pi^- pi^+$? Consider the following three groups of processes. Compute for each the ratios between the processes:
  $
    (a) & quad overline(p) n -> rho^0 pi^-; quad overline(p) n -> rho^- pi^0 \
    (b) & quad overline(p) p (I=1) -> rho^+ pi^-; \
        & quad overline(p) p (I=1) -> rho^0 pi^0; \
        & quad overline(p) p (I=1) -> rho^- pi^+ \
    (c) & quad overline(p) p (I=0) -> rho^+ pi^-; \
        & quad overline(p) p (I=0) -> rho^0 pi^0; \
        & quad overline(p) p (I=0) -> rho^- pi^+
  $
]

#solution[

  对 $overline(N)N$ 系统，令轨道角动量为 $L$、总自旋为 $s$。核子与反核子的内禀宇称相反，所以
  $
    P=(-1)^(L+1)
  $
  对中性的 $overline(p)p$ 部分波有 $C=(-1)^(L+s)$；再投影到确定同位旋 $I$ 后，
  $
    G=(-1)^I C=(-1)^(L+s+I)
  $
  S 波有 $L=0$，只存在自旋三重态 $""^3 S_1$ 与单态 $""^1 S_0$，分别给出 $J^P=1^-$、$0^-$。

  #table(
    columns: (2.1fr, 0.55fr, 0.55fr, 0.7fr, 1.1fr, 0.55fr),
    inset: 5pt,
    align: center,
    table.header([初态], [$I$], [$I_3$], [$J^P$], [$C$], [$G$]),
    [$overline(p)p, ""^3 S_1$], [0], [0], [$1^-$], [$-1$], [$-1$],
    [$overline(p)p, ""^3 S_1$], [1], [0], [$1^-$], [$-1$], [$+1$],
    [$overline(p)p, ""^1 S_0$], [0], [0], [$0^-$], [$+1$], [$+1$],
    [$overline(p)p, ""^1 S_0$], [1], [0], [$0^-$], [$+1$], [$-1$],
    [$overline(p)n, ""^3 S_1$], [1], [$-1$], [$1^-$], [非本征态], [$+1$],
    [$overline(p)n, ""^1 S_0$], [1], [$-1$], [$0^-$], [非本征态], [$-1$],
  )

  // 表中 $overline(p)p$ 各行指已经投影到确定 $I$ 的态。未经同位旋投影的物理 $overline(p)p$ 电荷态一般是 $I=0,1$ 的叠加：固定 $L,s$ 时仍有确定 $C$，但一般没有确定 $G$。$overline(p)n$ 带电，$C$ 将它变为不同的电荷态，因此不是 $C$ 本征态；$G$ 却可把它变回自身，故有表列的本征值。

  三个 pion 的 $G=(-1)^3=-1$。强湮没近似守恒 $G$，故只能由
  $
    overline(p)n:quad ""^1 S_0, quad I=1, quad I_3=-1, quad J^P=0^-, quad G=-1
  $
  出发；$""^3 S_1$ 的 $G=+1$ 被排除。
  // *反应率比例的共同约定。* 以下比较同一初态的准二体 $rho pi$ 电荷道，忽略同位旋多重态质量差，并对相同运动学范围积分。记 $R$ 为相应反应率；不同总同位旋的约化振幅大小不必相同，因此不把三个组之间的绝对反应率相互比较。

  $G_rho=+1$、$G_pi=-1$，故 $G_(rho pi)=-1$。初态宇称为负，而 $P_rho P_pi=+1$，所以 $rho$ 与 pion 间的相对轨道角动量 $l$ 必为奇数。下面的 $I=1$ 道由 $""^1 S_0$ 初态产生，$I=0$ 道由 $""^3 S_1$ 初态产生；二者都允许 $l=1$。

  *（a）$overline(p)n -> rho^0 pi^-$ 与 $rho^- pi^0$。* 初态为 $I=1,I_3=-1$。在 $rho pi$ 的 $1 ⊗ 1$ 耦合中，取
  $
    ket(1 \, -1)=(ket(rho^0 pi^-)-ket(rho^- pi^0))/sqrt(2)
  $
  记该组的约化振幅为 $A_1$，两个电荷道振幅分别为 $A_1/sqrt(2)$、$-A_1/sqrt(2)$。所以
  $
    R(overline(p)n -> rho^0 pi^-)/R(overline(p)n -> rho^- pi^0)=1
  $
  #newpara()
  *（b）$overline(p)p$ 的 $I=1$ 分量。* 对 $I_3=0$，
  $
    ket(1 \, 0)=(ket(rho^+ pi^-)-ket(rho^- pi^+))/sqrt(2)
  $
  因而题列 $rho^+ pi^-$、$rho^0 pi^0$、$rho^- pi^+$ 三道的振幅系数依次为 $1/sqrt(2),0,-1/sqrt(2)$，故
  $
    R(rho^+pi^-):R(rho^0pi^0):R(rho^-pi^+)=1:0:1
  $
  此处初态为 $""^1 S_0$，其 $C=+1,G=-1$。
  #newpara()
  *（c）$overline(p)p$ 的 $I=0$ 分量。* 取标准耦合态
  $
    ket(0 \, 0)=(ket(rho^+ pi^-)-ket(rho^0 pi^0)+ket(rho^- pi^+))/sqrt(3)
  $
  三个振幅分别为 $A_0/sqrt(3)$、$-A_0/sqrt(3)$、$A_0/sqrt(3)$，故
  $
    R(rho^+pi^-):R(rho^0pi^0):R(rho^-pi^+)=1:1:1
  $
  此处初态为 $""^3 S_1$，有 $C=-1,G=-1$。
]

#ex("4.12")[
  Establish the possible total isospin values of the $2 pi^0$ system.
]

#solution[

  每个 pion 有 $I=1$。两个同位旋相加在一般情况下给出 $I=0,1,2$
  $
    ket(0\,0) & =1/sqrt(3)(ket(pi^+ pi^-)+ket(pi^- pi^+)-ket(pi^0 pi^0)) \
    ket(1\,0) & =1/sqrt(2)(ket(pi^+ pi^-)-ket(pi^- pi^+)) \
    ket(2\,0) & =1/sqrt(6)(ket(pi^+ pi^-)+ket(pi^- pi^+)+2ket(pi^0 pi^0))
  $
  由此反解
  $
    ket(pi^0 pi^0)=-1/sqrt(3) ket(0\,0)+sqrt(2/3) ket(2\,0)
  $
  所以
  $
    I=0 quad "或" quad I=2, quad I_3=0
  $
  不存在 $I=1$ 分量。
]

#ex("4.13")[
  Find the Dalitz plot zeros for the $3 pi^0$ states with $J^P=0^-$, $1^-$ and $1^+$.
]

#solution[

  在三体质心系中，
  $
    vb(p)_1+vb(p)_2+vb(p)_3=vb(0), quad E_1+E_2+E_3=M
  $
  三个 pion 的内禀宇称乘积为 $-1$，所以空间振幅的变换性质应为 $J^(-P)$。可用 $E_1,E_2$ 作 Dalitz 坐标。

  *（1）$J^P=0^-$。* 空间部分是交换完全对称的标量。最低阶允许常数振幅 $cal(M)=g$，所以
  $
    0^- : quad "没有由对称性强制的Dalitz节点"
  $
  #newpara()

  *（2）$J^P=1^-$。* 空间部分须为轴矢量。两个独立动量只给出一个轴矢量方向
  $
    vb(q)=vb(p)_1 times vb(p)_2=vb(p)_2 times vb(p)_3=vb(p)_3 times vb(p)_1
  $
  任意交换一对 pion 都使 $vb(q)$ 变号，因此要使总振幅完全对称，系数须完全反对称。取一组最低阶、且能显示全部强制节点的结构为
  $
    cal(M)_(1^-)=vb(epsilon) dot vb(q)
    (E_1-E_2)(E_2-E_3)(E_3-E_1) F(E_1,E_2,E_3)
  $
  其中 $F$ 在粒子交换下对称并在所讨论区域内正则。故节点为
  $
    E_1=E_2 quad "或" quad E_2=E_3 quad "或" quad E_3=E_1
  $
  即三条对称轴。物理 Dalitz 边界上三个动量共线，$vb(q)=vb(0)$，所以
  $
    1^- : quad "三条对称轴及全部物理边界均为节点"
  $
  这里讨论对初态自旋平均后的 Dalitz 密度；固定偏振可能另有随整体方向改变的角分布零点，不是 Dalitz 内部变量强制的节点。

  *（3）$J^P=1^+$。* 空间部分须为完全对称的极矢量。一组最简单的非零结构是
  $
    vb(V)=E_1 vb(p)_1+E_2 vb(p)_2+E_3 vb(p)_3,
    quad cal(M)_(1^+)=vb(epsilon) dot vb(V)
  $
  在中心 $E_1=E_2=E_3=M/3$，三个系数相同，由动量守恒得 $vb(V)=vb(0)$。对任意完全对称的正则极矢量振幅，此处亦必然为零。

  #figure(
    image("figures/4-dalitz-zeros.svg", width: 100%),
    caption: [三个全同 $pi^0$ 的 Dalitz 图。红线或红点为节点；灰区为等质量三体运动学允许区的示例（$M/m_pi=4$）。],
  )

]

#ex("4.14")[
  Knowing that the spin and parity of the deuteron are $J^P=1^+$, give its possible states in spectroscopic notation.
]

#solution[
  将氘核视为质子与中子的束缚态。两个核子的内禀宇称均为正，所以
  $
    P_d=P_p P_n (-1)^L=(-1)^L
  $
  $P_d=+1$ 要求 $L$ 为偶数。两个自旋 $1/2$ 的核子总自旋只能为 $S=0$ 或1。

  若 $S=0$，则 $J=L$；要有 $J=1$ 就必须 $L=1$，与正宇称不相容，所以排除自旋单态。

  若 $S=1$，三角条件 $abs(L-S)<=J<=L+S$ 在 $J=1$ 时给出 $L=0,1,2$；再取其中的偶数 $L$，得到
  $
    ""^3 S_1 quad "与" quad ""^3 D_1
  $
]

#ex("4.16")[
  A particle has baryon number $cal(B)=1$, charge $Q=+1$, charm $C=1$, strangeness $S=0$, beauty $B=0$, top $T=0$. Define its valence quark content.
]

#solution[

  对夸克，
  $
    cal(B)(q)=1/3, quad S(s)=-1, quad C(c)=+1, quad F_b (b)=-1;
  $
  反夸克的全部加性量子数均取相反数。有关味的量子数如下：

  #table(
    columns: 6,
    align: center,
    inset: 6pt,
    table.header([夸克], [$Q$], [$S$], [$C$], [$F_b$], [$cal(B)$]),
    [$u$], [$+2/3$], [0], [0], [0], [$1/3$],
    [$d$], [$-1/3$], [0], [0], [0], [$1/3$],
    [$s$], [$-1/3$], [$-1$], [0], [0], [$1/3$],
    [$c$], [$+2/3$], [0], [$+1$], [0], [$1/3$],
    [$b$], [$-1/3$], [0], [0], [$-1$], [$1/3$],
  )

  在三价夸克重子模型中，$cal(B)=1$ 对应 $q q q$。$C=1$ 要求恰有一个 $c$，而 $S=F_b=T=0$ 要求其余两个价夸克只能是 $u,d$。设其数目为 $n_u,n_d$，则
  $
    n_u+n_d=2, quad (2n_u-n_d+2)/3=Q=1
  $
  解得 $n_u=n_d=1$，故
  $
    "最小价夸克组成：" u d c
  $
  并且满足
  $
    cal(B) & =1/3+1/3+1/3=1 \
         Q & =2/3-1/3+2/3=+1, quad C=1, quad S=F_b=T=0
  $
]

#ex("4.17")[
  Consider the following quantum number combinations, with, in every case $cal(B)=1$ and $T=0$:
  $
    Q,C,S,B & = -1,0,-3,0; \
    Q,C,S,B & = 2,1,0,0; \
    Q,C,S,B & = 1,1,-1,0; \
    Q,C,S,B & = 0,1,-2,0; \
    Q,C,S,B & = 0,0,0,-1.
  $
  Define the valence quark contents for each one.
]

#solution[
  $cal(B)=1,T=0$
  #table(
    columns: (1.5fr, 3fr, 2fr, 1fr),
    inset: 6pt,
    table.header([$(Q,C,S,F_b)$], [由净味数确定的成分], [电荷核对], [最小价组成]),
    [$(-1,0,-3,0)$], [$S=-3$ 已要求三个 $s$，无剩余位置], [$-1/3-1/3-1/3=-1$], [$s s s$],
    [$(2,1,0,0)$], [一个 $c$；其余两者须提供电荷 $4/3$，故均为 $u$], [$2/3+2/3+2/3=2$], [$u u c$],
    [$(1,1,-1,0)$], [一个 $c$、一个 $s$；剩余者须为 $u$], [$2/3-1/3+2/3=1$], [$u s c$],
    [$(0,1,-2,0)$], [一个 $c$、两个 $s$，恰好用满三个位置], [$2/3-1/3-1/3=0$], [$s s c$],
    [$(0,0,0,-1)$], [一个 $b$；其余 $u,d$ 须提供电荷 $+1/3$], [$-1/3+2/3-1/3=0$], [$u d b$],
  )

  从而为
  $
    s s s, quad u u c, quad u s c, quad s s c, quad u d b
  $
]

#ex("4.18")[
  Consider the following quantum number combinations, with, in every case $cal(B)=0$ and $T=0$:
  $
    Q,S,C,B & = 1,0,1,0; \
    Q,S,C,B & = 0,0,-1,0; \
    Q,S,C,B & = 1,0,0,1; \
    Q,S,C,B & = 1,0,1,1.
  $
  Define the valence quark contents of each one.
]

#solution[
  #table(
    columns: (1.45fr, 2.8fr, 0.8fr, 1.15fr),
    inset: 6pt,
    table.header([$(Q,S,C,F_b)$], [味数条件及补足电荷], [最小价组成], [电荷核对]),
    [$(1,0,1,0)$],
    [$C=1$ 固定 $c$；电荷还需 $+1/3$，且 $S=F_b=0$，故取 $overline(d)$],
    [$c overline(d)$],
    [$2/3+1/3=1$],

    [$(0,0,-1,0)$],
    [$C=-1$ 固定 $overline(c)$；电荷还需 $+2/3$，其余味数为零，故取 $u$],
    [$u overline(c)$],
    [$2/3-2/3=0$],

    [$(1,0,0,1)$], [$F_b=1$ 固定 $overline(b)$；其余者须是电荷 $+2/3$ 的轻夸克 $u$], [$u overline(b)$], [$2/3+1/3=1$],
    [$(1,0,1,1)$], [$C=1$ 固定 $c$，$F_b=1$ 固定 $overline(b)$，两者已经用满], [$c overline(b)$], [$2/3+1/3=1$],
  )

  答案为
  $
    c overline(d), quad u overline(c), quad u overline(b), quad c overline(b)
  $
]

#ex("4.19")[
  Explain why each of the following particles cannot exist according to the quark model: a positive strangeness and negative charm meson; a spin 0 baryon; an antibaryon with charge +2; a positive meson with strangeness −1.
]

#solution[

  *（1）奇异数为正、粲数为负的介子。* 在 $q overline(q)$ 中，$S>0$ 要求反夸克是 $overline(s)$；$C<0$ 又要求反夸克是 $overline(c)$。普通介子只有一个反夸克位置，不可能同时满足这两个条件。因此不存在这种普通 $q overline(q)$ 介子。

  *（2）自旋为0的重子。* 三个自旋 $1/2$ 的价夸克合成的总自旋只能是 $1/2$ 或 $3/2$。加入整数轨道角动量后，总角动量仍为半整数，不可能成为0。

  *（3）电荷为 $+2$ 的反重子。* 一个反夸克的电荷只能为 $-2/3$ 或 $+1/3$，因此三个反夸克的总电荷属于
  $
    Q(overline(q) overline(q) overline(q)) in {-2,-1,0,+1}
  $
  其最大值为 $+1$，故普通三反夸克态不能有电荷 $+2$。

  *（4）奇异数为 $-1$ 的正介子。* 在普通 $q overline(q)$ 中，$S=-1$ 要求夸克为 $s$。其电荷为 $-1/3$，另一反夸克的电荷为 $+1/3$ 或 $-2/3$，所以
  $
    Q=-1/3+(+1/3)=0, quad "或" quad Q=-1/3+(-2/3)=-1
  $
  不可能得到正电荷。
]

#ex("4.23")[
  Consider a $D^0$ meson produced with energy $E=20 "GeV"$. We wish to resolve its production and the decay vertices in at least $90%$ of cases. What spatial resolution will we need? Mention adequate detectors.
]

#solution[

  采用 $m_D=1.86484 "GeV"$、静止系平均寿命 $tau_D=0.4103 "ps"$
  $
    p_D=sqrt(E^2-m_D^2)=19.9129 "GeV", quad beta gamma=p_D/m_D=10.6781
  $
  静止系平均衰变长度为 $c tau_D=0.123005 "mm"$，实验室系的平均飞行长度为
  $
    ell=beta gamma c tau_D=1.31345 "mm"
  $
  #newpara()
  *90%可分辨的条件。* 设沿 $D^0$ 飞行方向的最小可分辨顶点间距为 $d_"min"$，只有实际飞行距离 $x>d_"min"$ 的事例可分开两个顶点。衰变距离的概率密度及可分辨比例为
  $
    f(x)=1/ell exp(-x/ell), quad x>=0
  $
  $
    P(x>d_"min")=integral_(d_"min")^infinity f(x) dif x=exp(-d_"min"/ell)
  $
  要求该比例至少为0.90，得
  $
    d_"min" <= -ell ln(0.90)=0.138386 "mm"
  $
  因而所需的有效顶点间距分辨能力是
  $
    d_"min" <= 0.14 "mm" approx 140 "μm"
  $
  这里用的是飞行长度分布的较小分位点。若误用 $ell ln 10$，得到的是让90%的粒子在该距离内衰变的条件，不能保证两个顶点在90%的事例中被分开。

  *合适的探测器。* 多层硅微条或硅像素顶点探测器可提供所需的精密径迹与顶点重建。
]

#ex("4.24")[
  Consider the cross-section of the process $e^+ e^- -> f^+ f^-$ as a function of the centre of mass energy $sqrt(s)$ near a resonance of mass $M_R$ and total width $Gamma$. Assuming that the Breit–Wigner formula correctly describes its line shape, calculate its integral over energy (the ‘peak area’). Assume $Gamma/2 << M_R$.
]

#solution[

  自旋1共振、未极化 $e^+e^-$ 束流的 Breit–Wigner 式为
  $
    sigma(E)=(3pi)/E^2 frac(Gamma_e Gamma_f, (E-M_R)^2+(Gamma/2)^2)
  $
  由 $Gamma/2 << M_R$，在共振峰附近可将缓变的 $1/E^2$ 替换为 $1/M_R^2$，于是
  $
    sigma(E) approx frac(3pi Gamma_e Gamma_f, M_R^2)
    frac(1, (E-M_R)^2+(Gamma/2)^2)
  $
  设 $a=Gamma/2$，则
  $
    integral frac(dif E, (E-M_R)^2+a^2)
    =1/a arctan((E-M_R)/a)
  $
  共振远离阈值且很窄时，可将窄峰的积分范围延拓至整个实轴，得到
  $
    integral_(-infinity)^infinity frac(dif E, (E-M_R)^2+a^2)=pi/a=(2pi)/Gamma
  $
  因此峰面积为
  $
    cal(A)=integral sigma(E) dif E
    approx frac(6pi^2 Gamma_e Gamma_f, M_R^2 Gamma)
  $
  峰值为
  $
    sigma_"peak"=frac(12pi Gamma_e Gamma_f, M_R^2 Gamma^2)
  $
  所以
  $
    cal(A) approx pi/2 Gamma sigma_"peak"
  $
]

#ex("4.27")[
  Write the scattering amplitudes of the following processes in terms of the total isospin amplitudes:
  $
    (1) & quad K^- p -> pi^- Sigma^+, \
    (2) & quad K^- p -> pi^0 Sigma^0, \
    (3) & quad K^- p -> pi^+ Sigma^-, \
    (4) & quad overline(K)^0 p -> pi^0 Sigma^+, \
    (5) & quad overline(K)^0 p -> pi^+ Sigma^0.
  $
]

#solution[

  初态按 $overline(K)N$、末态按 $pi Sigma$ 的次序耦合。两组单粒子同位旋分别为 $1/2 ⊗ 1/2=0 ⊕ 1$ 和 $1 ⊗ 1=0 ⊕ 1 ⊕ 2$，取 $I_3(overline(K)^0)=+1/2$、$I_3(K^-)=-1/2$。

  定义初态耦合基底为
  $
    ket(1 \, 0)_"in" & =(ket(overline(K)^0 n)+ket(K^-p))/sqrt(2) \
    ket(0 \, 0)_"in" & =(ket(K^-p)-ket(overline(K)^0 n))/sqrt(2)
  $
  于是
  $
    ket(K^-p)=(ket(1 \, 0)_"in"+ket(0 \, 0)_"in")/sqrt(2),
    quad ket(overline(K)^0 p)=ket(1 \, 1)_"in".
  $
  对末态采用如下 C-G 展开：
  $
    ket(pi^-Sigma^+) & =1/sqrt(3)ket(0 \, 0)_"out"
                       -1/sqrt(2)ket(1 \, 0)_"out"+1/sqrt(6)ket(2 \, 0)_"out" \
    ket(pi^0Sigma^0) & =-1/sqrt(3)ket(0 \, 0)_"out"
                       +sqrt(2/3)ket(2 \, 0)_"out" \
    ket(pi^+Sigma^-) & =1/sqrt(3)ket(0 \, 0)_"out"
                       +1/sqrt(2)ket(1 \, 0)_"out"+1/sqrt(6)ket(2 \, 0)_"out"
  $
  定义 $A_I=bra(I \, m)_"out" cal(T) ket(I \, m)_"in"$。

  对每一项，把初、末态对应的 C-G 系数相乘并对 $I=0,1$ 求和：
  $
    cal(M)_1 & =cal(M)(K^-p -> pi^-Sigma^+)
               =(1/sqrt(3))(1/sqrt(2))A_0+(-1/sqrt(2))(1/sqrt(2))A_1
               =A_0/sqrt(6)-A_1/2 \
    cal(M)_2 & =cal(M)(K^-p -> pi^0Sigma^0)
               =(-1/sqrt(3))(1/sqrt(2))A_0+0 A_1=-A_0/sqrt(6) \
    cal(M)_3 & =cal(M)(K^-p -> pi^+Sigma^-)
               =(1/sqrt(3))(1/sqrt(2))A_0+(1/sqrt(2))(1/sqrt(2))A_1
               =A_0/sqrt(6)+A_1/2
  $
  #newpara()
  $overline(K)^0p$ 的 $I_3=1$，是纯 $I=1$ 态。末态的展开为
  $
    ket(pi^0Sigma^+) & =(ket(2 \, 1)_"out"-ket(1 \, 1)_"out")/sqrt(2) \
    ket(pi^+Sigma^0) & =(ket(2 \, 1)_"out"+ket(1 \, 1)_"out")/sqrt(2)
  $
  因为只需保留 $I=1$ 投影，所以
  $
    cal(M)_4=cal(M)(overline(K)^0p -> pi^0Sigma^+)=-A_1/sqrt(2)\
    cal(M)_5=cal(M)(overline(K)^0p -> pi^+Sigma^0)=+A_1/sqrt(2)
  $
  综上，按题面（1）至（5）的顺序，
  $
    cal(M)_1=A_0/sqrt(6)-A_1/2 quad
    cal(M)_2=-A_0/sqrt(6)
  $
  $
    cal(M)_3=A_0/sqrt(6)+A_1/2 quad
    cal(M)_4=-A_1/sqrt(2) quad
    cal(M)_5=+A_1/sqrt(2)
  $
]

#ex("4.28")[
  Which of the following reactions is allowed or forbidden by strong interactions? Specify the reason(s) in each case.
  $
    (a) & quad pi^- + p -> K^- + Sigma^+ \
    (b) & quad pi^- + p -> K^0 + Lambda \
    (c) & quad pi^+ + p -> K^0 + Sigma^+ \
    (d) & quad Lambda -> Sigma^- + pi^+ \
    (e) & quad K^- + p -> K^0 + n \
    (f) & quad Xi^- -> Lambda + pi^- \
    (g) & quad Omega^- -> Xi^- + pi^0
  $
]

#solution[

  $S(K^+)=S(K^0)=+1$、$S(K^-)=-1$、$S(Lambda)=S(Sigma)=-1$、$S(Xi)=-2$、$S(Omega)=-3$

  *（a）$pi^-+p -> K^-+Sigma^+$：强相互作用禁止。* 电荷和重子数均守恒，但奇异数由0变为 $-1-1=-2$，故违反奇异数守恒。

  *（b）$pi^-+p -> K^0+Lambda$：允许。* 电荷为 $0 -> 0$，重子数为 $1 -> 1$，奇异数为 $0 ->(+1)+(-1)=0$。初态 $pi N$ 的总同位旋可为 $1/2,3/2$，末态 $K Lambda$ 为 $1/2$，所以存在相匹配的 $I=1/2$ 通道。

  *（c）$pi^++p -> K^0+Sigma^+$：禁止。* 初态电荷为 $+2$，末态只有 $+1$，违反电荷守恒。

  *（d）$Lambda -> Sigma^-+pi^+$：禁止。* 电荷、重子数和奇异数守恒，$1 ⊗ 1$ 末态也含初态所需的 $I=0$ 分量；但
  $
    m_Lambda approx 1115.7 "MeV"
    <m_(Sigma^-)+m_(pi^+) approx 1337.0 "MeV"
  $
  因此自由 $Lambda$ 没有足够静能产生末态，这是运动学禁戒。

  *（e）$K^-+p -> K^0+n$：强相互作用禁止。* 电荷和重子数守恒，但 $S:-1 -> +1$。

  *（f）$Xi^- -> Lambda+pi^-$：强相互作用禁止。* 奇异数 $-2 -> -1$，改变了一个单位。

  *（g）$Omega^- -> Xi^-+pi^0$：强相互作用禁止。* 奇异数由 $-3$ 变为 $-2$。
]
