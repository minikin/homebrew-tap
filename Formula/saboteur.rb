class Saboteur < Formula
  desc "Mutation testing for any language using LLMs on your diff"
  homepage "https://github.com/minikin/saboteur"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minikin/saboteur/releases/download/v0.2.0/saboteur-aarch64-apple-darwin.tar.gz"
      sha256 "9465f94d7558bf4f84bc9b6d9f99d0002868e8b7a3daf6f30956a26fba19b601"
    end

    on_intel do
      url "https://github.com/minikin/saboteur/releases/download/v0.2.0/saboteur-x86_64-apple-darwin.tar.gz"
      sha256 "fde7aa8bb8392a2a15d9fde591f346b143b8a6797e98ff84967c7775097a1fa5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minikin/saboteur/releases/download/v0.2.0/saboteur-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9e7742a785f8bedca29ce944cb685b0263393d3d3c4aafbd3d7c66abaff49da6"
    end

    on_intel do
      url "https://github.com/minikin/saboteur/releases/download/v0.2.0/saboteur-x86_64-unknown-linux-musl.tar.gz"
      sha256 "47b9ff0ed2b926d46bdf8b33f007f5e16cf2c6e5cc8b5cabbe7ab73643491c61"
    end
  end

  def install
    bin.install "saboteur"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saboteur --version")
  end
end
