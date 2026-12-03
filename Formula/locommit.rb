class Locommit < Formula
  desc "Local commit message generator powered by Qwen3-0.6B"
  homepage "https://locommit.com"
  version "0.2.9"

  on_macos do
    on_arm do
      url "https://github.com/veekaybee/locommit-releases/releases/download/v0.2.9/locommit-darwin-arm64", using: :nounzip
      sha256 "690e351ddf5944ef2c256045f92e41f785aba4ebaac9b20e2fe5c253e87bd863"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/veekaybee/locommit-releases/releases/download/v0.2.9/locommit-linux-amd64", using: :nounzip
      sha256 "7febbdca1b33c26ffa7a347ac8765a06c4eb8abeb8c3a6c46e5e23df878dbc84"
    end
  end

  def install
    binary = OS.mac? ? "locommit-darwin-arm64" : "locommit-linux-amd64"
    bin.install binary => "locommit"
  end

  def caveats
    <<~EOS
      On first run, locommit downloads the 600 MB Qwen3-0.6B GGUF model from
      Hugging Face into your user cache directory:
        macOS: ~/Library/Caches/locommit/
        Linux: ~/.cache/locommit/
    EOS
  end

  test do
    assert_match "Model:", shell_output("#{bin}/locommit -info")
  end
end
