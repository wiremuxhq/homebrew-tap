class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.21/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "989d34afc16f435e5033424ddbc903a8b8295c6757155b196b53f77e929e0a0a"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.21/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "3401ffedc1392f2759798655d11221dcf149636c9a2bd91bf45a9d0a907d2f0e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.21/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "47236d2e637a141653a05bbd558ea93756901471a20f832aa3e79cfc3eefbd74"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.21/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e00c2234be591e1b23b86da69e6ffcc5175743a76ef7d3ff82dbb3940b19ff08"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
