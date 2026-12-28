class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.7/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "26a943ce152c5b79cee5d5cb335bfa9a9e9ba97fecee6c4dd4cd915c0927d15c"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.7/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "49fc32c5d3638630e7fbfdcda88b1c4a9f8126a4099e42fb3c7634d0d5d58537"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.7/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6030a012152b5555d1ad4703f94448f2ff075b17dc38d2efb14f446084656a14"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.7/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7790d76e726eef24c87758e39424df473f2f28f37045912357bbc008e6fb3948"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
