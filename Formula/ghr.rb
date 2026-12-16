class Ghr < Formula
  desc "Yet another repository management with auto-attaching profiles"
  homepage "https://github.com/siketyan/ghr"
  url "https://github.com/siketyan/ghr/archive/refs/tags/v0.5.1.tar.gz"
  sha256 "db28c089cd7b64c68c88c6a360b046b8ed2348a76571093669706e4a30c1a426"
  license "MIT"

  bottle do
    root_url "https://github.com/siketyan/homebrew-tap/releases/download/ghr-0.5.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "8cf65755d80b370246f3384f3215419b53efb533f03fa165c2ab5123cf4aa785"
    sha256 cellar: :any,                 x86_64_linux:  "50a9a5a60ffada0d88169854a5ec11d4622f42739e6316c83c3be223aec752f3"
  end

  depends_on "rust" => :build
  depends_on "openssl@3"

  on_linux do
    depends_on "pkg-config" => :build
    depends_on "zlib"
  end

  def install
    system "cargo", "install", *std_cargo_args
    generate_completions_from_executable(bin/"ghr", "shell", "--completion")
  end

  test do
    system "#{bin}/ghr", "version"
  end
end
