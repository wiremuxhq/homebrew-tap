class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.6/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "9787e60201647da47411ac9cd37c6f9698ba7cc8022c8d3c522a1ae239a7bb4b"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.6/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "8d37d46a053db04928c8bcad9135e41e32869f5cf316158da5723311bae8d90e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.6/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87f4dc6ab7d8277c1fd62e3f4e34dd0bb0416ca417b939ce19de3126a893a629"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.6/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0cbef6bd68d85b3952e48b44dd95173b0a0e8bb728d481301e36e42d5f32784a"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
