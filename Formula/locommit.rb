class Locommit < Formula
  desc "Local commit message generator powered by Qwen3-0.6B"
  homepage "https://locommit.com"
  version "0.2.12"

  on_macos do
    on_arm do
      url "https://github.com/veekaybee/locommit-releases/releases/download/v0.2.12/locommit-darwin-arm64", using: :nounzip
      sha256 "a9ea36d15c1625969555e645719ee124eda309f95529561c65f882e3f044bd6d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/veekaybee/locommit-releases/releases/download/v0.2.12/locommit-linux-amd64", using: :nounzip
      sha256 "8a8c02ba3fad6a55c005bfb68836d6ef437cdf63820ecc922c0d93fa466b2a02"
    end
  end

  def install
    binary = OS.mac? ? "locommit-darwin-arm64" : "locommit-linux-amd64"
    bin.install binary => "locommit"
  end

  def caveats
    <<~EOS
      On first run, locommit downloads the Qwen3-0.6B GGUF model from
      Hugging Face into your user cache directory:
        macOS: ~/Library/Caches/locommit/
        Linux: ~/.cache/locommit/
    EOS
  end

  test do
    assert_match "Model:", shell_output("#{bin}/locommit -info")
  end
end
