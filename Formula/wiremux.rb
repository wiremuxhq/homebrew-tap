class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.23/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "0ed7be46cbf619879068adaf99123752a53569f49607096d6ba72295ccbc8fc4"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.23/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "98821ca44dac2935142b770c14e4103aaa2b64439398d1ec030ed0fe9636ad0e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.23/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eaff388fb2bb5bb89900ef6531737de2d60a4171648c0521ad9e1abced65a6b9"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.11.23/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0238f37090c2cd13e166b2a5b0eebce71bd62081f7d8fe3a68f3afbcb6cf33e"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
