class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.2/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "2375840bfa2140fe63660bd11938a98eb009914bbbc24276536a00fd3b2792d6"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.2/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "1df1180d80dd28e6290700f2df80d3319a9c36419c7062f12378f3f14397c93a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.2/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "539327993ba2b8dc18710c3afcf71e0edcfa2e37db56ffc3c3b5b8518410c5c1"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.2/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea46ce44bf22734acbf7740dd7f87f43136dafcaa98bcca804aba031371a9085"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
