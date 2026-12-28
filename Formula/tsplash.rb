class TsplashMacOSRequirement < Requirement
  fatal true
  satisfy(build_env: false) { OS.mac? && MacOS.full_version >= "26.4" }

  def message
    "tsplash requires macOS 26.4 or newer."
  end
end

class Tsplash < Formula
  desc "Speech recognition for Apple silicon with Cohere Transcribe 2"
  homepage "https://github.com/pycxxx/tsplash"
  url "https://github.com/pycxxx/tsplash/releases/download/v0.1.0/tsplash-0.1.0-macos-arm64.tar.gz"
  sha256 "9669d6d57f882b24070597dc825fca43328d951405fe78c2a7d71a39ed08396a"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :tahoe
  depends_on TsplashMacOSRequirement

  def install
    bin.install "tsplash"
  end

  def caveats
    <<~EOS
      Models are downloaded separately, for example with `brew install hf`:
        hf download CohereLabs/cohere-transcribe-2.0-nano --local-dir nano
        hf download pycxxx/cohere-transcribe-2.0-nano-dflash --local-dir nano-draft
        tsplash --model nano --draft nano-draft recording.wav
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tsplash --version")
  end
end
