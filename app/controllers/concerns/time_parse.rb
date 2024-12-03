module TimeParse
  extend ActiveSupport::Concern
  def one_word(date, devider="-")
    date.strftime("%Y#{devider}%m#{devider}%d")
  end
end
