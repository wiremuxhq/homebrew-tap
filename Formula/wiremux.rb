class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.8/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "8f1a84fd639fdfb0fb697a2f78ce8df34c8a533c5d6e3158e2f62db46a88c4f4"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.8/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "b5edc49ec20f55bbe61d2a66755ae41f8df425343fe58c6f27f50d46775dc995"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.8/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ddd1db55cd2d3c80f14d213d3acd7327883f05e4e09671334f6ce2d90c0a608f"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.8/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f468cb6c45788475cd6eb0309870eb1e9c9a70ce2b75190fd1cc0c857d9f403e"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
