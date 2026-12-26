class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.4/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "f0d48c5a5cefeb76dcf2640c9ef9b7be9f26e1a79f77c3b00918d3a12b02bd43"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.4/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "714367f458aea245aceda4120993696e25b847d95946a2dbf031b7df2a1d2c71"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.4/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1afda794e76fe4a29908392905995fb7c80f48bcae85e51c346fa911ccf90607"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.4/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef9c3a24f6561aaeedda45a061a672870b795eb5aeb83ef9c439d44f64e76390"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
