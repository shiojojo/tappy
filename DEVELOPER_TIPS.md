# 開発者向けメモ — 物理移動と衝突 (Godot 4.x)

## 要点

- ノード: キャラには `CharacterBody2D` を使い、必ず子に `CollisionShape2D`（または `CollisionPolygon2D`）で形状を設定する。
- 初期配置と実行時移動の違い: `_ready()` 内の `position += ...` は初期オフセット用。実行時の移動（当たり判定あり）は物理更新で行う。
- 物理更新: 毎フレームは `_physics_process(delta)` を使う。描画フレーム（`_process`）ではなく物理ステップに同期するため。
- `move_and_slide()` の役割: 与えた速度（Godot 3 の場合は引数）／`velocity`（Godot 4 の `CharacterBody2D`）を元に移動し、衝突解決と "スライド" を自動で行う。
- 衝突設定: `collision_layer` / `collision_mask` を正しく設定し、必要なら `Area2D` や衝突検出のシグナルを使う。
- デバッグ: Godot のメニューで "Visible Collision Shapes" を有効にして衝突形状を視覚確認する。

## Godot 4 の推奨パターン（CharacterBody2D）

- 使い方の考え方: `velocity` を更新して `move_and_slide()` を呼ぶ。

```gdscript
extends CharacterBody2D

var speed := 100.0
var gravity := 400.0

func _physics_process(delta: float) -> void:
    # 重力処理
    velocity.y += gravity * delta
    # 横移動
    velocity.x = speed
    # 衝突解決して移動する
    move_and_slide()
```

- 床判定やジャンプの例:

```gdscript
if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
    velocity.y = -jump_force
move_and_slide()
```

## 古い（Godot 3）スタイルとの違い

- Godot 3 の `KinematicBody2D` では `move_and_slide(velocity, up_direction)` のように速度を引数で渡し、戻り値を受け取ることが多かった。
- Godot 4 の `CharacterBody2D` は `velocity` プロパティを使う設計になり、コードが簡潔になる。

## 注意点とチェックリスト

- 初期オフセットに `position +=` を使うのは OK（`_ready()` 内）。だが実行時の当たり判定付き移動には使わない。
- 常に `CollisionShape2D` が正しく設定されているかを確認。
- `collision_layer` / `collision_mask` をチェックして、期待する相手と衝突するようにする。
- 必要なら `move_and_collide()` や `test_move()` で細かい衝突処理を行う。

## 会話まとめとミスしやすいポイント

- move_and_slide の扱い:
  - `CharacterBody2D` では `velocity` を更新して `move_and_slide()` を呼ぶのが標準。直接 `position +=` すると衝突を無視してワープする。
  - Godot 3 の `KinematicBody2D` スタイル（`move_and_slide(velocity)` を引数で渡す／戻り値を受け取る）は混同しやすい。

- `_process` と `_physics_process` の違い:
  - `_process(delta)` は描画フレーム（可変）で呼ばれ、`_physics_process(delta)` は固定間隔（物理ステップ）で呼ばれる。
  - 物理移動や衝突判定は `_physics_process` に書くのが推奨。

- 入力の取りこぼし（特に `just_pressed` 系）:
  - `Input.is_action_pressed("...")` は押しっぱなしを見るので `_physics_process` に書いても安全。
  - `Input.is_action_just_pressed("...")` は "1フレームだけ true" になるため、物理フレーム数が少ないと取りこぼす可能性がある。
  - 対策: `_input(event)` で `jump_requested` のようなフラグを立て、`_physics_process` でフラグを消費する。これで取りこぼしを防げる。

- `ProjectSettings.get_setting("physics/2d/default_gravity")` の扱い:
  - 返り値は Variant だが、設定値は実数なので型注釈で受ける（`var gravity: float = ProjectSettings.get_setting(...)`）か `float(...)` でキャストする。

- 定数・チューニング可能値の命名:
  - 真に不変なら `const NAME := value`（大文字スネーク）。
  - Inspector で調整したいなら `@export var name: type = value`（小文字スネーク）。
  - 一般変数は小文字スネーク。これを守ると混乱が減る。

- ジャンプ処理（関数化するか）:
  - 1〜2行でその場だけ使うなら `if` で十分。
  - サウンド・アニメ・エフェクト・複数呼び出しなどが増えるなら `jump()` に切り出すと保守しやすい。

- Flappy 型の挙動（常に上がる）:
  - 床判定を使わずに `Input` で常に上に押し上げる場合、縦速度の上限や連打対策（短時間に何度も押せない等）を考慮すると挙動が安定する。

- デバッグチェック:
  - エディタの "Visible Collision Shapes" を有効にして形状・位置を確認する。
  - `collision_layer` / `collision_mask` と `Area2D` の設定も合わせてチェックする。

必要ならこの節をプロジェクト固有の手順（InputMap の設定例、推奨の gravity 値、デフォルトのレイヤ割り当て）で拡張します。
