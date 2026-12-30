class Zein < Formula
  desc "Fast, modeless terminal text editor"
  homepage "https://github.com/PabloAlcoleaSesse/zein"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/PabloAlcoleaSesse/zein/releases/download/v#{version}/zein-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "0840635374691a1a27dc4996f7d0cf7b4f620ecb25d4699272994698e3815564"
    end
    on_intel do
      url "https://github.com/PabloAlcoleaSesse/zein/releases/download/v#{version}/zein-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "35a73ac53389bb2c27a07b4d2234915d73b180fa147b3ce3ea1b3b6fecfc6984"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/PabloAlcoleaSesse/zein/releases/download/v#{version}/zein-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fac8b6975caf6f5489c380293143021b3cb28289b2dc11a47cd7697ec3a3b7eb"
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
