class Garimpo < Formula
  desc "Fast, light file search and replace"
  homepage "https://github.com/lpdutra/Garimpo_Search_Tool"
  url "https://github.com/lpdutra/Garimpo_Search_Tool/archive/refs/tags/v2.3.2.tar.gz"
  sha256 "2e92ebdc3934f65e965db52f4f1632ef71add52d69120dbf7fcc54fd3f5af34d"
  head "https://github.com/lpdutra/Garimpo_Search_Tool.git", branch: "main"

  bottle do
    root_url "https://github.com/lpdutra/homebrew-tap/releases/download/garimpo-2.3.2"
    rebuild 1
    sha256 cellar: :any, arm64_tahoe:   "158e07b08b6e890fcbc8d820dc9148d4fd4c99401bf03d1e3de6d34208157e5a"
    sha256 cellar: :any, arm64_sequoia: "613b203e24ab905f90470d16b863b1bf200d1a02689f7356658b5b11d8486f49"
    sha256 cellar: :any, arm64_linux:   "efc7fda33995700c689580dd51a74df34134460c22d6e0a23e4e8020b55c9150"
    sha256 cellar: :any, x86_64_linux:  "cc319bbd54d1c5b9d0e2915e4ec20980f925bff0866337e41f16433cf1a378df"
  end

  depends_on "cmake" => :build
  depends_on "ninja" => :build
  depends_on "qtbase"

  uses_from_macos "zlib"

  def install
    system "cmake", "-S", ".", "-B", "build", "-G", "Ninja",
           "-DGARIMPO_BUILD_TESTS=OFF", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  def caveats
    text = "Install poppler to search inside PDF files:\n  brew install poppler\n"
    if OS.mac?
      text += <<~EOS

        Garimpo.app was installed to:
          #{opt_prefix}/Garimpo.app
        To show it in Applications:
          ln -sf #{opt_prefix}/Garimpo.app /Applications/Garimpo.app
      EOS
    end
    text
  end

  test do
    (testpath/"notes.txt").write "hello garimpo\n"
    assert_match "notes.txt:1:7: hello garimpo", shell_output("#{bin}/garimpo search #{testpath} -p garimpo")
  end
end
