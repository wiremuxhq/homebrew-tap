class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.10/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "42d51193b8a1049f811e8f85ff78c7049dbc6d6650d4567c4b19abfebb555a90"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.10/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "954b41626a8fc086310ebf78202b3fbed476300d83d2df70a43249c4f58e3589"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.10/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b477be003d728a750b8173955944684921efca1581e6284012b3efba531fbce"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.10/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "13ca480e701be40648ae44512c5f155664812909f85c4344cd28d343284e2bb7"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
