# copilot-instructions.md — Cross-project (Godot 4.x)

このファイルは複数プロジェクトで再利用可能な、生成AI（Copilot 等）向けの指示テンプレートです。  
対象は Godot 4.x（4.0〜4.6）で、古いスタイルや非推奨パターンの生成を防ぎます。

---

## 目的

- Godot 4.x の正しい書き方を強制する
- 古いAPI・非推奨パターンの生成を防ぐ
- レビュー時に誤りを即検出できるようにする

---

## 要約（最重要）

必ず以下を守ること：

- Godot 4.x スタイルで書く
- 入力は `_unhandled_input` を使う（`_input` は通常用途では使わない）
- UI操作はシグナルで処理する
- ノード参照は `@onready` + `$` / `%`
- シグナルは `.connect()` / `.emit()`
- 非同期は `await`
- シーン生成は `instantiate()`
- 型推論は `:=`
- 命名は `snake_case`、`class_name` は TitleCase

---

## 入力処理（最重要・優先順位）

入力は以下の優先順位で実装すること：

1. UI操作 → シグナル（Button 等）
2. ゲーム入力 → `_unhandled_input`
3. `_input` は特殊用途のみ（通常は使わない）

理由：

- `_input` はUIより先に発火し競合する
- `_unhandled_input` はUI処理後に呼ばれるため安全

---

## 入力処理の補足（重要）

- 押しっぱなし入力（移動など）は `_process` + `Input.is_action_pressed()` を使用してよい
- `_unhandled_input` は「押された瞬間」の処理に使う

例：

```gdscript
func _process(delta: float) -> void:
    if Input.is_action_pressed("move_right"):
        move_right()


⸻

実装例（必須パターン）

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("jump"):
        jump()

func _on_button_pressed() -> void:
    jump()


⸻

詳細ルール（チェックリスト）

1. シグナル関連（最優先）
	•	NG: connect("signal_name", Callable(self, "_func"))
	•	NG: emit_signal("signal_name")
	•	OK: node.signal_name.connect(_func)
	•	OK: signal_name.emit()

⸻

2. Callable の多用を避ける
	•	NG: Callable(self, "_func")
	•	OK: 直接関数参照を渡す

⸻

3. ノード取得
	•	NG: get_node("Path") as Label
	•	OK: @onready var label: Label = $Path
	•	推奨: %UniqueName を使用

⸻

4. 非同期待ち
	•	NG: yield(timer, "timeout")
	•	OK: await timer.timeout

⸻

5. シーン生成
	•	NG: scene.instance()
	•	OK: scene.instantiate()

⸻

6. 入力処理（重要）
	•	NG: _process() 内で入力処理（※押しっぱなし用途を除く）
	•	NG: _input(event) を通常用途で使う
	•	OK: _unhandled_input(event) を使う
	•	OK: UIはシグナルで処理

⸻

7. 型推論
	•	NG: var x = 10
	•	OK: var x := 10

⸻

8. ノード参照のキャッシュ
	•	NG: 毎フレーム $Child
	•	OK: @onready var child: NodeType = $Child

⸻

9. 不要な防御コード
	•	NG: if has_node("Child")
	•	NG: if node and node is Something
	•	原則：静的に存在するノードはチェック不要

⸻

10. API差異（3.x禁止）
	•	NG: yield
	•	NG: instance()
	•	NG: 文字列ベースのシグナル接続

⸻

よくあるミス（重要）
	•	_input を使ってUIと競合する
	•	_process で入力をポーリングする（※押しっぱなし用途を除く）
	•	InputMapを使わずキーコード直書き
	•	古い3.x APIを使う

⸻

Prompt テンプレ

以下をプロンプトの先頭に付与する：

“Write GDScript for Godot 4.x (4.0–4.6). Follow these rules: use @onready with $ or % for node access; use _unhandled_input for gameplay input and UI signals for UI interactions; prefer .connect() and .emit() for signals; use await for async; use instantiate(); use var x :=; avoid _input, yield, instance(), Callable(self, ...), and string-based signal connections.”

⸻

レビューチェックリスト
	•	_input を使っていないか（正当な理由がある場合を除く）
	•	_process で入力処理していないか（押しっぱなし用途を除く）
	•	connect("...") が残っていないか
	•	emit_signal("...") がないか
	•	get_node(...) as を使っていないか
	•	yield / instance() / Callable がないか
	•	@onready でノード参照しているか

⸻

```
