class Rofi < Formula
  desc "Window switcher, application launcher and dmenu replacement"
  homepage "https://davatorium.github.io/rofi/"
  url "https://github.com/davatorium/rofi/releases/download/2.1.2/rofi-2.1.2.tar.gz"
  sha256 "f5321c8babb2c6cbecd133549f33fbeb62aa3051d8c191d62a2fa748f25d75d7"
  license "MIT"
  head "https://github.com/davatorium/rofi.git", branch: "next"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "bison" => :build
  depends_on "check" => :build
  depends_on "meson" => :build
  depends_on "ninja" => :build
  depends_on "pkgconf" => :build
  depends_on "wayland-protocols" => :build
  depends_on "gcc" => :build unless OS.mac?

  depends_on "cairo"
  depends_on "gdk-pixbuf"
  depends_on "gettext"
  depends_on "glib"
  depends_on "harfbuzz"
  depends_on "libxcb"
  depends_on "libxkbcommon"
  depends_on "pango"
  depends_on "startup-notification"
  depends_on "wayland"
  depends_on "xcb-util"
  depends_on "xcb-util-cursor"
  depends_on "xcb-util-keysyms"
  depends_on "xcb-util-wm"

  uses_from_macos "flex" => :build

  def install
    args = %w[
      -Dxcb=enabled
      -Dwayland=enabled
    ]

    system "meson", "setup", "build", *args, *std_meson_args
    system "meson", "compile", "-C", "build", "--verbose"
    system "meson", "install", "-C", "build"
  end

  test do
    # rofi is a GUI application
    assert_match "Version: #{version}", shell_output("#{bin}/rofi -v")
  end
end
