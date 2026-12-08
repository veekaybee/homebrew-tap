class Locommit < Formula
  desc "Local commit message generator powered by Qwen3-0.6B"
  homepage "https://locommit.com"
  version "0.2.13"

  on_macos do
    on_arm do
      url "https://github.com/veekaybee/locommit-releases/releases/download/v0.2.13/locommit-darwin-arm64", using: :nounzip
      sha256 "22d7af6017a97089f65f77e547db6b4ccd4bacd6d7d7c874b15466368f97b0a9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/veekaybee/locommit-releases/releases/download/v0.2.13/locommit-linux-amd64", using: :nounzip
      sha256 "b5ccad2694f0935a8b0888352d3b72d4ee422447f09125e072c1dda8396c3541"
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
