class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.17/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "3fa0649e3b351bc6cf6b45adbfe81f41a294d49d949bd0f717ac5ed8e1942731"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.17/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "f4ed3af33e40d99cc951ad04a0d7c32e5ea491a9644e8549652833b6f90c96ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.17/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "459cf4595b044e8a50c13c37605826a237d3fa5c2c590b2448a29b86572edd68"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.17/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "68dbda635ece3f4bd8715293066c7d11ffd4c1e67ddf80bbe6a9689220241deb"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
