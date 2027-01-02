class Mo < Formula
  desc "Markdown viewer that opens .md files in a browser"
  homepage "https://github.com/Rubio-Enterprises/mo"
  version "1.8.2-strubio.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Rubio-Enterprises/mo/releases/download/v1.8.2-strubio.2/mo_v1.8.2-strubio.2_darwin_arm64.zip"
      sha256 "ae322f7bb455caa6798dfeb954e4c493d309edcf8dc4b24d28581c8575cbce41"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Rubio-Enterprises/mo/releases/download/v1.8.2-strubio.2/mo_v1.8.2-strubio.2_darwin_amd64.zip"
      sha256 "dea9f96cf2cff9156948a4a29d07c1776a7dcd84f0080ff0d0c77fa831412fd7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/Rubio-Enterprises/mo/releases/download/v1.8.2-strubio.2/mo_v1.8.2-strubio.2_linux_arm64.tar.gz"
      sha256 "ee191e54424d403b818214fc84de67742e290d296dc5be2eb5b0b51add4e976b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Rubio-Enterprises/mo/releases/download/v1.8.2-strubio.2/mo_v1.8.2-strubio.2_linux_amd64.tar.gz"
      sha256 "f20196ae2620ddff7b180c85a3037a86798af275eb1e8beab1020433256cee96"
    end
  end

  def install
    bin.install "mo"
    generate_completions_from_executable(bin/"mo", "completion")
  end

  test do
    assert_match "mo version", shell_output("#{bin}/mo --version")
  end
end
