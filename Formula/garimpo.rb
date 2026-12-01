class Garimpo < Formula
  desc "Fast, light file search and replace"
  homepage "https://github.com/lpdutra/Garimpo_Search_Tool"
  url "https://github.com/lpdutra/Garimpo_Search_Tool/archive/refs/tags/v2.3.0.tar.gz"
  sha256 "78be79b9b290fb039f5adca75170dafdd2a2490aa6903e7a870427dfd8f4c0ef"
  head "https://github.com/lpdutra/Garimpo_Search_Tool.git", branch: "main"

  bottle do
    root_url "https://github.com/lpdutra/homebrew-tap/releases/download/garimpo-2.3.0"
    rebuild 1
    sha256 cellar: :any, arm64_tahoe:   "a01266cc7d2de475379a67c74d609460a2c6736c22c91e736e55884e1378bc89"
    sha256 cellar: :any, arm64_sequoia: "4b89d3b2bbef55f049aeacb043a1ac8a617cbd330d0b3e562545b49da4fd27ee"
    sha256 cellar: :any, arm64_linux:   "63881b23631cf3de26355c55b2c95bb7bfdb4054bb50eac81a4b557ce236a9e6"
    sha256 cellar: :any, x86_64_linux:  "a3acd88863b4f818ae37a59e40fd89c1cf6acb8bea972a598b3c9def8509e309"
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
