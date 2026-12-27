class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.5/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "1489e6ed35d08d2c774e598f9c7064843bd2ce2705f225ccb81a954a0e362b23"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.5/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "ffde42e3c5ec3b5bbc0c7782394fa1f8635e4dea1fdd98d5509eca530063749f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.5/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f96054629ee97f61316fe04d37ea4ff966b3d41e32326af2024d27c7880ab1d"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.5/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5c82d9f848cddb83a22fb20a48d1b07be64a3e16afee97ae73c54e38db7d169c"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
