class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.1/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "86e4921ca41e8a0a834d339e5a227cc877263de03e1b64a829da830fc676fb3a"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.1/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "cf21bf9c91aee7bf9411d231a35ef7c0df9cf9fa82bfcd7668cd79b3332df137"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.1/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d271d74c2d29bdaacd83b477dc190e1995188c5cfe7cb0a44a329823a23348a"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.1/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a039f45aab12553f4238b0188c2018362071191c918e63b91baf661d47f8acba"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
