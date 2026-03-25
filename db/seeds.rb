# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
{
  "胸" => %w[ベンチプレス ダンベルフライ インクラインベンチプレス],
  "背中" => %w[デッドリフト 懸垂 ラットプルダウン],
  "肩" => %w[ショルダープレス サイドレイズ],
  "腕" => %w[バーベルカール トライセプスエクステンション],
  "脚" => %w[スクワット レッグプレス レッグカール],
  "腹" => %w[クランチ レッグレイズ]
}.each do |body_part, names|
  names.each do |name|
    Exercise.find_or_create_by!(name: name) do |e|
      e.body_part = body_part
    end
  end
end
