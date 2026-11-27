class Ironmark < Formula
  desc "Lightweight, fast, secure, read-only Markdown & Mermaid viewer"
  homepage "https://github.com/kevinfra/ironmark"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kevinfra/ironmark/releases/download/v0.1.0/ironmark-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "9a17171cbf87a0e584b888ddbd14b986005b2dc2db14ab19515921e56b7211af"
    end

    on_intel do
      url "https://github.com/kevinfra/ironmark/releases/download/v0.1.0/ironmark-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "3dd43c472ba02e335949d294bf70f50"
    end
  end

  def install
    bin.install "ironmark"
  end

  test do
    assert_predicate bin/"ironmark", :exist?
  end
end
