class Iainote < Formula
  desc "AI-powered cloud note system with CLI & API"
  homepage "https://i3xai.github.io/iainote.github.io/"

  version "0.1.0-alpha"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/i3xai/iainote/releases/download/v0.1.0-alpha/iainote-macos-intel"
      sha256 "sha256_PLACEHOLDER_UPDATE_AFTER_CI"
    else
      url "https://github.com/i3xai/iainote/releases/download/v0.1.0-alpha/iainote-macos-apple-silicon"
      sha256 "sha256_PLACEHOLDER_UPDATE_AFTER_CI"
    end
  end

  on_linux do
    url "https://github.com/i3xai/iainote/releases/download/v0.1.0-alpha/iainote-linux-amd64"
    sha256 "sha256_PLACEHOLDER_UPDATE_AFTER_CI"
  end

  def install
    bin.install Dir.glob("*").find { |f| f =~ /^iainote/ }
  end
end
