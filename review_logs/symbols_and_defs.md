# 用語・記号・公理依存台帳 (`review_logs/symbols_and_defs.md`)

バッチを跨いだ前方参照・記号矛盾・暗黙の公理依存を防ぐための横断索引。既存メタ台帳 `00_meta/glossary_and_symbols.md`・`00_meta/style_and_conventions.md` と同期して運用する。

## 全体統一規約
- **強制順序**: Kunen 流（$(\mathbb{P}, \le, 1_{\mathbb{P}})$ で $p \le q$ は $p$ がより強い条件、最大元 $1_{\mathbb{P}}$ が最弱条件）。
- **クラス関数・超限再帰**: `transfinitedef` 環境で再帰定理の版・クラス関数 $G$・Well-definedness（置換公理による集合性＋一意性）を明示。
- **前方参照**: 本文中禁止。将来展望は `outlookbox` に隔離。

## 章別導入記録

| 初出章 | 用語・記号 | 定義・規約の要約 | 依存する公理・主要定理 | 主な参照文献 |
| :--- | :--- | :--- | :--- | :--- |
| 前付 | $\ZFC, \ZF, \Ord, \Card, \aleph_\alpha, \beth_\alpha, f\restr A, L, \HOD, p\forces_{\Pbb}\varphi, \name{x}, \checkname{a}, \PFA, \MM, \MMpp, \Ult(V,U), \crit(j), \UA, \Mantle, \gMantle, \Mfrak, \LangSet, \power(X)$ | 記号一覧表（導入箇所は各部で正式定義） | - | `main.tex`, `macros.tex` |
| 第1章 | $\PropVar, \FmlProp, \ModelsProp, \Lang, \Term(\Lang), \Fml(\Lang), \Sent(\Lang), \FV(\varphi), \varphi[t/x], \Mfrak \Models \varphi[s], \Hilb, \Proves, \Models$ | 命題論理・一階述語論理の構文・意味論・ヒルベルト式演繹体系（健全性・演繹定理） | メタ言語の自然数・有限列・数学的帰納法 | `olp2026slc`, `enderton2001logic`, `fuchino2021logic`, `vandendries2007logic` |
| 第2章 | $\nProves, \not\Models, \Term_0(\Lang), \Th(\Mfrak), \Mfrak \equiv \Nfrak, \Mfrak \subseteq \Nfrak, \Mfrak \elem \Nfrak, \DiagEl(\Mfrak), \prod_{i \in I}\Mfrak_i / U, \Mfrak^I / U$ | 可算言語の完全性定理・コンパクト性・Tarski--Vaught テスト・下方 LS・超積と Łoś の定理 | メタレベルの可算選択（下方 LS）、添字集合 $I$ 上の選択（Łoś の定理） | `olp2026slc`, `enderton2001logic`, `marker_intro_mt`, `geschke_mt`, `vandendries2007logic` |
| 第3章 | $\LangAr = (0, S, +, \cdot), \Nfrak, \numeral{n}, Q, \PA, \Delta_0, \Sigma_1, \beta(c,d,i), \gn{w}, \Prf_T, \Prv_T, \Con(T)$ | Robinson 算術 $Q$・Peano 算術 $\PA$・表現可能性・対角線補題・Tarski の定理・第一/第二不完全性定理・Löb の定理 | メタ数学的算術・完全性定理・Hilbert--Bernays--Löb 導出条件 (D1)–(D3) | `godel1931`, `olp2026ic`, `smith2013godel`, `enderton2001logic`, `kurahashi_incomp` |
| 第4章 | $\subseteq, \subsetneq, \forall x \in y, \exists x \in y, \exists! x, V, \emptyset, \{a,b\}, \bigcup A, \bigcap A, \power(X), x^+, (a,b), A\times B, \dom, \ran, \fld, f\restr C, {}^A B, \prod_{i\in I} A_i, \ZF, \ZFC, \omega$ | $\ZFC$ 公理系・クラス記法・Kuratowski 順序対・関係/写像・同値関係・順序構造・$\omega$ 上の帰納法と再帰定理 | $\ZF$（$\AC$ の同値性命題のみ $\AC$） | `kunen1980set`, `kunen2011set`, `jech2003set`, `doets_zf`, `karagila2017ast` |
| 第5章 | $\Ord, \Succ, \Lim, \pred_R(x), \cl_R(x), \alpha+\beta, \alpha\cdot\beta, \alpha^\beta, \otp(A,<), \tc(x), V_\alpha, \WF, \rk(x), \pi$ | 推移集合・von Neumann 順序数・超限帰納法/再帰・整礎帰納法/再帰・順序数算術・累積階層・Mostowski 崩壊補題 | $\ZF$（選択公理不使用；置換公理が超限再帰・崩壊で本質的） | `kunen1980set`, `kunen2011set`, `jech2003set`, `karagila2017ast` |
| 第6章 | $\approx, \preccurlyeq, \prec, \DC, \Card, |A|, \kappa^+, \aleph_\alpha, \omega_\alpha, \beth_\alpha, \CH, \GCH, \oplus, \otimes, \kappa^\lambda, \cf(\alpha), \Reg$ | Cantor--Bernstein・Cantor・$\AC$/Zorn/整列可能同値・Hartogs・Hessenberg・共終数・König・Hausdorff 漸化式 | Cantor--Bernstein/Cantor/Hartogs/Hessenberg/共終数基本性質は $\ZF$、後続基数の正則性・König・Hausdorff 等は $\ZFC$ | `kunen1980set`, `kunen2011set`, `jech2003set`, `jech_ac`, `karagila2017ast` |
| 第7章 | $\Club(\kappa), \Stat(\kappa), \NS_\kappa, \triangle_{\alpha<\kappa} A_\alpha, [X]^\mu, [X]^{<\mu}, \kappa \to (\lambda)^n_\mu, \mathrm{ht}_T(x), T_\alpha$ | クラブ・定常集合・Fodor・Solovay 分割・$\Delta$-システム補題・Ramsey・Erdős--Rado・木と $\omega_1$-Aronszajn 木 | $\ZFC$（クラブ/Fodor/Solovay/$\Delta$-システム/Ramsey/Erdős--Rado/Aronszajn 木） | `kunen1980set`, `kunen2011set`, `jech2003set`, `lambiehanson2022delta`, `soukup2020cst`, `williams2019part22` |
| 第8章 | $\varphi^M, \Delta_0, \Sigma_n, \Pi_n, \Delta_n^T, \ZF^-, \ZFCm, H(\theta)$ | 論理式の相対化・推移モデル・内部モデル・Lévy 階層と絶対性・Lévy--Montague 反映定理・$H(\theta) \Models \ZFCm$ | 絶対性/反映は $\ZF$、$H(\theta)$ の基本性質と $\ZFCm$ モデル性は $\ZFC$ | `kunen1980set`, `kunen2011set`, `jech2003set`, `devlin1984constructibility` |
| 第9章 | $\mathrm{Form}_{\in}, \Sat(X,\varphi,s), \Def(X), L_\alpha, L, V=L, <_\alpha, <_L, \diamondsuit, L[A], L(A)$ | 構成可能宇宙 $L$・$L \Models \ZFC + V=L + \GCH + \diamondsuit$・凝縮補題・$\omega_1$-Suslin 木・相対構成可能宇宙 | $L \Models \ZFC + \GCH + \diamondsuit$ は $\ZF$ 内で相対無矛盾性証明；$\diamondsuit \implies$ Suslin 木は $\ZFC$ | `kunen1980set`, `kunen2011set`, `jech2003set`, `devlin1984constructibility` |
| 第10章 | $\OD, \HOD, <_{\OD}, \rud(X), J_\alpha, \rho_n(J_\alpha), \Hull^{L_\lambda}(A), \zeroSharp$ | Myhill--Scott の定理・基礎的関数と Jensen $J_\alpha$-階層・$\Sigma_1$-一様化・Silver 識別不可能類と $\zeroSharp$ | Myhill--Scott と $J_\alpha$ は $\ZF$、$\zeroSharp \implies j\colon L\to L$ と $\zeroSharp \notin L$ は $\ZFC$ | `kunen1980set`, `kunen2011set`, `jech2003set`, `devlin1984constructibility`, `kanamori2003higher`, `steel2006outline` |
