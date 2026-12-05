class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.18/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "ab1a500f223d285c6727e0a444aaa331e70022890bd7f3af2ed2ae2ba8a35f16"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.18/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "4866b645c387636dc9058ad50f91e001df7dce6a674a93499844d8f679894186"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.18/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "05fa162100e1277f8b6756ede86d223697ae3a635a6bf8388f9c316317dbe3e3"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.18/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1f456022ac840ede64b565ff8737fd4dac732608b0fbf4e926ead7b9bc0642e9"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
