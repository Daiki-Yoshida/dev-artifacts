# 仕事の識別と記録

- updated_at: 2026-12-06-14-29-20

## Work

主体がある目的のために引き受け、達成条件を定めて開始から終了まで管理する一件の仕事。ゲーム本体と物理エンジンの両方を直す場合も、同じ目的と達成条件を引き受けた一件として扱える。[Workの定義](../IDENTITY.md)

## Work Identity

一件のWorkで引き受ける責務の範囲を表す名前。担当者やリポジトリが替わっても、変更・文書・資源を同じ仕事に結び付ける。[Work Identityの制定](../IDENTITY.md)

## Work Issue

一件のWorkを立てるときに新設する専用のGitHub Issue。タイトルの接頭辞は `[WorkIssue]`。不具合の報告から修正を引き受けた場合、元の報告Issueと修正のWork Issueは別々に参照できる。[仕事の入口を用意する](../LIFECYCLE.md#仕事の入口を用意する)

## Workドキュメント

管理用リポジトリで一件のWorkの現在地・固有の知識・原記録を管理する文書群。Work Issueからその索引を開ける。[Workドキュメントの構成](../DOCUMENTS.md#workドキュメントに書くこと)

## Work Records

Workドキュメントの `records/` に、AODのRECORDS技法で保全するそのWorkの原記録。たとえば、テストの出力を当時の形で収録したものがWork Recordsに当たる。担当者が現在地を伝えるためにまとめた検証結果は `STATE.md` に書く。[Work Recordsの保存](../DOCUMENTS.md#work-recordsに原記録を保存する)
