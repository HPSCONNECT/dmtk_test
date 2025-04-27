# ====[usage]====
# 起動することで、seedsフォルダ配下のrbファイル全てが読み込まれる
# 1. 船社を追加した時
#  CARRIERSの配列に、表示させたい船社名を追加
#  seedsフォルダ内に、小文字でrbファイルを作成
#
# 2. 起動コマンド
#  rails db:seed action=dem
#  rails db:seed action=det
# ====[usage]====

MAX = 999999
CARRIERS = [ "CKLine", "CMACGM", "Cosco",
  "Hapag", "Heunga", "HMM", "IAL",
  "JinJiang", "KMTC", "Maersk",
  "NamSung", "ONE", "OOCL",
  "Pancon", "Sinokor", "Sinotrans",
  "SITC", "SPGS", "TSLine",
  "WanHai", "YangMing"
]

args = {}
ARGV.each do |arg|
  key, value = arg.split('=')
  args[key] = value
end

if args["action"] == "det"
  return pp "demから登録" if Carrier.all.blank?
  items = [ 'free_calc' ]
  CARRIERS.each { |c| items.push(c.downcase) }
  items.each do |item|
    path = Rails.root.join("db/seeds/detentions", item + ".rb")
    if File.exist?(path)
      require path
    else
      pp "skip #{item}"
    end
  end
else
  items = [ 'carrier', 'free_calc' ]
  CARRIERS.each { |c| items.push(c.downcase) }
  items.each do |item|
    path = Rails.root.join("db/seeds", item + ".rb")
    if File.exist?(path)
      require path
    else
      pp "skip #{item}"
    end
  end
end
