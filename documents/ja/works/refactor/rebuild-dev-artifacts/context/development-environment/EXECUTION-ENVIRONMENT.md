# 開発環境の目的と運用

- updated_at: 2026-12-14-17-57-01

創案者は、ワークスペース構造と開発環境の運用をまとめる方法論の名称として「自己包含型プロジェクト管理方法論」（Self-Inclusive Project Management、SIPM、`self-inclusive-project-management`）を選んだ。

## プロジェクトが管理する対象

創案者はプロジェクトが製品開発を管理し、その責務にプロジェクト自身も含めることを望んでいる。ゲーム開発であれば、セーブシステムの変更の実装とテストは管理対象となる開発の一部である。同じプロジェクトが、その変更と検証に用いるリポジトリ構造・環境・操作も定義して保守する。他の人やAIへの引継ぎが容易になることも利点の一つである。

## 配置が表す管理方法

創案者は、ワークスペースへの配置に、その対象をどう保守し利用するかというプロジェクトの意図がすでに表れていると指摘している。たとえば、共有設定の見本は設定を保守するリポジトリに置き、ローカルの秘密情報はプロジェクトで一カ所に集めて保護する。配置がこの二つの異なる責務を表す。SIPM-ROOT・SIPM-LAYOUT・SIPM-SECRETSがこの管理範囲の所有・ファイル配置・保護を扱う。DockerはSIPM内で独立した技法とする候補である。

## 創案者がDockerを選んだ理由

創案者は開発環境の定義も含め、GitHub上のプロジェクトリポジトリを開発対象の正本にしたいと考えている。プロジェクト固有の依存先はDocker環境に置く。ビルド方法と実行方法を定めるファイルをGitで追跡する。開発者は、前回利用したマシンの構成を再現する手間をかけずに、特定の版に対応する定義を取得できる。

## 創案者が決めたいその他の論点

創案者は、プロジェクトでの `AGENTS.md` などのAI向け指示の使い方、`README.md` の形式、Makeと `scripts/` 内の実装の連携方法も定めたいと考えている。CIや環境資源の管理も例に挙がっている。ほかの欲求もあり得る。ファイル形式、責務の分担、これらの操作をSIPMの技法でどう扱うかは未決である。

## プロジェクトが提供する操作に関する議論

創案者は、適用範囲内の操作にプロジェクトが用意した入口をAIが使うことを提案している。必要な操作がなければ、ユーザーの事前承認または個別承認によって入口を作成できる。入口で必要なログも出力できる。以前の指針では、適切な公開操作がない場合にツールを直接使えた。SIPMでのこの規則の適用範囲は未決である。[以前の公開操作の規則](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md#public-commands-are-the-execution-interface)

CIでの署名例では、SIPM-SECRETSは署名を依頼する権限と署名鍵を読み取る権限を分けている。プロジェクトコマンドを提供・承認する共通手順は未決である。単一リポジトリでローカルとCIが共有する確認と、複数リポジトリにまたがる操作の両方で手順を検証する。[SIPM-SECRETSの署名例](../../../../../../../canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-SECRETS.md#署名を依頼する場合の例)

## 以前の配布物での根拠

以前のパックではプロジェクトのランタイムをリポジトリ管理の実行環境に置き、Makeなどの公開インターフェイスで操作を提供し、ローカル開発とCIで同じ最終確認を使っていた。共有できる資源を再利用し、選択した変更可能な資源を起動・検証・停止・後片付けで一貫して識別していた。[以前の実行モデル](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/EXECUTION_MODEL.md)・[コマンドとCI](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md)・[ホストとコンテナの資源](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/HOST_AND_CONTAINER.md)

具体的な出発点となる事例が二つある。一つは、ローカルとCIの両方から管理された環境で `make verify` を実行する事例である。もう一つは、同じWorkの起動と停止で異なるCompose設定を参照した事例である。現行のWorkの指針は、一件のWorkに専用資源が必要となる条件と、終了時の扱いをすでに定めている。資源の利用期間を通じてSIPMがどのように操作を提供するかは、後者の事例から残る論点である。[過去の評価](EARLIER-PRACTICES.md#過去の評価で確認できること)・[現行のWorkの資源規則](../../../../../../../canon/dev-methodology/work/RESOURCES.md)
