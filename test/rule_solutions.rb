# Reads the solutions written as SOLUTION heredocs in a rules test file.
# It skips an unquoted heredoc with interpolation or a backslash, as Ruby
# changes its text when the test runs.
module RuleSolutions
  HEREDOC = /<<(?<kind>[~-])(?<quote>'?)SOLUTION\k<quote>[^\n]*\n(?<body>.*?)^[ \t]*SOLUTION$/m

  def self.call(path)
    File.read(path).scan(HEREDOC).filter_map do |kind, quote, body|
      next if quote.empty? && body.match?(/#\{|\\/)

      kind == "~" ? unindent(body) : body
    end
  end

  # Removes the common indent, as `<<~` does.
  def self.unindent(body)
    indent = body.lines.reject { |line| line.strip.empty? }.map { |line| line[/\A[ \t]*/].size }.min || 0
    body.lines.map { |line| line.sub(/\A[ \t]{0,#{indent}}/, "") }.join
  end
end
