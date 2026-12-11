# frozen_string_literal: true

# 모든 글에 자동으로 붙는 안내 박스
# - 상단: front matter의 data_date(수치 기준일), review_date(다시 볼 날짜)
# - 하단: 투자 권유가 아니라는 면책 문구
Jekyll::Hooks.register :posts, :pre_render do |post|
  notes = []
  notes << "이 글의 주가·실적 수치는 **#{post.data['data_date']}** 기준입니다." if post.data['data_date']
  notes << "이 판단을 **#{post.data['review_date']}**에 다시 점검합니다." if post.data['review_date']

  top = notes.empty? ? '' : "> #{notes.join(' ')}\n{: .prompt-info }\n\n"
  bottom = "\n\n<!-- disclaimer -->\n\n> 개인 공부 기록이며 특정 종목의 매수·매도를 권유하지 않습니다. " \
           "투자 판단과 그 결과에 대한 책임은 본인에게 있습니다.\n{: .prompt-warning }\n"

  post.content = top + post.content + bottom
end
