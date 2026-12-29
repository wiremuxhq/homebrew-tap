class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.9/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "a3ff74c087a2ea602d341c5a3bce30c29e6a6d0a082c9ade4e4afd0d533db903"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.9/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "9652286739fea7431626fc275c16a30e71c956d2c727acafbb74a6e029dab852"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.9/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "afe429304e5df38c337a1cd73f142346b9ec3a9b169d297f07f58f38d3795d4d"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.9/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e920a2dddd52b668a0a86daf636c395d3ac10da7cb371752a86ceb1aaa4bf30"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
