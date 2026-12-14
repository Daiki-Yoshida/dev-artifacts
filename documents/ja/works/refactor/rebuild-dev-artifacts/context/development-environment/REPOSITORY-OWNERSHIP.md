# ワークスペース構造とリポジトリの所有

- updated_at: 2026-12-14-17-57-01

## SIPMにおけるリポジトリの所有

ゲーム開発プロジェクトはバックエンド・フロントエンドと、その開発環境を保守する。SIPM-ROOTは各変更の責務を保守元のGitリポジトリに割り当て、一つのプロジェクトの入口から各保守元に辿れるようにする。人間だけの開発にも適用する。リポジトリを行き来するAIにとって、その入口は共通の契約と関係するローカル指示への経路を提供する。[SIPMの定義](../../../../../../../canon/dev-methodology/self-inclusive-project-management/SIPM.md)・[SIPM-ROOT](../../../../../../../canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-ROOT.md)

CIでの確認は、統合を担う主体が設定を保守する。その確認を繰り返し実行できる操作としてプロジェクトがどう提供するかは、SIPM内の別の設計課題である。[実行環境の議論](EXECUTION-ENVIRONMENT.md)

## 別々のリポジトリでプロジェクトの入口を共通にする理由

SIPM-ROOTでは管理ルートの下に独立したコンポーネントのチェックアウトを配置する。過去の資料 `管理ルートとコンポーネント_設計紹介.pptx`（2026年10月、スライド2〜11と発表者ノート）では、WebアプリケーションとAPIにまたがるログイン変更を例に必要性を示した。バックエンドのチェックアウトから始めると、まずローカルの指示を目にする。共通のログイン契約、フロントエンドの変更、両者の連携確認を見落とし得る。

この技法は二つの欲求に同時に応える。Git上の所有を分ければ、共通の開発環境やプロジェクトの決定を、各製品のソース・テスト・リリースから独立して保守できる。共通の入口の下にコンポーネントのチェックアウトを置けば、エージェントは共通の目的から始め、影響するリポジトリを特定し、関係するローカル規則を読み、各結果をプロジェクト全体の確認に持ち寄れる。入口はコンテキストを提供して作業を案内する。選択したチェックアウトが実行場所を提供する。保守元のリポジトリに変更とレビューが記録される。

ツールの適用範囲によって置き場所が決まる。コンポーネント間の確認にはプロジェクト側に保守元があり、固有のテストや移行処理はコンポーネントに置く。資料では共通の入口と案内の正確さを維持するコストも説明している（スライド8、12〜15）。ファイル名やコマンドの例は当時の事例である。

## 以前のプロジェクトで実際にまとめていたもの

当初の配布プロジェクトは三つの戦略のコピーを調整していた。各戦略が個別のGitリポジトリで指針を保守し、配布リポジトリが共通スクリプトと自身の指示を保守した。統合後は、一つの変更が複数の戦略に及ぶ場合に保守者が整合した一つの改訂としてレビューできるよう、正本のモジュールを同一リポジトリに集めた。利用先プロジェクトでは引き続き各モジュールを個別に採用・更新できた。履歴の一本化は保守者の整合性への欲求に、採用単位の分離は利用先の選択への欲求に応えた。[当初のプロジェクトの責務](https://github.com/Daiki-Yoshida/dev-artifacts/blob/88ef8685352cb9e5f98f0426a0310861c34975a8/README.md)・[統合の理由と採用の契約](https://github.com/Daiki-Yoshida/dev-artifacts/blob/eeb2363caa5ba4b1fb50ba93d4b8d819ef258c9d/documents/project/REPOSITORY_STRUCTURE.md#module-boundary)

初期のワークスペース指針では、独立した製品の履歴をコンポーネントに、共有の開発や調整をワークスペースに割り当てた。ツールと製品のライフサイクルが同じで、調整のために別の履歴を持つ理由が乏しいときは、一つのリポジトリを使う積極的な理由を示した。最上位の環境配置、アプリのモジュール、文書の構成は、それぞれが目的とする関心事に割り当てた。11月の指針では、物理的な包含、Git上の所有、依存関係、開発の視点を置くプロジェクトも区別した。同じコンポーネントも、単独で開発するときはルートになり得る。[以前の構成](https://github.com/Daiki-Yoshida/dev-artifacts/blob/47e21e1d8750c97cf51f15e7b031457a37637df9/artifacts/development-environment-strategy/WORKSPACE_STRUCTURE.md#1-repository-topology)・[フォルダの責務](https://github.com/Daiki-Yoshida/dev-artifacts/blob/47e21e1d8750c97cf51f15e7b031457a37637df9/artifacts/development-environment-strategy/WORKSPACE_STRUCTURE.md#10-cross-artifact-boundaries)・[後のワークスペース指針](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/project/WORKSPACE.md#development-entry-root)

## SERAに基づく解釈

SCBはその時点のコンテキストで主体が求める全体を起点とする。分割の原則では各責務に独立した意味と内部自由を与え、責務をまとめる積極的な理由を問う。Git履歴やディレクトリは特定の境界を実現する手段である。EICでは実際の管理や変更が引き受けた責務に対応しているかを問う。AJFでは全体の目的を果たすために必要なら部分間の関係も含める。[SCBの起点](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-1)・[SCBの分割と統合](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4)・[EICの管理と依存](../../../../../../../canon/dev-philosophy/eic/PHILOSOPHY.md#environment-independence)・[AJFの部分と全体](../../../../../../../canon/dev-philosophy/ajf/PHILOSOPHY.md#parts-and-whole)
