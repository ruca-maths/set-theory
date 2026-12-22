# 超限再帰・整礎再帰定義台帳 (`recursion_registry.md`)

> `transfinitedef` 環境で定義された全対象を登録し、使用した再帰定理の版・クラス関数 $G$・Well-definedness の確認状況を管理する。

## 第I部（Ch.01–03）に関する注記
- 第I部全体（第1章〜第3章：`chapters/ch01_...`, `ch02_...`, `ch03_...`）は ZFC 公理系導入前のメタ数学段階であり、自然数 $\mathbb{N}$ に関するメタ帰納法・原始再帰および構造再帰（`prop:ch01_structural_recursion`）のみを使用する。したがって第I部における ZFC 内の超限再帰・整礎再帰（`transfinitedef` 環境）の該当箇所は 0 件である。
- ZFC 内部での超限再帰定理・整礎再帰定理および `transfinitedef` 定義は、第II部（第5章以降）より順次登録する。

| 章 | 定義対象 | ラベル (`rec:...`) | 使用した再帰定理 (`\cref{...}`) | クラス関数 $G$ の概要 | 置換公理・一意性検証 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Ch.01 | *(該当なし：メタレベルの構造再帰のみ)* | — | — | — | — |
| Ch.02 | *(該当なし：メタレベルの自然数帰納法・構造帰納法のみ)* | — | — | — | — |
| Ch.03 | *(該当なし：メタレベルの自然数帰納法・原始再帰・構造帰納法のみ)* | — | — | — | — |
| Ch.04 | *(該当なし：公理系と $\omega$ 上の再帰定理の土台)* | — | — | — | — |
| Ch.05 | 順序数の和 $\alpha + \beta$ | `rec:ch05_ord_add` | `thm:ch05_transfinite_recursion` | $0 \mapsto \alpha$, $\gamma^+ \mapsto s(\gamma)^+$, $\lambda \mapsto \bigcup \ran(s)$ | 置換公理・順序数上限より集合かつ一意 |
| Ch.05 | 順序数の積 $\alpha \cdot \beta$ | `rec:ch05_ord_mul` | `thm:ch05_transfinite_recursion` | $0 \mapsto 0$, $\gamma^+ \mapsto s(\gamma) + \alpha$, $\lambda \mapsto \bigcup \ran(s)$ | 置換公理・既定義の和より集合かつ一意 |
| Ch.05 | 順序数の冪 $\alpha^\beta$ | `rec:ch05_ord_exp` | `thm:ch05_transfinite_recursion` | $0 \mapsto 1$, $\gamma^+ \mapsto s(\gamma)\cdot\alpha$, $\lambda \mapsto 0 (\alpha=0) / \bigcup\ran(s) (\alpha>0)$ | 置換公理・既定義の積より集合かつ一意 |
| Ch.05 | 整列集合の順序型同型写像 | `rec:ch05_otp` | `thm:ch05_wf_recursion` | $G(x, s) = \ran(s)$ | 整礎再帰と置換公理より集合かつ一意 |
| Ch.05 | 推移閉包 $\tc(x)$ | `rec:ch05_tc` | `thm:ch05_transfinite_recursion` | $t_0(x)=x, t_{n+1}(x)=\bigcup t_n(x)$, $\tc(x)=\bigcup_{n<\omega} t_n(x)$ | 和集合公理・置換公理より集合かつ一意 |
| Ch.05 | von Neumann 累積階層 $V_\alpha$ | `rec:ch05_V_alpha` | `thm:ch05_transfinite_recursion` | $V_0=\emptyset, V_{\beta+1}=\power(V_\beta), V_\lambda=\bigcup_{\xi<\lambda} V_\xi$ | 冪集合・置換・和集合公理より集合かつ一意 |
| Ch.05 | 階数関数 $\rk(x)$ | `rec:ch05_rank` | `thm:ch05_wf_recursion` | $G(x, s) = \bigcup\{(s(y))^+ \mid y \in x\}$ | $(V,\in)$ の整礎性と置換公理より一意 |
| Ch.05 | Mostowski 崩壊写像 $\pi$ | `rec:ch05_mostowski_collapse` | `thm:ch05_wf_recursion` | $G(x, s) = \ran(s)$（$\pred_R(x)$ 上） | 整礎再帰と置換公理より一意 |
| Ch.06 | アレフ列 $\aleph_\alpha$（$\omega_\alpha$） | `rec:ch06_aleph` | `thm:ch05_transfinite_recursion` | $\aleph_0=\omega, \aleph_{\beta+1}=(\aleph_\beta)^+, \aleph_\lambda=\bigcup_{\xi<\lambda}\aleph_\xi$ | Hartogs 数と基数極限の基数性より一意 |
| Ch.06 | ベート列 $\beth_\alpha$ | `rec:ch06_beth` | `thm:ch05_transfinite_recursion` | $\beth_0=\aleph_0, \beth_{\beta+1}=\lvert\power(\beth_\beta)\rvert, \beth_\lambda=\bigcup_{\xi<\lambda}\beth_\xi$ | Cantor の定理と基数極限の基数性より一意 |
| Ch.07 | クラブ集合族の対角化列 | `rec:ch07_club_diag_seq` | `thm:ch04_omega_recursion` | $\beta_0=\alpha_0, \beta_{n+1}=\sup_{\xi<\mu}\min(C_\xi\setminus(\beta_n+1))$ | $\kappa\in\Reg$ と $\mu<\kappa$ より全域かつ一意 |
| Ch.07 | $\omega_1$-Aronszajn 木のレベル列 | `rec:ch07_aronszajn_tree` | `thm:ch05_transfinite_recursion` | 単射延長と有限集合・無限余集合回避による $\omega_1$ 上のレベル構成 | 帰納条件 (I)–(III) と可算性保存より一意 |
| Ch.08 | 反映順序数列 $\langle \alpha_n \mid n \in \omega \rangle$ | `rec:ch08_reflection_seq` | `thm:ch04_omega_recursion` | $\alpha_0$ 開始、$\alpha_{n+1} = H(\alpha_n)$ | 置換・和集合公理より一意 |
| Ch.09 | 集合論内の $\LangSet$-論理式コード $\mathrm{Form}_{\in}$ | `rec:ch09_internal_form` | `thm:ch04_omega_recursion` | $F_0$（原子）$\to F_{n+1}$（$\neg, \to, \exists$） | $\ZF^-$ 内で $V_\omega$ の部分集合として一意 |
| Ch.09 | 集合 $X$ 上の内部充足関係 $\Sat(X, \varphi, s)$ | `rec:ch09_internal_sat` | `thm:ch04_omega_recursion` | 複雑度 $n$ 上の $S_n \subseteq F_n \times {}^{<\omega}X$ 構成 | 分出・置換・和集合公理より一意 |
| Ch.09 | 構成可能階層 $L_\alpha$ と $L$ | `rec:ch09_L_hierarchy` | `thm:ch05_transfinite_recursion` | $L_0=\emptyset, L_{\beta+1}=\Def(L_\beta), L_\lambda=\bigcup_{\xi<\lambda} L_\xi$ | $\Def$ の全域性と置換公理より一意 |
| Ch.09 | $L$ 上の標準整列順序 $<_\alpha, <_L$ | `rec:ch09_L_wellorder` | `thm:ch05_transfinite_recursion` | 最小定義コード $\mathrm{code}_\beta(x)$ による終端拡大整列 | 初期切片保存・整列性より一意 |
| Ch.09 | $L$ における $\diamondsuit$-列の構成 | `rec:ch09_diamond_seq` | `thm:ch05_transfinite_recursion` | 各 $\alpha<\omega_1$ で $<_L$-最小の反例対 $(A_\alpha, C_\alpha)$ を選択 | $<_L$ の整列性より一意 |
| Ch.09 | $\diamondsuit$ を用いた $\omega_1$-Suslin 木の構成 | `rec:ch09_suslin_tree` | `thm:ch05_transfinite_recursion` | 後続で二分枝・極限で極大反鎖 $A_\alpha$ を貫く共終枝を選択 | 帰納条件 (I)-(II) より高さ $\omega_1$ で一意 |
| Ch.09 | 相対構成可能宇宙 $L[A]$ および $L(A)$ | `rec:ch09_rel_L` | `thm:ch05_transfinite_recursion` | $\Def_A$ 反復（$L[A]$）および $L_0(A)=\tc(\{A\})$ からの $\Def$ 反復 | $\Def_A, \Def, \tc$ の集合性より一意 |
| Ch.10 | Jensen の $J_\alpha$-階層 | `rec:ch10_J_hierarchy` | `thm:ch05_transfinite_recursion` | $J_0=\emptyset, J_{\beta+1}=\rud(J_\beta), J_\lambda=\bigcup_{\xi<\lambda} J_\xi$ | 基礎的関数コードの可算性と置換公理より一意 |
| Ch.11 | $\Pbb$-名前の階層 $V_\alpha^{\Pbb}$ とクラス $V^{\Pbb}$ | `rec:ch11_P_names` | `thm:ch05_transfinite_recursion` | $V_0^{\Pbb}=\emptyset, V_{\beta+1}^{\Pbb}=\power(V_\beta^{\Pbb}\times\Pbb), V_\lambda^{\Pbb}=\bigcup_{\xi<\lambda} V_\xi^{\Pbb}$ | 冪集合・置換・和集合公理より一意 |
| Ch.11 | 標準名前（check name）$\checkname{x}$ | `rec:ch11_check_names` | `thm:ch05_wf_recursion` | $G(x, s) = \{(s(y), \oneP) \mid y \in x\}$ | $(V,\in)$ の整礎性と置換公理より一意 |
| Ch.11 | $\Pbb$-名前の解釈 $\val{\tau}{G}$ | `rec:ch11_val` | `thm:ch05_wf_recursion` | $G(\tau, s) = \{s(\sigma) \mid \exists p \in G\,((\sigma, p) \in \tau)\}$ | 階数降下 $\rk(\sigma)<\rk(\tau)$ と置換公理より一意 |
| Ch.11 | 原子論理式の強制関係 $p \forces^* \tau_1 = \tau_2, \tau_1 \in \tau_2$ | `rec:ch11_atomic_forcing` | `thm:ch05_wf_recursion` | 順序対の辞書式階数 $(\max(\rk(\tau_1),\rk(\tau_2)), \dots)$ 上の同時整礎再帰 | 辞書式整礎関係と置換公理より一意 |
| Ch.14 | FS・CS 反復強制列 $\langle \Pbb_\xi, \name{\Qbb}_\xi \mid \xi < \alpha \rangle$ | `rec:ch14_fs_cs_iteration` | `thm:ch05_transfinite_recursion` | 零・後続（2段階反復）・極限（FS/CS 台条件） | 置換公理・階数評価より一意 |
| Ch.14 | RCS（改訂可算台）反復強制列 | `rec:ch14_rcs_iteration` | `thm:ch05_transfinite_recursion` | 零・後続・極限（強制的に $\omega_1$ 崩壊時に台を有限制限） | 置換公理・整礎性より一意 |
| Ch.15 | CS 反復における固有性保存の $\omega$-融合列 | `rec:ch15_cs_fusion_seq` | `thm:ch04_omega_recursion` | 稠密集合列挙に沿った $M$-内条件の帰納的融合拡張 | 整列順序 $\lhd$ と $\omega$-再帰より一意 |
| Ch.17 | 族 $\langle A_t \mid t \in [\kappa]^{<\omega} \rangle$ からの $U$-分岐木 $T(s, \vec{A})$ | `rec:ch17_tree_prikry_fusion` | `thm:ch04_omega_recursion` | $T_0=\{s\},\ T_{n+1}=\{t\cup\{\alpha\} \mid t\in T_n, \alpha\in A_t\}$ | べき集合・分出・置換公理より一意 |
| Ch.18 | クラブ撃ち込み強制 $\Pbb_S$ の初等部分モデル内 $\omega$-降鎖 | `rec:ch18_stationary_reflection_chain` | `thm:ch04_omega_recursion` | $\max(q)>\gamma_n$ と $\eta\in(\xi_n,\delta)$ 強制の $\lhd$-最小拡張 | $N \elem H(\theta)$ と整列順序 $\lhd$ より一意 |
| Ch.19 | $\alpha$-到達不能基数および $\alpha$-Mahlo 基数の階層 $I_\alpha(\kappa), M_\alpha(\kappa)$ | `rec:ch19_inacc_mahlo_hierarchy` | `thm:ch05_transfinite_recursion` | 後続で非有界・定常反射、極限で共通部分 | $\power(\kappa+1)^2$ 上の分出・置換より一意 |
| Ch.19 | 可測基数の反復超冪列 $\langle M_\alpha, j_{\alpha,\beta} \rangle$ | `rec:ch19_iterated_ultrapower` | `thm:ch05_transfinite_recursion` | 後続で内部超冪、極限で直極限＋Mostowski 崩壊 | Gaifman 整礎性定理と `thm:ch05_mostowski` より一意 |
| Ch.20 | 超コンパクト基数 $\kappa$ 上の Laver 関数候補 $f \colon \kappa \to V_\kappa$ | `rec:ch20_laver_function` | `thm:ch05_transfinite_recursion` | 最小反例 $(\lambda_\alpha, x)$ の $\lhd$-最小選択 | 強到達不能性と整列順序 $\lhd$ より一意 |
| Ch.21 | 初等埋め込み $j$ の臨界列 $\langle \kappa_n \mid n < \omega \rangle$ と上限 $\lambda$ | `rec:ch21_critical_sequence` | `thm:ch04_omega_recursion` | $\kappa_0 = \crit(j),\ \kappa_{n+1} = j(\kappa_n)$ | $j$ の厳密単調増加性と $\omega$-再帰より一意 |
| Ch.22 | 2つのモデル $(M, U), (N, W)$ の最小不一致点による比較反復列 | `rec:ch22_comparison_iteration` | `thm:ch05_transfinite_recursion` | 最小不一致測度側の超冪反復＋極限直極限 | Gaifman 整礎性定理と `thm:ch05_mostowski` より一意 |
| Ch.23 | Laver 準備の Easton 台反復強制列 $\langle \Pbb_\alpha, \name{\Qbb}_\alpha, \lambda_\alpha \rangle$ | `rec:ch23_laver_prep` | `thm:ch05_transfinite_recursion` | Laver 関数 $f(\alpha)=(\name{\Qbb},\theta)$ に従う $\alpha$-有向閉強制の Easton 台反復 | 強到達不能性と置換公理より $V_\kappa$ 内で一意 |
| Ch.23 | $\PFA$ モデルのための長さ $\kappa$ の CS 反復強制列 | `rec:ch23_pfa_iteration` | `thm:ch05_transfinite_recursion` | Laver 関数 $f(\alpha)$ が固有強制名前のとき採用する CS 反復 | 強到達不能性（$\mu^{\aleph_0}<\kappa$）と置換公理より一意 |
| Ch.26 | 遺伝的対称名前のクラス $\mathrm{HS}$ | `rec:ch26_hs_names` | `thm:ch05_wf_recursion`（整礎再帰） | $G(\tau, h) = 1 \iff \Sym_{\mathcal{G}}(\tau) \in \mathcal{F} \land \forall (\sigma, p) \in \tau\,(h(\sigma)=1)$ | $\prec_{\mathrm{name}}$ の整礎性・集合性（$\tc(\tau)$ に含まれる）より置換公理・一意存在で well-defined |
