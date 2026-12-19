# 開発基盤管理方法論

- updated_at: 2026-12-20-06-59-56

**開発基盤管理方法論**（Development Infrastructure Management、仮称 **DIM**、英語名 `development-infrastructure-management`）は、開発主体が必要な活動を行えるように、プロジェクトが提供する環境と、そこで使える操作を一体として構築・維持・運用する方法論である。この環境と操作を提供する仕組みを**開発基盤**と呼ぶ。

プロジェクトが一つの行為を提供すると引き受けたら、利用者はその目的に応じて対象を選び、操作を要求し、結果を確かめられるようにする。内部のサービスの起動順や接続先の組み立ては、基盤を整備する側が引き受ける。EIC「環境を通じた行為の契約と履行」（参照：`dev-philosophy/eic/PHILOSOPHY.md#operations-and-effects`）

環境の構築・運用では、DIM-ENVIRONMENT技法で、何を一つの環境として扱い、何を分離・共有・保持するかを定める。子技法のDIM-CENTERは、開発活動の中心をどこに置き、他の環境にどの操作を委ね、結果をどう利用するかを扱う。もう一つの子技法DIM-DOCKERは、環境管理の手順をDockerの資源と操作に対応付ける。

DIM-PROCEDUREは、開発手順を制定・公布し、入口を集約して内部実装を保守する方法を扱う。その子技法DIM-MAKEはMakeで入口を実現する方法を扱う。

## 採用条件と採用依存

**現時点では、DIM-ENVIRONMENT技法の採用範囲をDIM-DOCKER技法の採用条件に該当するプロジェクトに限る。該当する場合はDIM-ENVIRONMENT技法と子技法のDIM-CENTER・DIM-DOCKERを採用する。** 版と環境定義の対応にはGitとPSM方法論を用いる。ホストに要求する依存や設定変更に基づく判定はDIM-DOCKER技法（参照：`dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md#採用条件と採用依存`）に従う。

**公開手順の初版では、Makeを利用できる環境でDIM-PROCEDURE技法と子技法のDIM-MAKEをともに必須とする。** 入口の利用・整備はDIM-PROCEDUREが定め、Makeを必要とする条件と依存はDIM-MAKE技法（参照：`dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-MAKE.md#採用条件と採用依存`）に置く。

DIM共通の採用条件・採用依存は検討中である。

## 開発主体が利用できるところまでを引き受ける

1. **活動と対象を決める。** たとえばゲームのある版でセーブデータの互換性を検証する。PSMが示す保守元から、組み合わせる実装・環境定義・検証手順を取得する。PSM方法論（参照：`dev-methodology/project-structure-management/PSM.md#プロジェクト構造を定め維持する`）
2. **必要な環境を成立させる。** 検証用の処理とデータを通常の開発用から分け、検証を実行できる状態にする。DIM-ENVIRONMENT技法（参照：`dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md`）
3. **操作と実際の対象を結び付ける。** 検証の入口から、選んだ版の処理が意図したDBに接続することを確認する。自動実行する場合にも、対象の選択と実行結果の意味を保つ。DIM-PROCEDURE技法（参照：`dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md`）
4. **利用者の入口から確かめる。** 新たに取得した作業ツリーで準備から検証までを実行する。通常環境と並行している場合は、検証環境だけを撤収し、通常環境のデータと動作が保たれることも確かめる。環境定義や操作を変更したときも対応を保つ。

検証操作が旧形式のデータを読み込むテストを実際に呼び出すところまでをDIMが扱う。どの旧形式を対象とし、何が保たれれば互換性を確認できるかは、製品の契約に基づいて検証を設計する側が定める。開発テスト・検証方法論（参照：`dev-methodology/development-testing-and-verification/DTV.md`）

## 既存プロジェクトに段階的に導入する例

バックエンドの単体テストとビルドがホストのNode.jsに依存している。今回は、単体テストの入口 `make backend-unit-test` が引き受ける契約を保ちながら、テストの実行環境を移す。

1. 入口から処理を辿り、実行するテスト、Node.jsの版、読み書きするデータ、失敗の伝わり方を確かめる。ビルドと共用している準備処理を特定する。
2. プロジェクトが既にComposeで管理しているサービスで必要な版を使えることを確かめる。テスト用のデータと出力先を分け、単体テストの入口からその環境で処理を実行するように変える。
3. ホストにNode.jsを追加せず、同じ入口から同じテストが実行され、成功も失敗も呼び出し元に伝わることを確かめる。既存のビルドが共用していた処理も使えることを確かめる。

この段階でホストへの依存を解消したのは単体テストである。ビルドに残る依存と次に移す範囲を明らかにする。移行に伴って利用者に約束する呼び出し方・作用範囲・結果を変える場合は、DIM-PROCEDURE技法（参照：`dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md#手順を制定し入口を通じて公布する`）に従う。
