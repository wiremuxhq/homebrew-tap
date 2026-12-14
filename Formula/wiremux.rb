class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.22/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "8261203d09a68882fc4fdb94e2539a053fdad1085100f4b1ca150668872316f1"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.22/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "a076b4c6f92462b0422fe806bbee7961996266b190abc7aef110ded172094abf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.22/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1bc8081db1339cf72a7fc1ac7f6e213b02a20e39cc505a62c0d2156c5f80baca"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.22/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e5532c92143b2c188d98998257060f01a347dd2384bdbde3fad00b99ccc308a"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
