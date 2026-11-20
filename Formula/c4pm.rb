# Homebrew formula for c4pm (tap tgsoon2002/homebrew-c4pm, file Formula/c4pm.rb).
# Installs the prebuilt single-file executables from github.com/tgsoon2002/c4pm-releases (no linux-arm64 build).
class C4pm < Formula
  desc "Architecture-first project tool: zoomable C4 map, task boards, simulations"
  homepage "https://github.com/tgsoon2002/c4pm-releases"
  version "0.9.1"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/tgsoon2002/c4pm-releases/releases/download/v#{version}/c4pm-#{version}-darwin-arm64"
      sha256 "d86720aa6e592efbce1c51298a44134d4bd4b4c97bb403ffd33fdacaa23e35d8"
    end
    on_intel do
      url "https://github.com/tgsoon2002/c4pm-releases/releases/download/v#{version}/c4pm-#{version}-darwin-x64"
      sha256 "00661edaf3106aacd888578a10457f3dad1562d46b875d38986c8e7e5befb773"
    end
  end

  on_linux do
    depends_on arch: :x86_64 # no linux-arm64 build yet (b175)

    on_intel do
      url "https://github.com/tgsoon2002/c4pm-releases/releases/download/v#{version}/c4pm-#{version}-linux-x64"
      sha256 "3329213a32d07eb5b2eaa969f6a50f9794470afbc4f8c9f4f88f82829c7a8dd9"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    # The download is the bare executable; bin.install renames it and sets it executable.
    bin.install "c4pm-#{version}-#{os}-#{arch}" => "c4pm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/c4pm --version").strip
  end
end
