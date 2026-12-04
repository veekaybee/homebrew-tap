class Locommit < Formula
  desc "Local commit message generator powered by Qwen3-0.6B"
  homepage "https://locommit.com"
  version "0.2.10"

  on_macos do
    on_arm do
      url "https://github.com/veekaybee/locommit-releases/releases/download/v0.2.10/locommit-darwin-arm64", using: :nounzip
      sha256 "cfcefb72dc70d4f4491ea554705a09911bfbd8efee2a0d1957ff67f00efa9b03"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/veekaybee/locommit-releases/releases/download/v0.2.10/locommit-linux-amd64", using: :nounzip
      sha256 "29312857cbe3cebebd8b127a624146f242a3aae86dd5e8d6428da330f0145f67"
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
