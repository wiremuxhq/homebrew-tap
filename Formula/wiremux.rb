class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.20/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "2373ed17630da498d59e4ce6b72d8aaa294178c97e72669105b1e88e71a3545a"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.20/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "32490424082a7a2a449fccd694a09d912d9138b7e3c04457e1281b280a60ace8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.20/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eba35d63bef7011e6f887c1bfeb2a2dc892eac3b8870d0c680f4309c791dae29"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.20/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a48548185ad536f1b4273a747a78795b413a0a9932b1a98f7a22cff08d1c9123"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
