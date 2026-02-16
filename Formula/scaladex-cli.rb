class ScaladexCli < Formula
  desc "CLI tool for searching Scala libraries on Scaladex"
  homepage "https://github.com/ghstrider/scaladex-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ghstrider/scaladex-cli/releases/download/v0.1.0/scaladex-cli-macos-arm64"
      sha256 "a343f273d44c6caf9569483efb0449f691b77ad2b64b935d9e83b07b3e679760"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ghstrider/scaladex-cli/releases/download/v0.1.0/scaladex-cli-linux-x86_64"
      sha256 "e2ec19f32b61e7d25507430ea22f6b2d22d414adbc48e6c9daa17816f15c949a"
    end
  end

  def install
    binary_name = "scaladex-cli"
    if OS.mac? && Hardware::CPU.arm?
      bin.install "scaladex-cli-macos-arm64" => binary_name
    elsif OS.linux? && Hardware::CPU.intel?
      bin.install "scaladex-cli-linux-x86_64" => binary_name
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scaladex-cli --version 2>&1", 0)
  end
end
