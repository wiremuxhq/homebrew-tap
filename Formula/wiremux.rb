class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.19/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "2434d6fd9b7970c3d6ef1b449d452a1ab9df73bda48e35c483e254ace7b62380"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.19/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "c056592d9c8df64cc5bcc19e639f4dad008e1d7c2a575cefbbadec737303afa7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.19/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "98ca7d7a27eb16afb300d717119385e7c073d58b489156bf41f1f01fe6096a5e"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.19/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be04b54c7d4e0ac5de86bfe53169a1b6f97344bd16c1d3af03fd4cf5899f595b"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
