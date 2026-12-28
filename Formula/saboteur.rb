class Saboteur < Formula
  desc "Mutation testing for any language using LLMs on your diff"
  homepage "https://github.com/minikin/saboteur"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minikin/saboteur/releases/download/v0.2.1/saboteur-aarch64-apple-darwin.tar.gz"
      sha256 "d188f48f6f71395569cf9e9c7af778da1794d27a3c3286c85a70fadf924e20e2"
    end

    on_intel do
      url "https://github.com/minikin/saboteur/releases/download/v0.2.1/saboteur-x86_64-apple-darwin.tar.gz"
      sha256 "f49246e2802fea8779f49e96eb621cef1496400a71437199534078a3e502f3f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minikin/saboteur/releases/download/v0.2.1/saboteur-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d50ac027be6b1ae6a6245af91b580e893b1856543ec904ba9158bcab708da798"
    end

    on_intel do
      url "https://github.com/minikin/saboteur/releases/download/v0.2.1/saboteur-x86_64-unknown-linux-musl.tar.gz"
      sha256 "102bb69e421db1f0b36b0ef44251a780b77102c170386028602e823124d749f2"
    end
  end

  def install
    bin.install "saboteur"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saboteur --version")
  end
end
