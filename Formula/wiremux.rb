class Wiremux < Formula
  desc "Maps Chat Completions, Messages, Responses, Gemini, and Converse through one IR"
  homepage "https://github.com/wiremuxhq/wiremux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.0/wiremux-aarch64-apple-darwin.tar.gz"
      sha256 "f554222f26df024a0569df2ed249fdbd561e81bdf494be749b60ffbdfde57bdf"
    end
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.0/wiremux-x86_64-apple-darwin.tar.gz"
      sha256 "44e7da13afc2688ec34a418f06966323ba9ca34e3a0a6efc2fa77dd3512a8d65"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.0/wiremux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cef6f83859a44faf6c4a96c2fb6a369441ed8c93ea5d62d54d0496bd61f25059"
    end
    on_arm do
      url "https://github.com/wiremuxhq/wiremux/releases/download/v0.12.0/wiremux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "94db92b3c100599cb359e773c428277f36e72e01586a187ebae2b0ed4608843d"
    end
  end

  def install
    bin.install "wiremux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wiremux --version")
  end
end
