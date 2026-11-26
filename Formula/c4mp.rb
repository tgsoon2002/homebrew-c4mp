# Homebrew formula for c4mp (tap tgsoon2002/homebrew-c4mp, file Formula/c4mp.rb). Formerly c4pm (formula_renames.json).
# Installs the prebuilt single-file executables from github.com/tgsoon2002/c4mp-releases (no linux-arm64 build).
class C4mp < Formula
  desc "Zoomable C4 architecture map you and your AI agents share: plan, code and board"
  homepage "https://github.com/tgsoon2002/c4mp"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tgsoon2002/c4mp-releases/releases/download/v#{version}/c4mp-#{version}-darwin-arm64"
      sha256 "dcc984e757264b13c773f0afaad3fb2c345d827a9839ac3115f52d05ebea6cac"
    end
    on_intel do
      url "https://github.com/tgsoon2002/c4mp-releases/releases/download/v#{version}/c4mp-#{version}-darwin-x64"
      sha256 "19a8f30f458ccade4b45a16f4100a318f4c01cfe9e41fe5f34fe3c62fc179e71"
    end
  end

  on_linux do
    depends_on arch: :x86_64 # no linux-arm64 build yet

    on_intel do
      url "https://github.com/tgsoon2002/c4mp-releases/releases/download/v#{version}/c4mp-#{version}-linux-x64"
      sha256 "b4919679112249f89cfd47316f34a745f0c55920a97c2d59b310f44a921592fb"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    # The download is the bare executable; bin.install renames it and sets it executable.
    bin.install "c4mp-#{version}-#{os}-#{arch}" => "c4mp"
    # The old command name keeps working for two versions (it prints a one-line note).
    bin.install_symlink "c4mp" => "c4pm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/c4mp --version").strip
  end
end
