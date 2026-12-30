class Zein < Formula
  desc "Fast, modeless terminal text editor"
  homepage "https://github.com/PabloAlcoleaSesse/zein"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/PabloAlcoleaSesse/zein/releases/download/v#{version}/zein-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "e5d2250f209ef51e33c316c85ecd236f66540584da1f6b9702437d2587121994"
    end
    on_intel do
      url "https://github.com/PabloAlcoleaSesse/zein/releases/download/v#{version}/zein-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "c87b71586742ab360f3bad82cd2d5f65a85e978c802f1c30f08562ee950132f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PabloAlcoleaSesse/zein/releases/download/v#{version}/zein-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ac96ffe468a46f8e71599eeb27e82104e70f32e142b159a41ea5ef5d662038d"
    end
    on_intel do
      url "https://github.com/PabloAlcoleaSesse/zein/releases/download/v#{version}/zein-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "24a695f2d63f3bb18a2fc64beffa4fab9932d06f5090fb6c9203baf6b0e7a6a1"
    end
  end

  def install
    bin.install "zein"
    doc.install "README.md"
    doc.install Dir["docs/*"]
  end

  test do
    assert_predicate bin/"zein", :executable?
  end
end
