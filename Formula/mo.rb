class Mo < Formula
  desc "Markdown viewer that opens .md files in a browser"
  homepage "https://github.com/Rubio-Enterprises/mo"
  version "1.8.2-strubio.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Rubio-Enterprises/mo/releases/download/v1.8.2-strubio.1/mo_v1.8.2-strubio.1_darwin_arm64.zip"
      sha256 "b8a234370a7f57bf9fa423138afd2795996a13fc01e326cc178b0666794df16e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Rubio-Enterprises/mo/releases/download/v1.8.2-strubio.1/mo_v1.8.2-strubio.1_darwin_amd64.zip"
      sha256 "e20851543ff75f1926b53bf23ba258d9aeea4e3389a8307ae830593360bd50d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/Rubio-Enterprises/mo/releases/download/v1.8.2-strubio.1/mo_v1.8.2-strubio.1_linux_arm64.tar.gz"
      sha256 "2a677e337c0ee5ba59a45174c6b2b595e4dd1b516f10c5fe3286dd87ec52e093"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Rubio-Enterprises/mo/releases/download/v1.8.2-strubio.1/mo_v1.8.2-strubio.1_linux_amd64.tar.gz"
      sha256 "a89e41816fa7093da7a121009e6b6a8e7ac28221131153165a694f91cfd3bcad"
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
