# frozen_string_literal: true

# 모든 글 하단에 투자 권유가 아니라는 면책 문구를 자동으로 붙인다.
Jekyll::Hooks.register :posts, :pre_render do |post|
  post.content += "\n\n<!-- disclaimer -->\n\n" \
                  "> 개인 공부 기록이며 특정 종목의 매수·매도를 권유하지 않습니다. " \
                  "투자 판단과 그 결과에 대한 책임은 본인에게 있습니다.\n{: .prompt-warning }\n"
end
