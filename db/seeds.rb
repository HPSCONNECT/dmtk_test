# ====[usage]====
# 起動することで、seedsフォルダ配下のrbファイル全てが読み込まれる
# 1. 船社を追加した時
#  CARRIERSの配列に、表示させたい船社名を追加
#  seedsフォルダ内に、小文字でrbファイルを作成
#
# 2. 起動コマンド
#  rails db:seed
# 3. 例外
#  Hascoは、多くのCarrierを含むため、混乱するので除外
# ====[usage]====
CARRIERS = ["Cosco", "JinJiang", "ONE", "WanHai", "Sinotrans", "SITC", "YangMing"]
MAX = 999999
items = ['carrier','free_calc']

CARRIERS.each do |c|
  items.push(c.downcase)
end

items.each do |i|
  path = Rails.root.join("db/seeds", i + ".rb")
  if File.exist?(path)
    require path
  end
end
