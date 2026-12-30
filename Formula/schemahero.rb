# typed: false
# frozen_string_literal: true

class Schemahero < Formula
  desc "Kubernetes-native database schema management"
  homepage "https://schemahero.io"
  version "0.26.6"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/schemahero/schemahero/releases/download/v#{version}/schemahero_darwin_amd64.tar.gz"
      sha256 "4b1b4e36b8adf556f227ee1d4d43be9cc24f6aa2d1f1b5b5d674d3a70453506f"
    end
    on_arm do
      url "https://github.com/schemahero/schemahero/releases/download/v#{version}/schemahero_darwin_arm64.tar.gz"
      sha256 "dc7117c54461ad780ada266f06c805fa2ce99d682474a996d42bb88c48ea7ebb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/schemahero/schemahero/releases/download/v#{version}/schemahero_linux_amd64.tar.gz"
      sha256 "1f43dccdfa6cf93415cadf42ae51e7db36dd23cb8f1032825f0b0b61b3286244"
    end
    on_arm do
      url "https://github.com/schemahero/schemahero/releases/download/v#{version}/schemahero_linux_arm64.tar.gz"
      sha256 "5a363c1ef20dd8673e4b8cc5ca2d71dee6b0daa00d52aeb2f7c036e65f3d7971"
    end
  end

  def install
    bin.install "schemahero"
  end

  test do
    system "#{bin}/schemahero", "version"
  end
end
