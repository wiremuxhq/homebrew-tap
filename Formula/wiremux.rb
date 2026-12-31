class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.11/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "0acd3b68bb2c3a0e00bd1f16b9adc5bf5002f99ede8064f197575da8ebe97771"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.11/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "23bfbd107d0bcde2c72fb75e0631d429cddc495f5ea97c5e5f3755a57e0f7140"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.11/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66e053298f4f4d037a8b6741254b187212561696e0189ad248c61aedea68a6f9"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.11/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1c4d7bd603ee5652204101b41ad1775154786779f6b51a99df13e9d162cbdae0"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
