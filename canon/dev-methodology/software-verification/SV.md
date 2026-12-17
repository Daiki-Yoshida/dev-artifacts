# ソフトウェア検証方法論

- updated_at: 2026-12-18-03-10-12

**ソフトウェア検証方法論**（Software Verification、仮称 **SV**、英語名 `software-verification`）は、ソフトウェアが引き受けた契約に照らして、検証を設計・実施し、その結果から履行を確認できた範囲を判断する方法論である。AJF「部分の履行と全体の充足」（参照：`dev-philosophy/ajf/PHILOSOPHY.md#部分の履行と全体の充足`）

## 採用条件と採用依存

本方法論と各技法は検討案であり、採用を必須とする条件と依存先は未決である。以下では、ゲームのセーブ形式を変更する例で検証の分担を示す。

## 契約から結果を評価するまで

1. **保証する範囲を特定する。** たとえば「旧形式のデータを読み込める」という契約の対象が第1版と第2版なら、各版で保持する項目や変換後の既定値を仕様から特定する。
2. **何を観測するかを決める。** 旧形式の入力と、読み込んだときに期待する所持品や位置を用意する。SV-TEST技法（参照：`dev-methodology/software-verification/TECHNIQUE-SV-TEST.md`）・SV-FIXTURE技法（参照：`dev-methodology/software-verification/TECHNIQUE-SV-FIXTURE.md`）
3. **変更の影響を確かめる。** 維持する振る舞いを再検証し、型や参照の整合性も確認する。SV-REGRESSION技法（参照：`dev-methodology/software-verification/TECHNIQUE-SV-REGRESSION.md`）・SV-STATIC技法（参照：`dev-methodology/software-verification/TECHNIQUE-SV-STATIC.md`）
4. **結果を評価する。** 対象の版、条件、期待値、観測結果と未確認の範囲を対応付ける。第1版だけで成功し、第2版の入力を取得できなかった場合、確認できた互換性は第1版の実施したケースに限られる。

## 開発基盤と仕事の達成条件

環境を用意して選んだ版で検証を実行できるようにする責務はDIM方法論（参照：`dev-methodology/development-infrastructure-management/DIM.md`）が担う。検証の結果を一件の仕事の達成条件に照らして扱う手順はWork方法論（参照：`dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える`）に従う。
