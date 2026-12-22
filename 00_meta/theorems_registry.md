# 定理・公理・補題台帳 (`theorems_registry.md`)

> 各章で証明・導入した全公理・定理・命題・補題・系を依存関係とともに登録する。

| 章 | 種別 | 名称 | ラベル (`\label`) | 前提とする既出ラベル | 証明状況 |
| :--- | :--- | :--- | :--- | :--- | :---: |
| Ch.01 | Definition | 命題変数と命題論理式 | `def:ch01_prop_formula` | — | 定義 |
| Ch.01 | Lemma | 命題論理式の括弧バランス | `lem:ch01_prop_paren` | `def:ch01_prop_formula` | 完全証明済 |
| Ch.01 | Proposition | 命題論理式の一意解読 | `prop:ch01_prop_unique` | `def:ch01_prop_formula`, `lem:ch01_prop_paren` | 完全証明済 |
| Ch.01 | Proposition | 付値の一意拡張 | `prop:ch01_prop_valuation_ext` | `def:ch01_prop_formula`, `prop:ch01_prop_unique` | 完全証明済 |
| Ch.01 | Definition | 付値・恒真式・命題的帰結 | `def:ch01_prop_semantics` | `prop:ch01_prop_valuation_ext` | 定義 |
| Ch.01 | Example | 恒真式の検証 | `ex:ch01_prop_tautology` | `def:ch01_prop_semantics` | 例示済 |
| Ch.01 | Definition | 一階言語 | `def:ch01_language` | — | 定義 |
| Ch.01 | Example | 代表的な一階言語（$\LangSet, \Lang_{\mathrm{grp}}, \Lang_{\mathrm{or}}$） | `ex:ch01_languages` | `def:ch01_language` | 例示済 |
| Ch.01 | Definition | 項 | `def:ch01_term` | `def:ch01_language` | 定義 |
| Ch.01 | Definition | 原子論理式と論理式 | `def:ch01_formula` | `def:ch01_term` | 定義 |
| Ch.01 | Lemma | 項および論理式の括弧バランス | `lem:ch01_paren_balance` | `def:ch01_term`, `def:ch01_formula` | 完全証明済 |
| Ch.01 | Theorem | 一意解読定理 | `thm:ch01_unique_readability` | `def:ch01_term`, `def:ch01_formula`, `lem:ch01_paren_balance` | 完全証明済 |
| Ch.01 | Proposition | 構造帰納法と構造再帰の原理 | `prop:ch01_structural_recursion` | `def:ch01_term`, `def:ch01_formula`, `thm:ch01_unique_readability` | 完全証明済 |
| Ch.01 | Definition | 自由変数と文 | `def:ch01_free_vars` | `prop:ch01_structural_recursion` | 定義 |
| Ch.01 | Definition | 代入と代入可能性 | `def:ch01_substitution` | `def:ch01_free_vars`, `prop:ch01_structural_recursion` | 定義 |
| Ch.01 | Lemma | 空虚な代入の不変性 | `lem:ch01_vacuous_sub` | `def:ch01_free_vars`, `def:ch01_substitution` | 完全証明済 |
| Ch.01 | Definition | $\Lang$-構造 | `def:ch01_structure` | `def:ch01_language` | 定義 |
| Ch.01 | Definition | 変数割り当て・項の解釈・充足関係 | `def:ch01_tarski_satisfaction` | `def:ch01_structure`, `prop:ch01_structural_recursion` | 定義 |
| Ch.01 | Definition | 構造における真・妥当式・論理的帰結 | `def:ch01_semantic_consequence` | `def:ch01_tarski_satisfaction` | 定義 |
| Ch.01 | Lemma | 一致補題 | `lem:ch01_coincidence` | `def:ch01_free_vars`, `def:ch01_tarski_satisfaction` | 完全証明済 |
| Ch.01 | Corollary | 文の真偽の割り当て独立性 | `cor:ch01_sentence_truth` | `def:ch01_free_vars`, `lem:ch01_coincidence` | 完全証明済 |
| Ch.01 | Lemma | 代入補題 | `lem:ch01_substitution` | `def:ch01_substitution`, `lem:ch01_vacuous_sub`, `lem:ch01_coincidence` | 完全証明済 |
| Ch.01 | Definition | ヒルベルト式演繹体系 $\Hilb$ | `def:ch01_hilbert_system` | `def:ch01_formula`, `def:ch01_substitution` | 定義 |
| Ch.01 | Definition | 形式証明と証明可能性 | `def:ch01_proof` | `def:ch01_hilbert_system` | 定義 |
| Ch.01 | Lemma | 同一律の導出 | `lem:ch01_self_implication` | `def:ch01_hilbert_system`, `def:ch01_proof` | 完全証明済 |
| Ch.01 | Theorem | 健全性定理 | `thm:ch01_soundness` | `def:ch01_semantic_consequence`, `lem:ch01_coincidence`, `lem:ch01_substitution`, `def:ch01_proof` | 完全証明済 |
| Ch.01 | Theorem | 演繹定理 | `thm:ch01_deduction` | `def:ch01_proof`, `lem:ch01_self_implication` | 完全証明済 |
| Ch.01 | Proposition | 命題論理の基本演繹規則（三段論法・爆発律・二重否定・背理法） | `prop:ch01_basic_deductions` | `lem:ch01_self_implication`, `thm:ch01_deduction` | 完全証明済 |
| Ch.02 | Definition | 無矛盾性と極大無矛盾集合 | `def:ch02_consistency` | `def:ch01_proof` | 定義 |
| Ch.02 | Lemma | 無矛盾性の基本性質（爆発・有限性・背理法・極大集合の真理表） | `lem:ch02_consistency_equiv` | `def:ch02_consistency`, `prop:ch01_basic_deductions` | 完全証明済 |
| Ch.02 | Definition | 可算言語 | `def:ch02_countable_language` | `def:ch01_language` | 定義 |
| Ch.02 | Lemma | Lindenbaum の補題（可算言語版） | `lem:ch02_lindenbaum` | `def:ch02_countable_language`, `lem:ch02_consistency_equiv` | 完全証明済 |
| Ch.02 | Lemma | 新変数への置換と復元 | `lem:ch02_var_rename_back` | `def:ch01_substitution`, `lem:ch01_vacuous_sub` | 完全証明済 |
| Ch.02 | Lemma | 定数記号の保存拡大と一般化補題 | `lem:ch02_const_generalization` | `def:ch01_proof`, `lem:ch02_var_rename_back` | 完全証明済 |
| Ch.02 | Lemma | Henkin 公理の無矛盾性 | `lem:ch02_henkin_witness_consistent` | `lem:ch02_consistency_equiv`, `lem:ch02_const_generalization`, `prop:ch01_basic_deductions` | 完全証明済 |
| Ch.02 | Definition | Henkin 理論 | `def:ch02_henkin_theory` | `def:ch02_consistency` | 定義 |
| Ch.02 | Lemma | Henkin 拡大補題 | `lem:ch02_henkin_extension` | `lem:ch02_henkin_witness_consistent`, `lem:ch02_lindenbaum` | 完全証明済 |
| Ch.02 | Theorem | Henkin モデルの存在 | `thm:ch02_henkin_model` | `def:ch02_henkin_theory`, `lem:ch02_consistency_equiv`, `lem:ch01_substitution`, `cor:ch01_sentence_truth`, `thm:ch01_deduction`, `prop:ch01_basic_deductions` | 完全証明済 |
| Ch.02 | Theorem | Gödel の完全性定理（可算言語版） | `thm:ch02_completeness` | `thm:ch01_soundness`, `lem:ch02_henkin_extension`, `thm:ch02_henkin_model` | 完全証明済 |
| Ch.02 | Theorem | コンパクト性定理（可算言語版） | `thm:ch02_compactness` | `thm:ch02_completeness`, `lem:ch02_consistency_equiv` | 完全証明済 |
| Ch.02 | Example | コンパクト性定理の応用：算術の非標準モデル | `ex:ch02_nonstandard_arithmetic` | `ex:ch01_languages`, `thm:ch02_compactness` | 例示済 |
| Ch.02 | Definition | 構造の理論・部分構造・初等部分構造・初等埋め込み | `def:ch02_substructure_and_elem` | `def:ch01_structure`, `def:ch01_tarski_satisfaction` | 定義 |
| Ch.02 | Theorem | Tarski--Vaught テスト | `thm:ch02_tarski_vaught` | `def:ch02_substructure_and_elem` | 完全証明済 |
| Ch.02 | Theorem | 下方 Löwenheim--Skolem 定理（可算言語版） | `thm:ch02_downward_ls` | `def:ch02_countable_language`, `lem:ch01_coincidence`, `thm:ch02_tarski_vaught` | 完全証明済 |
| Ch.02 | Definition | 初等図式 | `def:ch02_elem_diagram` | `def:ch02_substructure_and_elem` | 定義 |
| Ch.02 | Lemma | 初等図式と初等埋め込みの特徴づけ | `lem:ch02_diagram_lemma` | `def:ch02_elem_diagram`, `lem:ch01_substitution` | 完全証明済 |
| Ch.02 | Proposition | 真の初等拡大の存在 | `prop:ch02_proper_elem_ext` | `thm:ch02_compactness`, `thm:ch02_completeness`, `lem:ch02_diagram_lemma` | 完全証明済 |
| Ch.02 | Definition | フィルターと超フィルター | `def:ch02_filter_ultrafilter` | — | 定義 |
| Ch.02 | Lemma | 超フィルターの和集合分解性質 | `lem:ch02_ultrafilter_char` | `def:ch02_filter_ultrafilter` | 完全証明済 |
| Ch.02 | Definition | 超積と超冪 | `def:ch02_ultraproduct` | `def:ch02_filter_ultrafilter`, `def:ch01_structure` | 定義 |
| Ch.02 | Lemma | 超積の定義の正当性 | `lem:ch02_ultraproduct_welldef` | `def:ch02_ultraproduct` | 完全証明済 |
| Ch.02 | Theorem | Łoś の超積定理 | `thm:ch02_los` | `def:ch02_ultraproduct`, `lem:ch02_ultraproduct_welldef`, `lem:ch02_ultrafilter_char` | 完全証明済 |
| Ch.02 | Corollary | 超冪への対角初等埋め込み | `cor:ch02_ultrapower_elem_emb` | `thm:ch02_los`, `def:ch02_substructure_and_elem` | 完全証明済 |
| Ch.03 | Definition | 算術の言語・標準モデル・数項 | `def:ch03_lang_ar_numerals` | `def:ch01_language`, `def:ch01_term` | 定義 |
| Ch.03 | Definition | Robinson 算術 $Q$ と Peano 算術 $\PA$ | `def:ch03_robinson_Q_and_PA` | `def:ch03_lang_ar_numerals` | 定義 |
| Ch.03 | Lemma | $Q$ における数項の基本性質 | `lem:ch03_Q_basic_facts` | `def:ch03_robinson_Q_and_PA`, `thm:ch02_completeness` | 完全証明済 |
| Ch.03 | Definition | 原始再帰関数と原始再帰関係 | `def:ch03_prim_rec` | — | 定義 |
| Ch.03 | Definition | $\Delta_0$ 論理式・$\Sigma_1$ 論理式・表現可能性 | `def:ch03_sigma1_representability` | `def:ch03_lang_ar_numerals` | 定義 |
| Ch.03 | Theorem | $Q$ の $\Sigma_1$-完全性 | `thm:ch03_sigma1_completeness` | `lem:ch03_Q_basic_facts`, `def:ch03_sigma1_representability`, `thm:ch02_completeness` | 完全証明済 |
| Ch.03 | Lemma | Gödel の $\beta$ 関数補題 | `lem:ch03_beta_function` | — | 完全証明済 |
| Ch.03 | Theorem | 原始再帰関数の表現可能性定理 | `thm:ch03_prim_rec_representable` | `def:ch03_prim_rec`, `lem:ch03_Q_basic_facts`, `thm:ch03_sigma1_completeness`, `lem:ch03_beta_function` | 完全証明済 |
| Ch.03 | Definition | Gödel 数化 | `def:ch03_godel_numbering` | `def:ch03_lang_ar_numerals`, `def:ch01_proof` | 定義 |
| Ch.03 | Theorem | 対角線補題（固定点定理） | `thm:ch03_diagonal_lemma` | `def:ch03_godel_numbering`, `thm:ch03_prim_rec_representable`, `thm:ch02_completeness` | 完全証明済 |
| Ch.03 | Theorem | Tarski の真理定義不可能性定理 | `thm:ch03_tarski_undefinability` | `thm:ch03_diagonal_lemma`, `thm:ch01_soundness` | 完全証明済 |
| Ch.03 | Definition | 証明述語・無矛盾性文・$\omega$-無矛盾性 | `def:ch03_provability_predicate` | `def:ch03_godel_numbering`, `thm:ch03_prim_rec_representable` | 定義 |
| Ch.03 | Theorem | Gödel の第一不完全性定理（$\omega$-無矛盾版） | `thm:ch03_godel_first` | `def:ch03_provability_predicate`, `thm:ch03_diagonal_lemma`, `prop:ch01_basic_deductions` | 完全証明済 |
| Ch.03 | Theorem | Gödel--Rosser の第一不完全性定理 | `thm:ch03_rosser_first` | `def:ch03_provability_predicate`, `thm:ch03_diagonal_lemma`, `lem:ch03_Q_basic_facts`, `thm:ch02_completeness` | 完全証明済 |
| Ch.03 | Definition | Hilbert--Bernays--Löb の導出条件 | `def:ch03_hbl_conditions` | `def:ch03_provability_predicate` | 定義 |
| Ch.03 | Theorem | Löb の定理 | `thm:ch03_lob` | `def:ch03_hbl_conditions`, `thm:ch03_diagonal_lemma`, `prop:ch01_basic_deductions` | 完全証明済 |
| Ch.03 | Theorem | Gödel の第二不完全性定理 | `thm:ch03_godel_second` | `def:ch03_hbl_conditions`, `thm:ch03_lob`, `prop:ch01_basic_deductions` | 完全証明済 |
| Ch.04 | Axiom | $\ZFC$ の 10 公理（外延・空・対・和・冪・分出・置換・無限・基礎・選択） | `ax:ch04_extensionality` 〜 `ax:ch04_choice` | — | 公理 |
| Ch.04 | Theorem | Russell のパラドックスと普遍集合の非存在 | `thm:ch04_russell` | `ax:ch04_separation` | 完全証明済 |
| Ch.04 | Proposition | 置換公理図式からの分出公理図式の導出 | `prop:ch04_replacement_implies_separation` | `ax:ch04_empty`, `ax:ch04_replacement` | 完全証明済 |
| Ch.04 | Proposition | 基礎の公理の即時帰結（$x \notin x$, 非対称性） | `prop:ch04_foundation_conseq` | `ax:ch04_foundation` | 完全証明済 |
| Ch.04 | Lemma | Kuratowski 順序対の基本特性 | `lem:ch04_kuratowski` | `def:ch04_ordered_pair`, `ax:ch04_extensionality` | 完全証明済 |
| Ch.04 | Proposition | 直積集合・関数空間の集合性 | `prop:ch04_cartesian_product`, `prop:ch04_func_space_exists` | `ax:ch04_powerset`, `ax:ch04_separation` | 完全証明済 |
| Ch.04 | Proposition | 選択公理と選択関数・一般直積の同値性 | `prop:ch04_ac_choice_fn` | `ax:ch04_choice`, `ax:ch04_replacement`, `lem:ch04_kuratowski` | 完全証明済 |
| Ch.04 | Proposition | $\omega$ の一意性と最小性 | `prop:ch04_omega_unique` | `ax:ch04_infinity`, `def:ch04_omega` | 完全証明済 |
| Ch.04 | Theorem | $\omega$ における Peano の公理と推移性・整列性 | `thm:ch04_omega_peano` | `prop:ch04_omega_unique`, `prop:ch04_foundation_conseq` | 完全証明済 |
| Ch.04 | Theorem | $\omega$ 上の再帰定理 | `thm:ch04_omega_recursion` | `thm:ch04_omega_peano`, `ax:ch04_powerset`, `ax:ch04_union` | 完全証明済 |
| Ch.05 | Lemma | 順序数の基本性質（三分律・後者・上限） | `lem:ch05_ordinal_basics` | `def:ch05_ordinal`, `prop:ch04_foundation_conseq` | 完全証明済 |
| Ch.05 | Theorem | Burali-Forti の定理（$\Ord$ は真のクラス） | `thm:ch05_burali_forti` | `lem:ch05_ordinal_basics`, `prop:ch04_foundation_conseq` | 完全証明済 |
| Ch.05 | Theorem | 順序数上の超限帰納法（最小元原理・3 条件版） | `thm:ch05_transfinite_induction_ord` | `lem:ch05_ordinal_basics`, `ax:ch04_separation` | 完全証明済 |
| Ch.05 | Theorem | 順序数上の超限再帰定理 | `thm:ch05_transfinite_recursion` | `thm:ch05_transfinite_induction_ord`, `ax:ch04_replacement` | 完全証明済 |
| Ch.05 | Lemma | 集合的関係における $R$-推移閉包の存在 | `lem:ch05_setlike_closure` | `thm:ch05_transfinite_recursion`, `ax:ch04_replacement` | 完全証明済 |
| Ch.05 | Theorem | 整礎帰納法と整礎再帰定理 | `thm:ch05_wf_recursion` | `def:ch05_wellfounded_setlike`, `lem:ch05_setlike_closure`, `ax:ch04_replacement` | 完全証明済 |
| Ch.05 | Proposition | 順序数算術の基本法則（右単調性・結合律・左分配律・非可換性） | `prop:ch05_ord_arith_laws` | `rec:ch05_ord_add`, `rec:ch05_ord_mul`, `thm:ch05_transfinite_induction_ord` | 完全証明済 |
| Ch.05 | Lemma | 順序数間の順序同型の剛性 | `lem:ch05_ord_rigidity` | `def:ch04_order_iso`, `lem:ch05_ordinal_basics` | 完全証明済 |
| Ch.05 | Theorem | 整列集合の順序型定理 | `thm:ch05_wo_representation` | `rec:ch05_otp`, `thm:ch05_wf_recursion`, `lem:ch05_ord_rigidity` | 完全証明済 |
| Ch.05 | Proposition | 推移閉包の最小性・累積階層 $V_\alpha$ の基本性質 | `prop:ch05_tc_basic`, `prop:ch05_V_alpha_props` | `rec:ch05_tc`, `rec:ch05_V_alpha` | 完全証明済 |
| Ch.05 | Theorem | 基礎の公理と累積階層の特徴づけ（$V = \WF$） | `thm:ch05_foundation_equiv_V` | `rec:ch05_V_alpha`, `rec:ch05_rank`, `thm:ch05_wf_recursion` | 完全証明済 |
| Ch.05 | Theorem | Mostowski 崩壊補題 | `thm:ch05_mostowski` | `def:ch05_extensional_rel`, `rec:ch05_mostowski_collapse`, `thm:ch05_wf_recursion` | 完全証明済 |
| Ch.06 | Theorem | Cantor--Bernstein の定理 | `thm:ch06_cantor_bernstein` | `thm:ch04_omega_recursion` | 完全証明済 |
| Ch.06 | Theorem | Cantor の定理（$A \prec \power(A)$） | `thm:ch06_cantor` | `ax:ch04_separation` | 完全証明済 |
| Ch.06 | Theorem | $\AC$・整列可能定理・Zorn の補題の同値性 | `thm:ch06_ac_equivalents` | `prop:ch04_ac_choice_fn`, `thm:ch05_transfinite_recursion`, `thm:ch05_burali_forti` | 完全証明済 |
| Ch.06 | Proposition | $\AC \implies \DC$ | `prop:ch06_ac_implies_dc` | `def:ch06_dc`, `thm:ch04_omega_recursion` | 完全証明済 |
| Ch.06 | Theorem | Hartogs の補題 | `thm:ch06_hartogs` | `thm:ch05_wo_representation`, `ax:ch04_replacement` | 完全証明済 |
| Ch.06 | Theorem | Hessenberg の定理（$\kappa \times \kappa \approx \kappa$） | `thm:ch06_hessenberg` | `thm:ch05_wo_representation` | 完全証明済 |
| Ch.06 | Corollary | 無限基数の和・積の吸収法則 | `cor:ch06_card_add_mul` | `thm:ch06_hessenberg`, `thm:ch06_cantor_bernstein` | 完全証明済 |
| Ch.06 | Proposition | 基数冪の基本法則 | `prop:ch06_card_exp_laws` | `thm:ch06_hessenberg`, `thm:ch06_cantor_bernstein` | 完全証明済 |
| Ch.06 | Proposition | 共終数の基本性質（$\cf(\cf(\alpha)) = \cf(\alpha)$） | `prop:ch06_cf_properties` | `def:ch06_cofinality`, `thm:ch05_transfinite_recursion` | 完全証明済 |
| Ch.06 | Corollary | 後続基数の正則性（$\cf(\kappa^+) = \kappa^+$） | `cor:ch06_succ_regular` | `prop:ch04_ac_choice_fn`, `cor:ch06_card_add_mul` | 完全証明済 |
| Ch.06 | Theorem | König の定理と帰結（$\cf(2^\kappa) > \kappa$） | `thm:ch06_konig`, `cor:ch06_konig_cor` | `prop:ch04_ac_choice_fn`, `prop:ch06_card_exp_laws` | 完全証明済 |
| Ch.06 | Theorem | Hausdorff の漸化式（$(\kappa^+)^\lambda = \kappa^\lambda \otimes \kappa^+$） | `thm:ch06_hausdorff` | `thm:ch06_cantor`, `cor:ch06_succ_regular`, `prop:ch06_card_exp_laws` | 完全証明済 |
| Ch.07 | Theorem | クラブフィルターの $\kappa$-完備性と対角共通部分閉性 | `thm:ch07_club_filter` | `def:ch07_club_stationary`, `rec:ch07_club_diag_seq` | 完全証明済 |
| Ch.07 | Theorem | Fodor の押し下げ補題 | `thm:ch07_fodor` | `def:ch07_regressive`, `thm:ch07_club_filter` | 完全証明済 |
| Ch.07 | Theorem | Solovay の定常集合分割定理 | `thm:ch07_solovay_splitting` | `thm:ch07_fodor`, `thm:ch07_club_filter`, `lem:ch05_ord_rigidity` | 完全証明済 |
| Ch.07 | Theorem | $\Delta$-システム補題（有限集合版・一般正則基数版） | `thm:ch07_delta_system` | `def:ch07_delta_system`, `thm:ch05_transfinite_recursion` | 完全証明済 |
| Ch.07 | Theorem | 無限 Ramsey の定理（$\omega \to (\omega)^n_k$） | `thm:ch07_ramsey` | `def:ch07_partition_arrow`, `thm:ch04_omega_recursion` | 完全証明済 |
| Ch.07 | Theorem | Erdős--Rado の定理（$(2^\kappa)^+ \to (\kappa^+)^2_\kappa$） | `thm:ch07_erdos_rado` | `cor:ch06_succ_regular`, `thm:ch06_cantor`, `thm:ch05_transfinite_recursion` | 完全証明済 |
| Ch.07 | Theorem | $\omega_1$-Aronszajn 木の存在 | `thm:ch07_aronszajn_exists` | `def:ch07_trees`, `rec:ch07_aronszajn_tree` | 完全証明済 |
| Ch.08 | Proposition | 集合モデルにおける充足関係と相対化の一致 | `prop:ch08_set_model_relativization` | `def:ch01_tarski_satisfaction`, `def:ch08_relativization` | 完全証明済 |
| Ch.08 | Proposition | 推移クラスにおける外延性の公理 | `prop:ch08_trans_extensionality` | `def:ch08_transitive_inner_model`, `ax:ch04_extensionality` | 完全証明済 |
| Ch.08 | Theorem | $\Delta_0, \Sigma_1, \Pi_1$ 論理式の絶対性 | `thm:ch08_delta0_absoluteness` | `def:ch08_levy_hierarchy`, `def:ch08_absoluteness` | 完全証明済 |
| Ch.08 | Lemma | 絶対な演算の合成 | `lem:ch08_abs_composition` | `thm:ch08_delta0_absoluteness` | 完全証明済 |
| Ch.08 | Proposition | $\Delta_0$-定義可能な基本概念の絶対性 | `prop:ch08_delta0_concepts` | `thm:ch08_delta0_absoluteness` | 完全証明済 |
| Ch.08 | Theorem | 超限再帰・整礎性・Mostowski 崩壊・有限性の絶対性 | `thm:ch08_wf_and_recursion_abs` | `thm:ch05_wf_recursion`, `thm:ch08_delta0_absoluteness` | 完全証明済 |
| Ch.08 | Proposition | 冪集合と基数性の半絶対性と非絶対性 | `prop:ch08_non_absoluteness` | `thm:ch08_delta0_absoluteness` | 完全証明済 |
| Ch.08 | Theorem | Lévy--Montague の反映定理 | `thm:ch08_reflection` | `def:ch08_cumulative_class_hierarchy`, `rec:ch08_reflection_seq` | 完全証明済 |
| Ch.08 | Corollary | $\ZF$・$\ZFC$ の有限公理化不可能性 | `cor:ch08_non_finite_axiomatizability` | `thm:ch08_reflection` | 完全証明済 |
| Ch.08 | Corollary | $\ZFC$ の任意の有限部分理論の可算推移モデルの存在 | `cor:ch08_ctm_finite_fragment` | `thm:ch08_reflection`, `thm:ch02_downward_ls`, `thm:ch05_mostowski` | 完全証明済 |
| Ch.08 | Proposition | $H(\theta)$ の集合性と基本性質 | `prop:ch08_H_theta_basics` | `def:ch08_H_theta`, `rec:ch05_rank` | 完全証明済 |
| Ch.08 | Theorem | $H(\theta)$ は $\ZFCm$ の推移モデル | `thm:ch08_H_theta_model_ZFCm` | `prop:ch08_H_theta_basics`, `prop:ch08_trans_extensionality` | 完全証明済 |
| Ch.09 | Proposition | $\Def(X)$ の集合性・基本性質・絶対性 | `prop:ch09_def_basics_and_abs` | `rec:ch09_internal_form`, `rec:ch09_internal_sat`, `thm:ch08_wf_and_recursion_abs` | 完全証明済 |
| Ch.09 | Proposition | $L_\alpha$ の基本性質（推移性・$L_\alpha \subseteq V_\alpha$・$L_\omega = V_\omega$） | `prop:ch09_L_alpha_basics` | `rec:ch09_L_hierarchy`, `prop:ch09_def_basics_and_abs` | 完全証明済 |
| Ch.09 | Theorem | $L$ は $\ZF$ の内部モデル | `thm:ch09_L_models_ZF` | `prop:ch09_L_alpha_basics`, `thm:ch08_reflection` | 完全証明済 |
| Ch.09 | Theorem | $L_\alpha$ の絶対性と $L \Models (V = L)$ | `thm:ch09_L_absoluteness` | `thm:ch09_L_models_ZF`, `thm:ch08_wf_and_recursion_abs` | 完全証明済 |
| Ch.09 | Theorem | $L \Models \AC$ および $L_\alpha$ の濃度（$\lvert L_\alpha\rvert = \lvert\alpha\rvert$） | `thm:ch09_L_models_AC` | `rec:ch09_L_wellorder`, `thm:ch06_ac_equivalents`, `thm:ch06_hessenberg` | 完全証明済 |
| Ch.09 | Lemma | $V = L$ の有限部分理論 $T_L$ と推移モデルの特徴づけ | `lem:ch09_finite_TL` | `thm:ch09_L_absoluteness` | 完全証明済 |
| Ch.09 | Theorem | Gödel の凝縮補題（Condensation Lemma） | `thm:ch09_condensation` | `lem:ch09_finite_TL`, `thm:ch05_mostowski` | 完全証明済 |
| Ch.09 | Theorem | $V = L$ から $\GCH$ の導出（$\power(\kappa) \subseteq L_{\kappa^+}$） | `thm:ch09_L_models_GCH` | `thm:ch09_condensation`, `thm:ch09_L_models_AC`, `thm:ch02_tarski_vaught` | 完全証明済 |
| Ch.09 | Corollary | $\AC$ と $\GCH$ の相対無矛盾性（Gödel 1938） | `cor:ch09_rel_con_ac_gch` | `thm:ch09_L_models_ZF`, `thm:ch09_L_models_AC`, `thm:ch09_L_models_GCH` | 完全証明済 |
| Ch.09 | Theorem | $V = L \implies \diamondsuit$（Jensen） | `thm:ch09_L_models_diamond` | `def:ch09_diamond`, `rec:ch09_diamond_seq`, `thm:ch09_condensation` | 完全証明済 |
| Ch.09 | Theorem | $\diamondsuit$ から $\omega_1$-Suslin 木の存在（Jensen） | `thm:ch09_diamond_implies_suslin` | `def:ch09_diamond`, `rec:ch09_suslin_tree`, `def:ch07_trees` | 完全証明済 |
| Ch.09 | Proposition | $L[A]$ と $L(A)$ の基本性質 | `prop:ch09_rel_L_basics` | `rec:ch09_rel_L`, `thm:ch09_L_models_ZF` | 完全証明済 |
| Ch.10 | Proposition | メタ定義可能性の $\OD$ への包含 | `prop:ch10_OD_reflection_equiv` | `def:ch10_OD_HOD`, `thm:ch08_reflection` | 完全証明済 |
| Ch.10 | Lemma | $\OD$ の標準整列順序 $<_{\OD}$ と切片の $\HOD$ 帰属 | `lem:ch10_OD_wellorder` | `def:ch10_OD_HOD`, `prop:ch10_OD_reflection_equiv` | 完全証明済 |
| Ch.10 | Theorem | Myhill--Scott の定理（$\HOD \Models \ZFC$, $L \subseteq \HOD \subseteq V$） | `thm:ch10_HOD_models_ZFC` | `lem:ch10_OD_wellorder`, `thm:ch09_L_absoluteness`, `thm:ch06_ac_equivalents` | 完全証明済 |
| Ch.10 | Proposition | 基礎的関数の基本閉包性質と $\Delta_0$-分出 | `prop:ch10_rud_basics` | `def:ch10_rudimentary`, `thm:ch08_delta0_absoluteness` | 完全証明済 |
| Ch.10 | Proposition | $J_\alpha$-階層の基本性質と $L$ との一致 | `prop:ch10_J_hierarchy_basics` | `rec:ch10_J_hierarchy`, `prop:ch10_rud_basics` | 完全証明済 |
| Ch.10 | Theorem | $J_\alpha$ の $\Sigma_1$-一様化定理 | `thm:ch10_sigma1_uniformization` | `def:ch10_projectum`, `prop:ch10_J_hierarchy_basics` | 完全証明済 |
| Ch.10 | Lemma | $I$ の元における $L_\lambda \elem L$ | `lem:ch10_silver_elem_chain` | `def:ch10_zero_sharp` | 完全証明済 |
| Ch.10 | Theorem | $\zeroSharp$ の存在から非自明初等埋め込み $j \colon L \to L$ と $V \neq L$ | `thm:ch10_zero_sharp_embedding` | `lem:ch10_silver_elem_chain`, `thm:ch03_tarski_undefinability` | 完全証明済 |
| Ch.11 | Lemma | Rasiowa--Sikorski の補題（可算推移モデル上のジェネリックフィルターの存在） | `lem:ch11_rasiowa_sikorski` | `def:ch11_forcing_poset` | 完全証明済 |
| Ch.11 | Lemma | 非原子強制半順序における $G \notin M$ | `lem:ch11_generic_not_in_M` | `def:ch11_forcing_poset` | 完全証明済 |
| Ch.11 | Proposition | 強制拡大 $M[G]$ の基本性質（推移性・$M \subseteq M[G]$・$G \in M[G]$・順序数保存・最小性） | `prop:ch11_MG_basics` | `rec:ch11_val`, `rec:ch11_check_names` | 完全証明済 |
| Ch.11 | Lemma | 構文論的強制関係の基本性質（拡張保存・稠密性原理・否定と連言） | `lem:ch11_forcing_basic_props` | `def:ch11_syntactic_forcing` | 完全証明済 |
| Ch.11 | Theorem | 強制法の基本定理（定義可能性補題・真理補題） | `thm:ch11_fundamental_forcing` | `rec:ch11_atomic_forcing`, `def:ch11_syntactic_forcing`, `lem:ch11_forcing_basic_props` | 完全証明済 |
| Ch.11 | Corollary | 構文論的強制と意味論的強制の同値性 | `cor:ch11_semantic_equiv` | `thm:ch11_fundamental_forcing`, `lem:ch11_rasiowa_sikorski` | 完全証明済 |
| Ch.11 | Lemma | 極大原理（Maximal Principle） | `lem:ch11_max_principle` | `thm:ch11_fundamental_forcing`, `thm:ch06_ac_equivalents` | 完全証明済 |
| Ch.11 | Theorem | 強制拡大における $\ZFC$ の成立（$M[G] \Models \ZFC$） | `thm:ch11_MG_models_ZFC` | `thm:ch11_fundamental_forcing`, `prop:ch11_MG_basics` | 完全証明済 |
| Ch.11 | Theorem | 強制法による相対無矛盾性証明のメタ数学的枠組み | `thm:ch11_rel_con_forcing` | `thm:ch11_MG_models_ZFC`, `cor:ch08_ctm_finite_fragment`, `thm:ch01_soundness` | 完全証明済 |
| Ch.12 | Lemma | $\kappa$-c.c. による値域の被覆 | `lem:ch12_cc_possibilities` | `def:ch12_antichain_cc`, `thm:ch11_fundamental_forcing` | 完全証明済 |
| Ch.12 | Theorem | $\kappa$-c.c. による $\ge \kappa$ の共終数・基数保存（特に c.c.c. による全基数保存） | `thm:ch12_cc_preserves_cardinals` | `lem:ch12_cc_possibilities`, `cor:ch06_card_add_mul`, `cor:ch06_succ_regular` | 完全証明済 |
| Ch.12 | Theorem | $\kappa$-閉強制による $<\kappa$ 列の非追加 | `thm:ch12_closed_no_new_seq` | `def:ch12_kappa_closed`, `thm:ch05_transfinite_recursion` | 完全証明済 |
| Ch.12 | Corollary | $\kappa$-閉強制による $\le \kappa$ の共終数・基数・べき集合の保存 | `cor:ch12_closed_preserves_cardinals` | `thm:ch12_closed_no_new_seq` | 完全証明済 |
| Ch.12 | Lemma | よい名前の存在 | `lem:ch12_nice_name_exists` | `def:ch12_nice_name`, `thm:ch06_ac_equivalents` | 完全証明済 |
| Ch.12 | Proposition | よい名前による基数べきの上界評価 | `prop:ch12_counting_nice_names` | `lem:ch12_nice_name_exists` | 完全証明済 |
| Ch.12 | Lemma | $\Fn(I, J, \kappa)$ の $\kappa$-閉性と $\Delta$-システム補題による鎖条件 | `lem:ch12_fn_cc_and_closed` | `def:ch12_cohen_general`, `thm:ch07_delta_system` | 完全証明済 |
| Ch.12 | Theorem | Cohen の定理（$\neg\CH$ および $2^{\aleph_0} = \aleph_2$ の相対無矛盾性） | `thm:ch12_cohen_neg_CH` | `lem:ch12_fn_cc_and_closed`, `thm:ch12_cc_preserves_cardinals`, `prop:ch12_counting_nice_names`, `cor:ch09_rel_con_ac_gch` | 完全証明済 |
| Ch.12 | Theorem | $\omega_1$-閉強制による $\CH$ の強制 | `thm:ch12_forcing_CH` | `lem:ch12_fn_cc_and_closed`, `cor:ch12_closed_preserves_cardinals` | 完全証明済 |
| Ch.12 | Proposition | $\MA(\kappa)$ の基本性質（$\MA(\aleph_0)$、$\CH \implies \MA$、$\MA(\kappa) \implies \kappa < 2^{\aleph_0}$） | `prop:ch12_MA_basics` | `def:ch12_MA`, `lem:ch11_rasiowa_sikorski` | 完全証明済 |
| Ch.12 | Theorem | $\MA(\omega_1)$ から Suslin 仮説（$\omega_1$-Suslin 木の非存在）の導出 | `thm:ch12_MA_implies_SH` | `def:ch12_MA`, `def:ch07_trees` | 完全証明済 |
| Ch.13 | Lemma | 積補題（Product Lemma：相互ジェネリック性と $M[G_1 \times G_2] = M[G_1][G_2]$） | `lem:ch13_product_lemma` | `def:ch13_product_poset`, `thm:ch11_fundamental_forcing`, `prop:ch11_MG_basics` | 完全証明済 |
| Ch.13 | Proposition | $\kappa$-分配性による $<\kappa$ 列の非追加 | `prop:ch13_distributive_no_new_seq` | `def:ch13_kappa_distributive`, `thm:ch11_fundamental_forcing` | 完全証明済 |
| Ch.13 | Lemma | Easton の補題（$\kappa$-c.c. $\times$ $\kappa$-閉における $\kappa$-分配性保存） | `lem:ch13_easton_lemma` | `prop:ch13_distributive_no_new_seq`, `thm:ch05_transfinite_recursion` | 完全証明済 |
| Ch.13 | Theorem | Easton の定理（集合強制版：正則基数上の連続体関数の完全制御） | `thm:ch13_easton_theorem` | `def:ch13_easton_function_and_poset`, `lem:ch13_product_lemma`, `lem:ch13_easton_lemma`, `prop:ch12_counting_nice_names` | 完全証明済 |
| Ch.13 | Theorem | Lévy 崩壊 $\Col(\kappa, <\lambda)$ の基本性質（$\kappa$-閉、$\lambda$-c.c.、$\lambda = \kappa^+$） | `thm:ch13_levy_collapse_properties` | `def:ch13_levy_collapse`, `thm:ch07_delta_system`, `thm:ch12_cc_preserves_cardinals`, `cor:ch12_closed_preserves_cardinals` | 完全証明済 |
| Ch.14 | Lemma | 2段階反復補題（$M[G * H] = M[G][H]$） | `lem:ch14_two_step_lemma` | `def:ch14_two_step`, `thm:ch11_fundamental_forcing` | 完全証明済 |
| Ch.14 | Theorem | 商強制定理（Quotient Lemma） | `thm:ch14_quotient_lemma` | `def:ch14_complete_embedding_quotient`, `lem:ch14_two_step_lemma` | 完全証明済 |
| Ch.14 | Proposition | 反復強制列の分解性質 | `prop:ch14_iteration_factoring` | `rec:ch14_fs_cs_iteration`, `thm:ch14_quotient_lemma` | 完全証明済 |
| Ch.14 | Lemma | 2段階反復における c.c.c. 保存 | `lem:ch14_two_step_ccc` | `lem:ch14_two_step_lemma`, `def:ch12_antichain_cc` | 完全証明済 |
| Ch.14 | Theorem | FS 反復における c.c.c. 保存定理 | `thm:ch14_fs_preserves_ccc` | `rec:ch14_fs_cs_iteration`, `lem:ch14_two_step_ccc`, `thm:ch07_delta_system` | 完全証明済 |
| Ch.14 | Theorem | Solovay--Tennenbaum の定理（$\MA + \neg\CH$ の相対無矛盾性） | `thm:ch14_solovay_tennenbaum` | `thm:ch14_fs_preserves_ccc`, `lem:ch14_MA_reduction` | 完全証明済 |
| Ch.14 | Theorem | CS 反復における $\omega_1$-閉性保存定理 | `thm:ch14_cs_preserves_omega1_closed` | `rec:ch14_fs_cs_iteration`, `def:ch12_kappa_closed` | 完全証明済 |
| Ch.15 | Proposition | $(M, \Pbb)$-ジェネリック条件の同値特徴づけ | `prop:ch15_generic_cond_equiv` | `def:ch15_M_generic_and_proper` | 完全証明済 |
| Ch.15 | Proposition | c.c.c.・$\omega_1$-閉強制の固有性と $\omega_1$・定常集合保存 | `prop:ch15_ccc_closed_proper` | `def:ch15_M_generic_and_proper`, `thm:ch12_cc_preserves_cardinals` | 完全証明済 |
| Ch.15 | Theorem | 固有性と $\Pkappa{\omega_1}{\lambda}$ 定常集合保存の同値性 | `thm:ch15_proper_iff_stationary` | `def:ch15_pomega1_club_stat`, `prop:ch15_generic_cond_equiv` | 完全証明済 |
| Ch.15 | Lemma | 2段階反復における固有性保存 | `lem:ch15_two_step_proper` | `def:ch15_M_generic_and_proper`, `lem:ch14_two_step_lemma` | 完全証明済 |
| Ch.15 | Theorem | Shelah の固有性保存定理（CS 反復） | `thm:ch15_shelah_proper_preservation` | `rec:ch15_cs_fusion_seq`, `lem:ch15_two_step_proper` | 完全証明済 |
| Ch.15 | Proposition | 半固有強制法の基本性質（固有 $\implies$ 半固有 $\implies$ $\omega_1$ 定常集合保存） | `prop:ch15_semiproper_basics` | `def:ch15_semiproper` | 完全証明済 |
| Ch.15 | Lemma | 2段階反復における半固有性保存 | `lem:ch15_two_step_semiproper` | `def:ch15_semiproper`, `lem:ch14_two_step_lemma` | 完全証明済 |
| Ch.16 | Proposition | 強固有強制法は固有である | `prop:ch16_strongly_proper_implies_proper` | `def:ch16_strongly_proper`, `prop:ch15_generic_cond_equiv` | 完全証明済 |
| Ch.16 | Theorem | Todorcevic 側条件強制の強固有性 | `thm:ch16_todorcevic_strong_properness` | `def:ch16_todorcevic_sc`, `def:ch16_strongly_proper` | 完全証明済 |
| Ch.16 | Theorem | Neeman 2型側条件強制の強固有性（可算・推移モデル双方） | `thm:ch16_neeman_strong_properness` | `def:ch16_neeman_poset`, `def:ch16_strongly_proper` | 完全証明済 |
| Ch.16 | Proposition | Krueger 十分集合の両立・融合補題 | `prop:ch16_adequate_amalgamation` | `def:ch16_adequate_sets` | 完全証明済 |
| Ch.17 | Proposition | 非単項 $\kappa$-完備正規超フィルターの基本性質（強極限性・押し下げ・クラブ包含） | `prop:ch17_normal_uf_basics` | `def:ch17_normal_ultrafilter`, `lem:ch02_ultrafilter_char` | 完全証明済 |
| Ch.17 | Lemma | Rowbottom の分割補題（均質集合の存在） | `lem:ch17_rowbottom_partition` | `def:ch17_normal_ultrafilter`, `def:ch07_partition_arrow` | 完全証明済 |
| Ch.17 | Proposition | $\Pbb_U$ の $\kappa^+$-c.c. と直接拡張 $\le^*$ の $\kappa$-閉性 | `prop:ch17_prikry_chain_and_direct` | `def:ch17_prikry_forcing`, `cor:ch06_card_add_mul` | 完全証明済 |
| Ch.17 | Theorem | Prikry の補題（直接拡張による文の決定） | `thm:ch17_prikry_lemma` | `lem:ch17_rowbottom_partition`, `def:ch17_prikry_forcing`, `lem:ch11_forcing_basic_props` | 完全証明済 |
| Ch.17 | Theorem | Prikry 強制による有界部分集合非追加・全基数保存・$\cf(\kappa)=\omega$ | `thm:ch17_prikry_cardinals` | `thm:ch17_prikry_lemma`, `prop:ch17_prikry_chain_and_direct`, `thm:ch12_cc_preserves_cardinals` | 完全証明済 |
| Ch.17 | Theorem | Mathias の特徴づけ定理（Prikry ジェネリック列の必要十分条件） | `thm:ch17_mathias_char` | `lem:ch17_rowbottom_partition`, `thm:ch17_prikry_cardinals` | 完全証明済 |
| Ch.18 | Proposition | 強制法公理の階層（$\MMpp \implies \MM \implies \SPFA \implies \PFA \implies \MA(\omega_1)$） | `prop:ch18_hierarchy` | `def:ch18_forcing_axioms`, `prop:ch15_semiproper_basics`, `prop:ch15_ccc_closed_proper` | 完全証明済 |
| Ch.18 | Theorem | $\MM$ の最大性定理（Foreman--Magidor--Shelah） | `thm:ch18_MM_maximality` | `def:ch18_forcing_axioms`, `lem:ch11_max_principle` | 完全証明済 |
| Ch.18 | Theorem | $\MA(\omega_1)$（特に $\PFA$）からの $\mathfrak{b} \ge \aleph_2$ | `thm:ch18_MA_implies_b_ge_omega2` | `def:ch18_bounding_number`, `def:ch12_MA` | 完全証明済 |
| Ch.18 | Theorem | $\MM$ からの $\omega_2 \cap \mathrm{cof}(\omega)$ 上の定常集合反映定理 | `thm:ch18_MM_stationary_reflection` | `rec:ch18_stationary_reflection_chain`, `def:ch18_forcing_axioms` | 完全証明済 |
| Ch.19 | Theorem | 到達不能基数と $V_\kappa \Models \ZFC$（および $\ZFC$ での存在証明不可能性） | `thm:ch19_V_kappa_models_ZFC` | `def:ch19_inaccessible_mahlo`, `thm:ch03_godel_second` | 完全証明済 |
| Ch.19 | Theorem | 弱コンパクト性の同値特徴づけ（木性質 $\iff \kappa \to (\kappa)^2_2$） | `thm:ch19_wc_ramsey_equiv` | `def:ch19_weakly_compact`, `def:ch07_partition_arrow` | 完全証明済 |
| Ch.19 | Proposition | 可測基数は強到達不能かつ弱コンパクト | `prop:ch19_measurable_wc` | `def:ch19_measurable`, `thm:ch19_wc_ramsey_equiv` | 完全証明済 |
| Ch.19 | Theorem | 可測基数と初等埋め込み $\jmap$ の同値性および ${}^\kappa M \subseteq M$ | `thm:ch19_measurable_iff_embedding` | `def:ch19_class_ultrapower`, `thm:ch02_los`, `thm:ch05_mostowski` | 完全証明済 |
| Ch.19 | Corollary | 可測基数上の正規測度の存在 | `cor:ch19_normal_measure_exists` | `thm:ch19_measurable_iff_embedding` | 完全証明済 |
| Ch.19 | Theorem | Scott の定理（可測基数の存在 $\implies V \neq L$） | `thm:ch19_scott_V_neq_L` | `thm:ch19_measurable_iff_embedding`, `thm:ch09_L_absoluteness` | 完全証明済 |
| Ch.20 | Proposition | Woodin 基数の強到達不能性と可測基数極限性 | `prop:ch20_woodin_inaccessible` | `def:ch20_strong_woodin`, `thm:ch19_measurable_iff_embedding` | 完全証明済 |
| Ch.20 | Theorem | 超コンパクト性の $\Pkappa{\kappa}{\lambda}$ 正規細超フィルターによる特徴づけ | `thm:ch20_supercompact_equiv` | `def:ch20_supercompact_strongly_compact`, `thm:ch19_measurable_iff_embedding` | 完全証明済 |
| Ch.20 | Proposition | 超コンパクト・強コンパクト・強・可測基数の階層 | `prop:ch20_hierarchy` | `thm:ch20_supercompact_equiv`, `def:ch20_strong_woodin` | 完全証明済 |
| Ch.20 | Theorem | Laver 関数の存在定理（Laver, 1978） | `thm:ch20_laver_function` | `rec:ch20_laver_function`, `thm:ch20_supercompact_equiv` | 完全証明済 |
| Ch.21 | Theorem | 拡張可能基数は超コンパクト基数である | `thm:ch21_extendible_implies_supercompact` | `def:ch21_extendible_vopenka_huge`, `thm:ch20_supercompact_equiv` | 完全証明済 |
| Ch.21 | Theorem | 階数から階数への公理の階層（$I_0 \implies I_1 \implies I_2 \implies I_3$） | `thm:ch21_I_hierarchy` | `def:ch21_rank_into_rank`, `rec:ch21_critical_sequence`, `thm:ch05_mostowski` | 完全証明済 |
| Ch.21 | Theorem | Kunen の不整合定理（$\ZFC$ で非自明 $j \colon V \to V$ は存在しない） | `thm:ch21_kunen_inconsistency` | `rec:ch21_critical_sequence`, `thm:ch07_solovay_splitting` | 完全証明済 |
| Ch.22 | Theorem | Mitchell 順序の整礎性（$U \triangleleft W \implies j_U(\kappa) < j_W(\kappa)$） | `thm:ch22_mitchell_wf` | `def:ch22_UA_and_orders`, `thm:ch19_measurable_iff_embedding` | 完全証明済 |
| Ch.22 | Theorem | $\UA$ 下での Mitchell 順序の整列線形性（Goldberg） | `thm:ch22_UA_mitchell_linear` | `def:ch22_UA_and_orders`, `thm:ch22_mitchell_wf` | 完全証明済 |
| Ch.23 | Theorem | Silver の持ち上げ判定基準（$j$ の持ち上げ存在 $\iff j''G \subseteq H$） | `thm:ch23_silver_lifting` | `def:ch23_lifting_and_master`, `thm:ch11_fundamental_forcing`, `rec:ch11_val` | 完全証明済 |
| Ch.23 | Corollary | 小強制法（$\lvert\Pbb\rvert<\kappa$）による初等埋め込みと ${}^\lambda M \subseteq M$ の保存 | `cor:ch23_small_forcing_preservation` | `thm:ch23_silver_lifting`, `thm:ch19_measurable_iff_embedding` | 完全証明済 |
| Ch.23 | Theorem | Laver の不滅性定理（超コンパクト基数の $\kappa$-有向閉強制に対する不滅性） | `thm:ch23_laver_indestructibility` | `rec:ch23_laver_prep`, `thm:ch20_laver_function`, `thm:ch23_silver_lifting`, `thm:ch20_supercompact_equiv` | 完全証明済 |
| Ch.23 | Theorem | 超コンパクト基数からの $\PFA$ の相対無矛盾性（Baumgartner） | `thm:ch23_con_pfa` | `rec:ch23_pfa_iteration`, `thm:ch15_shelah_proper_preservation`, `thm:ch20_laver_function`, `thm:ch23_silver_lifting` | 完全証明済 |
| Ch.23 | Theorem | 超コンパクト基数からの $\neg\mathrm{SCH}$ の相対無矛盾性（Silver--Prikry 結合法） | `thm:ch23_con_neg_sch` | `thm:ch23_laver_indestructibility`, `lem:ch12_fn_cc_and_closed`, `thm:ch17_prikry_cardinals` | 完全証明済 |
| Ch.23 | Proposition | 宝くじ和 $\bigoplus \mathcal{A}$ の基本性質（ジェネリック一致と $\kappa$-有向閉性保存） | `prop:ch23_lottery_sum_basics` | `def:ch23_lottery_and_gap` | 完全証明済 |
| Ch.24 | Proposition | 小強制拡大における $\delta$-被覆性質と $\delta$-近似性質 | `prop:ch24_small_forcing_approx_covering` | `def:ch24_ground_approx_covering`, `thm:ch12_cc_preserves_cardinals`, `thm:ch11_fundamental_forcing` | 完全証明済 |
| Ch.24 | Theorem | Hamkins の一意性補題（$\delta$-被覆・$\delta$-近似・$\power(\delta)$ による一意決定） | `thm:ch24_hamkins_uniqueness` | `def:ch24_zfc_delta`, `thm:ch05_transfinite_recursion`, `thm:ch08_wf_and_recursion_abs` | 完全証明済 |
| Ch.24 | Theorem | Laver--Woodin の基盤モデル定義可能性定理と一様族 $\{W_r \mid r \in V\}$ | `thm:ch24_laver_woodin_gmd` | `prop:ch24_small_forcing_approx_covering`, `thm:ch24_hamkins_uniqueness`, `prop:ch08_set_model_relativization` | 完全証明済 |
| Ch.25 | Lemma | 内部モデル族の共通部分が $\ZF$ / $\ZFC$ モデルとなる条件（降鎖版含む） | `lem:ch25_intersection_inner_model` | `thm:ch08_wf_and_recursion_abs`, `def:ch10_rudimentary`, `thm:ch06_ac_equivalents` | 完全証明済 |
| Ch.25 | Theorem | $\DDG$・強 $\DDG$・ジェネリック $\DDG$ とマントル $\Mantle$ の構造 | `thm:ch25_ddg_mantle_zfc` | `def:ch25_mantle_gmantle_ghod`, `lem:ch25_intersection_inner_model`, `lem:ch14_two_step_lemma` | 完全証明済 |
| Ch.25 | Theorem | $\gMantle$ と $\gHOD$ の強制不変性・階層（$\gHOD \subseteq \gMantle \subseteq \Mantle$） | `thm:ch25_gmantle_ghod_invariance` | `def:ch25_mantle_gmantle_ghod`, `lem:ch25_intersection_inner_model`, `lem:ch13_product_lemma`, `thm:ch10_HOD_models_ZFC` | 完全証明済 |
| Ch.26 | Lemma | 対称性補題（Symmetry Lemma：自己同型による強制関係と $\forces^{\mathrm{HS}}$ の不変性） | `lem:ch26_symmetry_lemma` | `def:ch26_symmetric_system`, `rec:ch11_atomic_forcing`, `def:ch11_syntactic_forcing` | 完全証明済 |
| Ch.26 | Theorem | 対称拡大の $\ZF$ 定理（$M \subseteq M(\mathcal{G}) \subseteq M[G]$ かつ $M(\mathcal{G}) \Models \ZF$） | `thm:ch26_symmetric_models_zf` | `rec:ch26_hs_names`, `def:ch26_symmetric_extension`, `lem:ch26_symmetry_lemma`, `thm:ch11_fundamental_forcing` | 完全証明済 |
| Ch.26 | Theorem | Cohen の第一モデル（$\Con(\ZF) \implies \Con(\ZF + \neg\AC)$） | `thm:ch26_cohen_first_model` | `thm:ch26_symmetric_models_zf`, `lem:ch26_symmetry_lemma`, `def:ch12_cohen_general`, `cor:ch09_rel_con_ac_gch` | 完全証明済 |
