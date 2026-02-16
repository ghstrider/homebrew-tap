class ScaladexCli < Formula
  desc "Search Scaladex and generate dependency strings from your terminal"
  homepage "https://github.com/ghstrider/scaladex-cli"
  version "0.1.0"
  license "MIT"

  if OS.mac?
    url "https://github.com/ghstrider/scaladex-cli/releases/download/v0.1.0/scaladex-cli-macos-arm64"
    sha256 "a343f273d44c6caf9569483efb0449f691b77ad2b64b935d9e83b07b3e679760"
  elsif OS.linux?
    url "https://github.com/ghstrider/scaladex-cli/releases/download/v0.1.0/scaladex-cli-linux-x86_64"
    sha256 "e2ec19f32b61e7d25507430ea22f6b2d22d414adbc48e6c9daa17816f15c949a"
  end

  def install
    if OS.mac?
      bin.install "scaladex-cli-macos-arm64" => "scaladex-cli"
    elsif OS.linux?
      bin.install "scaladex-cli-linux-x86_64" => "scaladex-cli"
    end
  end

  test do
    assert_match "scaladex", shell_output("#{bin}/scaladex-cli --help 2>&1")
  end
end
