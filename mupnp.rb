class Mupnp < Formula
  homepage "https://github.com/cybergarage/mupnp"
  url "https://github.com/cybergarage/mupnp/archive/refs/tags/3.2.1.tar.gz"
  sha256 "66dd0dff178a0e63d60df9bc0106a0c0e4d85d98f8bc92d80e3641f8645b1567"

  depends_on "autoconf" => :build
  depends_on "automake" => :build
  depends_on "expat"
  depends_on "readline"

  def install
    system "./bootstrap"
    if OS.mac?
      system "./configure_macosx", "--enable-expat",
                                   "--disable-examples",
                                   "--prefix=#{prefix}"
    else
      system "./configure", "--enable-expat",
                            "--disable-examples",
                            "--prefix=#{prefix}"
    end
    system "make"
    system "make", "install"
  end
end
