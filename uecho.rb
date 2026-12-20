class Uecho < Formula
  homepage "https://github.com/cybergarage/uecho"
  url "https://github.com/cybergarage/uecho/archive/refs/tags/1.5.0.tar.gz"
  sha256 "f3300357ff2164927ee51987ee0b64a56dc65d71f51a1d08bab19855711eea75"

  depends_on "autoconf" => :build
  depends_on "automake" => :build

  def install
    system "./bootstrap"
    if OS.mac?
      system "./configure_macosx", "--disable-examples",
                                   "--prefix=#{prefix}"
    else
      system "./configure", "--disable-examples",
                            "--prefix=#{prefix}"
    end
    system "make"
    system "make", "install"
  end
end
