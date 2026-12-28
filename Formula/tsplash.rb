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
  url "https://github.com/pycxxx/tsplash/releases/download/v0.2.1/tsplash-0.2.1-macos-arm64.tar.gz"
  sha256 "4d27d64325841e83c753e88ee7be493838938002ad12b0e4803e0af55434030d"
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
