class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.12/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "12495128e90c09383fe749f900c0daada1b339f3e9f9f3056dc3b90fd1adac5d"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.12/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "a69326ebd95c6fc9fcffa85c0f885ecb7ea28ce1147020317f3c4853cdce85c6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.12/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96e1b2d8ecef67402a9ea6518fa12f3c884f73c5fc72715b2434357b273a489f"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.12/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2afd1890cbe815a5869bd51304b40513ead788700633da4a1d573e0e571de281"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
