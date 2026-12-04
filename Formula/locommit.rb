class Locommit < Formula
  desc "Local commit message generator powered by Qwen3-0.6B"
  homepage "https://locommit.com"
  version "0.2.11"

  on_macos do
    on_arm do
      url "https://github.com/veekaybee/locommit-releases/releases/download/v0.2.11/locommit-darwin-arm64", using: :nounzip
      sha256 "fa60b61cbe556e0b918edee9c3cccdd61065b6fd24980e809d4fb43f0faffc18"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/veekaybee/locommit-releases/releases/download/v0.2.11/locommit-linux-amd64", using: :nounzip
      sha256 "6b46d6f1078efeab86d259f00d8c00fdb7e86773c3e0e47aa6a7c3e1ae74a455"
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
