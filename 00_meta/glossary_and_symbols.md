# 用語・記号・マクロ台帳 (`glossary_and_symbols.md`)

> 各章で正式定義された全用語・記号・LaTeX マクロを管理する。後続章ではここに登録済みの用語・記号のみを既知として参照できる。

| 導入章 | 用語（日本語 / 英語） | 記号 | LaTeX マクロ | ラベル (`\label`) | 備考 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Ch.01 | 有限列・語・長さ / Finite sequence, length | $\len(w)$ | `\len` | `sec:ch01_metalanguage_and_prop` | メタ言語記法（空列・連結・初期切片・真の初期切片） |
| Ch.01 | 写像の制限 / Restriction of a function | $f \restr S$ | `\restr` | `sec:ch01_metalanguage_and_prop` | メタ言語記法（第II部で ZFC 内に再定義予定） |
| Ch.01 | 命題変数 / Propositional variable | $\PropVar$ | `\PropVar` | `def:ch01_prop_formula` | $\{p_0, p_1, \dots\}$ |
| Ch.01 | 命題論理式 / Propositional formula | $\FmlProp, \FmlProp^{(n)}$ | `\FmlProp` | `def:ch01_prop_formula` | $\neg, \to$ を基本結合子とし $\land, \lor, \leftrightarrow$ は省略記法（$\equiv$） |
| Ch.01 | 付値・一意拡張 / Valuation | $v, \bar{v}$ | — | `prop:ch01_prop_valuation_ext`, `def:ch01_prop_semantics` | $v \colon \PropVar \to \{0,1\}$, $\bar{v} \colon \FmlProp \to \{0,1\}$ |
| Ch.01 | 恒真式（トートロジー） / Tautology | — | — | `def:ch01_prop_semantics` | すべての付値で $\bar{v}(\varphi)=1$ |
| Ch.01 | 命題的帰結 / Propositional consequence | $\Sigma \ModelsProp \varphi$ | `\ModelsProp` | `def:ch01_prop_semantics` | |
| Ch.01 | 一階言語（シグネチャ） / First-order language | $\Lang = (\mathcal{C}, \mathcal{F}, \mathcal{R}, \arity)$ | `\Lang`, `\arity` | `def:ch01_language` | 定数・関数・関係記号とアリティ $\arity \ge 1$ |
| Ch.01 | 変数記号 / Variable symbol | $\Var$ | `\Var` | `def:ch01_language` | $\{v_0, v_1, \dots\}$ |
| Ch.01 | 集合論の言語 / Language of set theory | $\LangSet$ | `\LangSet` | `ex:ch01_languages` | 唯一の 2 項関係記号 $\in$ のみを持つ言語 |
| Ch.01 | 項 / Term | $\Term(\Lang), \Term^{(k)}(\Lang)$ | `\Term` | `def:ch01_term` | |
| Ch.01 | 原子論理式・論理式 / Atomic formula, Formula | $\Fml(\Lang), \Fml^{(k)}(\Lang)$ | `\Fml` | `def:ch01_formula` | 存在量記号 $\exists$ は $\neg\forall\neg$ の省略記法 |
| Ch.01 | 項の変数集合 / Variables of a term | $\Var(t)$ | `\Var` | `def:ch01_free_vars` | 構造再帰で定義 |
| Ch.01 | 自由変数 / Free variables | $\FV(\varphi)$ | `\FV` | `def:ch01_free_vars` | 構造再帰で定義 |
| Ch.01 | 文（閉論理式） / Sentence | $\Sent(\Lang)$ | `\Sent` | `def:ch01_free_vars` | $\FV(\varphi) = \emptyset$ |
| Ch.01 | 代入・代入可能性 / Substitution, Free for | $u[t/x], \varphi[t/x]$ | — | `def:ch01_substitution` | 変数の捕獲を防ぐ条件 |
| Ch.01 | $\Lang$-構造・台集合 / $\Lang$-structure, Domain | $\Mfrak, M$ | `\Mfrak` | `def:ch01_structure` | $M \neq \emptyset$, $c^{\Mfrak}, f^{\Mfrak}, R^{\Mfrak}$ |
| Ch.01 | 変数割り当て・変更割り当て / Assignment | $s, s[x \mapsto a]$ | — | `def:ch01_tarski_satisfaction` | $s \colon \Var \to M$ |
| Ch.01 | 項の解釈 / Term interpretation | $t^{\Mfrak}[s]$ | — | `def:ch01_tarski_satisfaction` | 構造再帰で定義 |
| Ch.01 | Tarski の充足関係 / Satisfaction relation | $\Mfrak \Models \varphi[s]$, $\Mfrak \not\Models \varphi[s]$ | `\Models` | `def:ch01_tarski_satisfaction` | 構造再帰で定義 |
| Ch.01 | モデル・妥当式・論理的帰結 / Model, Validity, Consequence | $\Mfrak \Models \varphi$, $\Models \varphi$, $\Gamma \Models \varphi$ | `\Models` | `def:ch01_semantic_consequence` | $\Mfrak \Models \varphi \iff \forall s\,(\Mfrak \Models \varphi[s])$ |
| Ch.01 | ヒルベルト式演繹体系 / Hilbert deductive system | $\Hilb$ | `\Hilb` | `def:ch01_hilbert_system` | 公理 (A1)–(A3), (Q1)–(Q2), (E1)–(E4b) と推論規則 MP, Gen |
| Ch.01 | 形式証明・証明可能性 / Formal proof, Provability | $\Gamma \Proves \varphi$, $\Proves \varphi$ | `\Proves` | `def:ch01_proof` | |
| Ch.02 | 証明不可能性・言語添字 / Non-provability | $\Gamma \nProves \varphi$, $\Gamma \Proves_{\Lang} \varphi$, $\Gamma \not\Models \varphi$ | `\nProves` | `sec:ch02_consistency_lindenbaum` | |
| Ch.02 | 無矛盾・矛盾・極大無矛盾 / Consistent, Maximally consistent | — | — | `def:ch02_consistency` | |
| Ch.02 | 可算言語 / Countable language | $\Lang$ | `\Lang` | `def:ch02_countable_language` | $\mathcal{C} \cup \mathcal{F} \cup \mathcal{R}$ が空・有限・可算無限 |
| Ch.02 | 証人性質・Henkin 理論 / Witness property, Henkin theory | $T^*$ | — | `def:ch02_henkin_theory` | すべての $\exists x\,\varphi$ に対し証人定数 $c$ が存在 |
| Ch.02 | 閉項 / Closed term | $\Term_0(\Lang^*)$ | `\Term` | `sec:ch02_henkin_completeness` | $\Var(t) = \emptyset$ を満たす項 |
| Ch.02 | 制限構造 / Reduct | $\Mfrak^* \restr \Lang$ | `\restr` | `thm:ch02_completeness` | 解釈を部分言語 $\Lang$ に制限した構造 |
| Ch.02 | 完全理論・初等的同値 / Complete theory, Elementary equivalence | $\Th(\Mfrak)$, $\Mfrak \equiv \Nfrak$ | `\Th` | `def:ch02_substructure_and_elem` | |
| Ch.02 | 部分構造・埋め込み・同型 / Substructure, Embedding, Isomorphism | $\Mfrak \subseteq \Nfrak$, $\Mfrak \cong \Nfrak$ | — | `def:ch02_substructure_and_elem` | |
| Ch.02 | 初等部分構造・初等拡大 / Elementary substructure, extension | $\Mfrak \elem \Nfrak$ | `\elem` | `def:ch02_substructure_and_elem` | |
| Ch.02 | 初等埋め込み / Elementary embedding | $j \colon \Mfrak \to \Nfrak$ | — | `def:ch02_substructure_and_elem` | すべての論理式の充足を保存 |
| Ch.02 | 初等図式 / Elementary diagram | $\DiagEl(\Mfrak)$ | `\DiagEl` | `def:ch02_elem_diagram` | $\Th(\Mfrak_M)$（$\Lang_M = \Lang \cup \{c_a \mid a \in M\}$） |
| Ch.02 | フィルター・超フィルター / Filter, Ultrafilter | $U \subseteq \power(I)$ | `\power` | `def:ch02_filter_ultrafilter` | 単項・非単項超フィルターを含む |
| Ch.02 | 超積・超冪 / Ultraproduct, Ultrapower | $\prod_{i \in I} \Mfrak_i / U$, $\Mfrak^I / U$ | — | `def:ch02_ultraproduct` | 同値関係 $f \sim_U g$ による商構造 |
| Ch.03 | 算術の言語 / Language of arithmetic | $\LangAr = (0, S, +, \cdot)$ | `\LangAr` | `def:ch03_lang_ar_numerals` | 定数 $0$、後者 $S$、加法 $+$、乗法 $\cdot$ |
| Ch.03 | 算術の標準モデル / Standard model of arithmetic | $\mathfrak{N} = (\mathbb{N}, 0, S, +, \cdot)$ | — | `def:ch03_lang_ar_numerals` | |
| Ch.03 | 数項 / Numeral | $\numeral{n}$ | `\numeral` | `def:ch03_lang_ar_numerals` | $\numeral{0} \equiv 0, \numeral{n+1} \equiv S(\numeral{n})$ |
| Ch.03 | Robinson 算術・Peano 算術 / Robinson arithmetic, Peano arithmetic | $Q, \PA$ | `\PA` | `def:ch03_robinson_Q_and_PA` | (Q1)–(Q7) および帰納法公理図式 (Ind) |
| Ch.03 | 原始再帰関数・原始再帰関係 / Primitive recursive function, relation | $\chi_R$ | — | `def:ch03_prim_rec` | 初期関数・合成・原始再帰の閉包 |
| Ch.03 | 有界量化子・$\Delta_0$ 論理式・$\Sigma_1$ 論理式 / Bounded quantifier, $\Delta_0$, $\Sigma_1$ | $\forall x \le t, \exists x \le t$ | — | `def:ch03_sigma1_representability` | $t_1 < t_2 \equiv (t_1 \le t_2 \land t_1 \neq t_2)$ |
| Ch.03 | 表現可能性 / Representability | — | — | `def:ch03_sigma1_representability` | 関係および関数の $T$ における表現可能性 |
| Ch.03 | Gödel の $\beta$ 関数 / Gödel's $\beta$-function | $\beta(c, d, i)$, $\mathrm{Beta}(c, d, i, a)$ | — | `lem:ch03_beta_function` | $c$ を $1+(i+1)d$ で割った余り（$\Delta_0$ 定義可能） |
| Ch.03 | Gödel 数 / Gödel number | $\gn{w}, \gn{\pi}$ | `\gn` | `def:ch03_godel_numbering` | 素因数分解による記号列・形式証明の単射符号化 |
| Ch.03 | 対角化関数・原始再帰的に公理化された理論 / Diagonalization function, Primitively recursively axiomatized theory | $\mathrm{diag}$, $\mathrm{Proof}_T(p, e)$ | — | `sec:ch03_godel_numbering_diagonal` | |
| Ch.03 | 証明述語・無矛盾性文 / Provability predicate, Consistency sentence | $\Prf_T(y, x)$, $\Prv_T(x)$, $\Con(T)$ | `\Prf`, `\Prv`, `\Con` | `def:ch03_provability_predicate` | $\Con(T) \equiv \neg\Prv_T(\numeral{\gn{0 = S(0)}})$ |
| Ch.03 | $\omega$-無矛盾性 / $\omega$-consistency | — | — | `def:ch03_provability_predicate` | |
| Ch.03 | 決定不能文・Gödel 文・Rosser 文 / Undecidable sentence, Gödel sentence, Rosser sentence | $G, R$ | — | `thm:ch03_godel_first`, `thm:ch03_rosser_first` | $T \nProves \sigma$ かつ $T \nProves \neg\sigma$ |
| Ch.03 | Hilbert--Bernays--Löb の導出条件 / HBL derivability conditions | (D1)–(D3) | — | `def:ch03_hbl_conditions` | 第二不完全性定理・Löb の定理の公理的基盤 |
| Ch.04 | 包含関係・部分集合 / Subset | $x \subseteq y$, $x \subsetneq y$ | — | `def:ch04_basic_abbrev` | |
| Ch.04 | クラス・真のクラス・宇宙 $V$ / Class, Proper class, Universe | $\{x \mid \varphi(x, \vec{p})\}$, $V$ | — | `def:ch04_classes` | $\LangSet$-論理式のメタ言語略記 |
| Ch.04 | $\ZF$・$\ZFC$ 公理系 / Zermelo--Fraenkel set theory | $\ZF, \ZFC, \AC$ | `\ZF`, `\ZFC`, `\AC` | `def:ch04_zf_zfc` | 全 10 公理（外延〜選択） |
| Ch.04 | 基本集合演算 / Basic set operations | $\emptyset, \{a,b\}, \bigcup A, \bigcap A, \power(X)$ | `\power` | `def:ch04_basic_set_ops` | |
| Ch.04 | 後者・帰納的集合 / Successor, Inductive set | $x^+ = x \cup \{x\}$ | — | `ax:ch04_infinity` | |
| Ch.04 | Kuratowski 順序対・直積 / Ordered pair, Cartesian product | $(a,b)$, $A \times B$ | — | `def:ch04_ordered_pair`, `prop:ch04_cartesian_product` | |
| Ch.04 | 関係・写像・定義域・値域・台・制限・関数空間 / Relation, Function, Domain, Range | $\dom, \ran, \fld, f \restr C, {}^A B, \prod_{i\in I} A_i$ | `\dom`, `\ran`, `\fld`, `\restr`, `\id` | `def:ch04_rel_func` | 単射・全射・全単射・選択関数 |
| Ch.04 | 同値関係・商集合・半順序・全順序・整列集合・順序同型 / Orders | $A/E$, $(A, <)$, $\cong$ | — | `def:ch04_equiv_quotient`, `def:ch04_orders`, `def:ch04_order_iso` | |
| Ch.04 | 自然数集合 / Set of natural numbers | $\omega$ | — | `def:ch04_omega` | 最小の帰納的集合 |
| Ch.05 | 推移集合・順序数 / Transitive set, Ordinal | $\Ord$, $\alpha < \beta$ | `\Ord` | `def:ch05_ordinal` | von Neumann 順序数 |
| Ch.05 | 後続順序数・極限順序数 / Successor, Limit ordinal | $\Succ, \Lim$ | `\Succ`, `\Lim` | `def:ch05_succ_lim` | |
| Ch.05 | クラス関数・整礎関係・集合的関係・先行元 / Class function, Well-founded, Set-like | $\pred_R(x), \cl_R(x)$ | `\pred`, `\cl` | `def:ch05_wellfounded_setlike`, `lem:ch05_setlike_closure` | |
| Ch.05 | 順序数算術・順序型 / Ordinal arithmetic, Order type | $\alpha+\beta, \alpha\cdot\beta, \alpha^\beta, \otp(A,<)$ | `\otp` | `rec:ch05_ord_add`, `rec:ch05_ord_mul`, `rec:ch05_ord_exp`, `thm:ch05_wo_representation` | |
| Ch.05 | 推移閉包・累積階層・階数 / Transitive closure, Cumulative hierarchy, Rank | $\tc(x), V_\alpha, \WF, \rk(x)$ | `\tc`, `\WF`, `\rk` | `rec:ch05_tc`, `rec:ch05_V_alpha`, `rec:ch05_rank` | |
| Ch.05 | 外延的関係・Mostowski 崩壊写像 / Extensional relation, Mostowski collapse | $\pi \colon A \to M$ | — | `def:ch05_extensional_rel`, `rec:ch05_mostowski_collapse` | |
| Ch.06 | 対等性・濃度比較 / Equinumerosity | $A \approx B, A \preccurlyeq B, A \prec B$ | — | `def:ch06_equinumerosity` | |
| Ch.06 | 従属選択公理 / Axiom of Dependent Choice | $\DC$ | `\DC` | `def:ch06_dc` | |
| Ch.06 | 基数・濃度・後続基数 / Cardinal, Cardinality, Successor cardinal | $\Card, \lvert A\rvert, \kappa^+$ | `\Card` | `def:ch06_cardinal`, `thm:ch06_hartogs` | Hartogs 数 |
| Ch.06 | アレフ列・ベート列・極限基数・強極限基数・$\CH, \GCH$ | $\aleph_\alpha, \omega_\alpha, \beth_\alpha, \CH, \GCH$ | `\CH`, `\GCH` | `rec:ch06_aleph`, `rec:ch06_beth`, `def:ch06_ch_gch` | |
| Ch.06 | 基数算術 / Cardinal arithmetic | $\kappa \oplus \lambda, \kappa \otimes \lambda, \kappa^\lambda, \sum, \prod$ | — | `def:ch06_card_arith` | |
| Ch.06 | 共終数・正則基数・特異基数 / Cofinality, Regular, Singular | $\cf(\alpha), \Reg$ | `\cf`, `\Reg` | `def:ch06_cofinality` | |
| Ch.07 | クラブ集合・定常集合・非定常イデアル・対角共通部分 | $\Club(\kappa), \Stat(\kappa), \NS_\kappa, \triangle_{\alpha<\kappa} A_\alpha$ | `\Club`, `\Stat`, `\NS` | `def:ch07_club_stationary` | |
| Ch.07 | 押し下げ関数 / Regressive function | $f(\alpha) < \alpha$ | — | `def:ch07_regressive` | |
| Ch.07 | $\Delta$-システム・根 / Delta-system, Root | $a \cap b = r$ | — | `def:ch07_delta_system` | |
| Ch.07 | 分割関係・単色集合 / Partition relation, Homogeneous set | $[X]^n, [X]^{<\kappa}, \kappa \to (\lambda)^n_\mu$ | — | `def:ch07_partition_arrow` | |
| Ch.07 | 木・高さ・レベル・枝・反鎖・Aronszajn/Suslin/Kurepa 木 | $(T, <_T), T_\alpha, \mathrm{ht}(T)$ | — | `def:ch07_trees` | |
| Ch.08 | 論理式の相対化 / Relativization | $\varphi^M$, $M \Models \sigma$ | `\Models` | `def:ch08_relativization` | 量化子をクラス $M$ に制限 |
| Ch.08 | 推移クラス・推移モデル・内部モデル / Transitive, Inner model | $M \Models \ZF$ | — | `def:ch08_transitive_inner_model` | $\Ord \subseteq M$ なる推移モデル |
| Ch.08 | 有界量化子・Lévy 階層 / Bounded quantifier, Lévy hierarchy | $\Delta_0, \Sigma_n, \Pi_n, \Delta_n^T$ | — | `def:ch08_levy_hierarchy` | |
| Ch.08 | 絶対性（上方・下方・完全） / Absoluteness | $\varphi^M \leftrightarrow \varphi^N$ | — | `def:ch08_absoluteness` | |
| Ch.08 | 有限部分理論 $\ZFCm, \ZF^-$ | $\ZFCm, \ZF^-$ | `\ZFCm` | `def:ch08_zfcm` | 冪集合公理を除いた理論 |
| Ch.08 | 累積クラス階層 / Cumulative class hierarchy | $\langle W(\alpha) \mid \alpha \in \Ord \rangle$ | — | `def:ch08_cumulative_class_hierarchy` | 単調・連続な集合列 |
| Ch.08 | 遺伝的濃度 $< \theta$ の集合 / Hereditary cardinality $< \theta$ | $H(\theta), H(\omega), H(\omega_1)$ | — | `def:ch08_H_theta` | $\{x \mid \lvert\tc(x)\rvert < \theta\}$ |
| Ch.09 | 内部論理式コード・内部充足関係 / Internal syntax & satisfaction | $\mathrm{Form}_{\in}, \Sat(X, \varphi, s)$ | `\Sat` | `rec:ch09_internal_form`, `rec:ch09_internal_sat` | $\ZF^-$ 内の集合論的定式化 |
| Ch.09 | 定義可能部分集合族 / Definable subsets | $\Def(X)$ | `\Def` | `def:ch09_def_operator` | 一階定義可能部分集合全体 |
| Ch.09 | 構成可能階層・構成可能宇宙・構成可能性公理 | $L_\alpha, L, V = L$ | — | `rec:ch09_L_hierarchy`, `def:ch09_axiom_V_eq_L` | Gödel の構成可能宇宙 |
| Ch.09 | 標準整列順序 / Canonical well-ordering of $L$ | $<_\alpha, <_L$ | — | `rec:ch09_L_wellorder` | $L$ 上の定義可能整列順序 |
| Ch.09 | ダイヤモンド原理 / Diamond principle | $\diamondsuit$ | `\diamondsuit` | `def:ch09_diamond` | Jensen の組合せ原理 |
| Ch.09 | 相対構成可能宇宙 / Relative constructible universe | $L[A], L(A), \Def_A(X)$ | `\Def` | `rec:ch09_rel_L` | $L[A] \Models \ZFC$, $L(A) \Models \ZF$ |
| Ch.10 | 順序数定義可能集合・遺伝的順序数定義可能集合 | $\OD, \HOD, <_{\OD}$ | `\OD`, `\HOD` | `def:ch10_OD_HOD`, `lem:ch10_OD_wellorder` | $L \subseteq \HOD \subseteq V$ |
| Ch.10 | 基礎的関数・基礎的閉包・Jensen の $J_\alpha$-階層 | $\rud(X), J_\alpha$ | `\rud` | `def:ch10_rudimentary`, `rec:ch10_J_hierarchy` | 微細構造の基盤階層 |
| Ch.10 | $\Sigma_n$-射影・$\Sigma_1$-一様化 / Projectum, Uniformization | $\rho_n(J_\alpha)$ | — | `def:ch10_projectum` | |
| Ch.10 | 順序識別不可能集合・定義可能 Skolem 閉包 | $\Hull^{L_\lambda}(A)$ | `\Hull` | `def:ch10_indiscernibles` | |
| Ch.10 | Silver 識別不可能類・ゼロシャープ | $I, \zeroSharp$ | `\zeroSharp` | `def:ch10_zero_sharp` | $L$ への非自明初等埋め込み |
| Ch.11 | 強制半順序・条件・両立性・稠密・フィルター / Forcing poset, dense, generic filter | $(\Pbb, \le, \oneP), p \compat q, p \incompat q, G$ | `\Pbb`, `\oneP`, `\compat`, `\incompat` | `def:ch11_forcing_poset` | Kunen 流規約（$p \le q$ が強い） |
| Ch.11 | Cohen 強制（基本版） / Cohen forcing | $\Fn(\omega, 2)$ | `\Fn` | `ex:ch11_cohen_poset` | |
| Ch.11 | $\Pbb$-名前・標準名前・解釈・強制拡大 | $V^{\Pbb}, M^{\Pbb}, \checkname{x}, \name{G}, \val{\tau}{G}, M[G]$ | `\checkname`, `\name`, `\val` | `rec:ch11_P_names`, `rec:ch11_check_names`, `rec:ch11_val` | 整礎再帰で定義 |
| Ch.11 | 構文論的強制関係 / Syntactic forcing relation | $p \forces_{\Pbb}^* \varphi, p \forces_{\Pbb} \varphi, p \nforces \varphi$ | `\forces`, `\nforces` | `rec:ch11_atomic_forcing`, `def:ch11_syntactic_forcing` | $M$ 内で定義可能 |
| Ch.12 | 反鎖・極大反鎖・$\kappa$-鎖条件・可算鎖条件 | $\kappa$-c.c., c.c.c. | — | `def:ch12_antichain_cc` | c.c.c. = $\aleph_1$-c.c. |
| Ch.12 | $\kappa$-閉強制半順序 / $\kappa$-closed poset | $\kappa$-closed | — | `def:ch12_kappa_closed` | 長さ $<\kappa$ の降下列に下界 |
| Ch.12 | よい名前 / Nice name | $\tau = \bigcup (\{\pi\} \times A_\pi)$ | — | `def:ch12_nice_name` | 反鎖による標準代表元 |
| Ch.12 | 一般化 Cohen 強制 / Generalized Cohen forcing | $\Fn(I, J, \kappa), \Add(\kappa, \lambda)$ | `\Fn`, `\Add` | `def:ch12_cohen_general` | $\Add(\kappa,\lambda)=\Fn(\lambda\times\kappa,2,\kappa)$ |
| Ch.12 | マーティンの公理 / Martin's Axiom | $\MA(\kappa), \MA$ | `\MA` | `def:ch12_MA` | c.c.c. 強制法上のフィルター存在 |
| Ch.13 | 積強制半順序・台・有限台積・$\kappa$-台積 | $\Pbb_1 \times \Pbb_2, \supp(p), \prod^{<\kappa} \Pbb_i$ | `\supp` | `def:ch13_product_poset` | 成分ごとの順序 |
| Ch.13 | $\kappa$-分配的強制半順序 / $\kappa$-distributive poset | $\kappa$-distributive | — | `def:ch13_kappa_distributive` | $<\kappa$ 個の開稠密集合の交わりが稠密 |
| Ch.13 | Easton 関数・Easton 台積強制 | $F \colon R \to \Card, \Pbb_F$ | — | `def:ch13_easton_function_and_poset` | 単調性＋König 条件 |
| Ch.13 | 単一崩壊・Lévy 崩壊 / Lévy collapse | $\Col(\kappa, \alpha), \Col(\kappa, <\lambda)$ | `\Col` | `def:ch13_levy_collapse` | $\kappa$-閉かつ $\lambda$-c.c. |
| Ch.14 | 2段階反復強制 / Two-step iteration | $\Pbb * \name{\Qbb}$ | — | `def:ch14_two_step` | Kunen流順序 |
| Ch.14 | 完全埋め込み・商強制 / Complete embedding & quotient forcing | $i \colon \Pbb \to \Qbb, \Qbb / G$ | — | `def:ch14_complete_embedding_quotient` | 商強制定理 |
| Ch.14 | FS・CS・RCS 反復強制列 / FS, CS, RCS iterated forcing | $\langle \Pbb_\xi, \name{\Qbb}_\xi \mid \xi < \alpha \rangle$ | `\supp` | `rec:ch14_fs_cs_iteration`, `rec:ch14_rcs_iteration` | 超限再帰で定義 |
| Ch.15 | $(M, \Pbb)$-ジェネリック条件・固有強制法 / Proper forcing | $(M, \Pbb)$-generic | `\elem` | `def:ch15_M_generic_and_proper` | 可算初等部分モデル |
| Ch.15 | $\Pkappa{\omega_1}{\lambda}$ 上のクラブ・定常集合 | $\Pkappa{\omega_1}{\lambda}$ | `\Pkappa` | `def:ch15_pomega1_club_stat` | 固有性の同値特徴づけ |
| Ch.15 | $(M, \Pbb)$-半ジェネリック条件・半固有強制法 / Semi-proper forcing | $(M, \Pbb)$-semi-generic | — | `def:ch15_semiproper` | Namba 強制が代表例 |
| Ch.16 | 強固有強制法・剰余 / Strong properness & residue | $q \restr M$ | `\restr` | `def:ch16_strongly_proper` | 強固有 $\implies$ 固有 |
| Ch.16 | Todorcevic 側条件強制（$\in$-連鎖） | $\Pbb_{\mathrm{SC}}(\theta)$ | — | `def:ch16_todorcevic_sc` | 有限 $\in$-連鎖 |
| Ch.16 | Neeman 2型側条件強制 | $\Pbb_{\mathcal{S}, \mathcal{T}}$ | — | `def:ch16_neeman_poset` | 可算・推移 2 層モデル |
| Ch.16 | Krueger 十分集合 / Adequate sets | $\mathrm{Adequate}$ | — | `def:ch16_adequate_sets` | $\CH$ 下の $\Delta$-システム分離 |
| Ch.17 | $\kappa$-完備超フィルター・正規超フィルター | $\triangle_{\alpha<\kappa} A_\alpha \in U$ | — | `def:ch17_normal_ultrafilter` | 非単項仮定下で強極限 |
| Ch.17 | Prikry 強制法・幹・直接拡張 / Prikry forcing & direct extension | $\Pbb_U, (s, A), \le^*$ | — | `def:ch17_prikry_forcing` | $\kappa^+$-c.c., $\le^*$ は $\kappa$-閉 |
| Ch.17 | $U$-分岐木・Tree Prikry 強制法 | $\Pbb_U^{\mathrm{tree}}, \mathrm{Succ}_T(t)$ | — | `def:ch17_tree_prikry` | 非正規・Magidor への拡張基盤 |
| Ch.18 | 定常集合保存強制法・強制法公理 $\PFA, \SPFA, \MM, \MMpp$ | $\mathrm{FA}_\kappa(\mathcal{C}), \PFA, \SPFA, \MM, \MMpp$ | `\PFA`, `\SPFA`, `\MM`, `\MMpp` | `def:ch18_forcing_axioms` | $\omega_1$ 定常集合保存クラスが最大 |
| Ch.18 | 終極支配関係・境界数・Hechler 強制 | $<^*, \mathfrak{b}, \mathbb{D}$ | — | `def:ch18_bounding_number` | $\MA(\omega_1) \implies \mathfrak{b} \ge \aleph_2$ |
| Ch.18 | 決定性公理・Woodin の $\Pmax$・公理 $(*)$ | $\AD, \Pmax, (*)$ | `\AD`, `\Pmax` | `def:ch18_AD`, `def:ch18_pmax_star` | Asperó--Schindler: $\MMpp \implies (*)$ |
| Ch.19 | 強到達不能基数・強極限基数・Mahlo 基数 | $V_\kappa \Models \ZFC$ | — | `def:ch19_inaccessible_mahlo` | $\alpha$-到達不能・$\alpha$-Mahlo 階層あり |
| Ch.19 | 木性質・弱コンパクト基数 | $\kappa \to (\kappa)^2_2$ | — | `def:ch19_weakly_compact` | 強到達不能下で木性質 $\iff \kappa\to(\kappa)^2_2$ |
| Ch.19 | 可測基数・測度・正規測度 | $U \subseteq \power(\kappa)$ | — | `def:ch19_measurable` | 非単項 $\kappa$-完備超フィルター |
| Ch.19 | クラス超冪・Scott のトリック・臨界点 | $\Ult(V, U), \crit(j), \jmap$ | `\Ult`, `\crit`, `\jmap` | `def:ch19_class_ultrapower` | 可測 $\iff$ 非自明埋め込みの臨界点 |
| Ch.20 | $(\kappa, \lambda)$-extender・extender 超冪 | $E = \langle E_a \rangle, \Ult(V, E)$ | `\Ult` | `def:ch20_extender` | 集合サイズで $V_\lambda \subseteq M$ を表現 |
| Ch.20 | 強基数・Woodin 基数 | $V_\lambda \subseteq M, j(A) \cap V_\eta = A \cap V_\eta$ | — | `def:ch20_strong_woodin` | Woodin 基数は強到達不能・可測極限 |
| Ch.20 | 超コンパクト基数・強コンパクト基数・正規細超フィルター | $\Pkappa{\kappa}{\lambda}, {}^\lambda M \subseteq M$ | `\Pkappa` | `def:ch20_supercompact_strongly_compact` | $\lambda$-超コンパクト $\iff$ 正規細超フィルター |
| Ch.20 | Laver 関数 / Laver function | $f \colon \kappa \to V_\kappa, j(f)(\kappa) = x$ | — | `rec:ch20_laver_function` | 任意の超コンパクト基数上に存在 |
| Ch.21 | 拡張可能基数・Vopěnka の原理・巨大基数（huge） | $j \colon V_{\kappa+\eta} \to V_\zeta, {}^{j(\kappa)} M \subseteq M$ | — | `def:ch21_extendible_vopenka_huge` | 拡張可能 $\implies$ 超コンパクト |
| Ch.21 | 階数から階数への公理 $I_3, I_2, I_1, I_0$・臨界列 | $I_0 \implies I_1 \implies I_2 \implies I_3, \lambda=\sup \kappa_n$ | — | `def:ch21_rank_into_rank`, `rec:ch21_critical_sequence` | Kunen 不整合限界の直下 |
| Ch.22 | 内部超冪比較・超冪公理 $\UA$・Mitchell 順序・Rudin--Frolík 順序 | $\UA, \triangleleft, \le_{\mathrm{RF}}$ | `\UA` | `def:ch22_UA_and_orders` | $\UA$ 下で $\triangleleft$ は厳密整列順序 |
| Ch.22 | Exacting 基数・Ultraexacting 基数 | $j \colon X \to V_\beta, \alpha < \crit(j) < \lambda, j(\lambda)=\lambda$（ultraexacting は $+ j\restr V_\lambda\in X$） | — | `def:ch22_exacting_ultraexacting` | 2024--2026最前線、$V\neq\HOD$ 導出 |
| Ch.23 | 初等埋め込みの持ち上げ・マスター条件・$\kappa$-有向閉性 | $j^* \colon V[G] \to M[H]$ | — | `def:ch23_lifting_and_master` | $j''G \subseteq H$ が持ち上げの必要十分条件 |
| Ch.23 | Easton 台反復強制・Laver 準備 | $\Pbb = \Pbb_\kappa$ | — | `def:ch23_easton_support_iteration`, `rec:ch23_laver_prep` | 正則極限で直極限、特異極限で逆極限 |
| Ch.23 | 宝くじ和・ギャップ強制法 | $\bigoplus \mathcal{A}$ | — | `def:ch23_lottery_and_gap` | Hamkins Lottery Preparation・Gap Forcing の基礎 |
| Ch.24 | 基盤モデル（ground） | $W$ / $W_r$ | — | `def:ch24_ground_approx_covering`, `thm:ch24_laver_woodin_gmd` | $V = W[G]$ となる推移内部モデル $W \Models \ZFC$ |
| Ch.24 | $\delta$-被覆性質・$\delta$-近似性質 | $(W, U)$ | — | `def:ch24_ground_approx_covering` | Hamkins による小強制拡大の特徴づけ性質 |
| Ch.24 | 部分理論 $\ZFC_\delta$ | $\ZFC_\delta$ | — | `def:ch24_zfc_delta` | 基盤モデル定義可能性に用いる有限部分理論 |
| Ch.24 | 基盤公理・岩盤・岩盤公理・堅固な岩盤 | $\GA, \BA$ | `\GA`, `\BA` | `def:ch24_GA_BA` | 真の基盤モデルの非存在（$\GA$）と最小基盤の存在（$\BA$） |
| Ch.25 | マントル・ジェネリック・マントル・ジェネリック $\HOD$ | $\Mantle, \gMantle, \gHOD$ | `\Mantle`, `\gMantle`, `\gHOD` | `def:ch25_mantle_gmantle_ghod` | 全基盤モデルの共通部分とジェネリック不変版 |
| Ch.25 | 下方有向基盤仮説（強・ジェネリック版含む） | $\DDG$ | `\DDG` | `def:ch25_mantle_gmantle_ghod` | Usuba の定理により $\ZFC$ で証明可能 |
| Ch.25 | ジェネリック・マルチバース・ジェネリック基盤 | — | — | `def:ch25_mantle_gmantle_ghod` | 集合強制拡大と基盤掘削で生成される宇宙族 |
| Ch.26 | 強制半順序の自己同型・正規フィルター・対称系 | $\Aut(\Pbb), (\Pbb, \mathcal{G}, \mathcal{F})$ | `\Aut` | `def:ch26_symmetric_system` | 対称拡大を構成するための群作用と正規フィルター |
| Ch.26 | 名前の対称群・遺伝的対称名前 | $\Sym_{\mathcal{G}}(\tau), \mathrm{HS}$ | `\Sym` | `rec:ch26_hs_names` | $\prec_{\mathrm{name}}$ 整礎再帰による対称名前のクラス |
| Ch.26 | 対称拡大・対称基盤・対称マントル | $M(\mathcal{G})$ | — | `def:ch26_symmetric_extension`, `rem:ch26_usuba_symmetric_geology` | $\ZF$ における中間拡大モデルと対称地質学 |
