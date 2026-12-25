class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.3/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "8ef5e2f7b1c5d5720e95cb93513ed5c2b7342365f66e016c5c5dd509c9376b50"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.3/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "1c404e6047ec6424bc7db38f0795334bf8a0670f664816d9e73679efe3c03c9b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.3/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eba7acbee8cdffdd37729ef966d365b522b680096eeb3926d2dff7e2bf822f78"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.3/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "21d592440b3b1a3f6a2eba7f828e1a6b70a2696ef0d6fac92e65fa73fa06c841"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
