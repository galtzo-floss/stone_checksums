# frozen_string_literal: true

require "digest"
require "fileutils"
require "tmpdir"
require "stone_checksums"

setup do
  @tmpdir = Dir.mktmpdir("stone-checksums-duel")
  @checksums_dir = File.join(@tmpdir, "checksums")
  FileUtils.mkdir_p(@checksums_dir)
  @gem_path = File.join(@tmpdir, "sample-1.0.0.gem")
  File.binwrite(@gem_path, "gem-tar-payload-" * 4096)
  sha256 = Digest::SHA256.file(@gem_path).hexdigest
  File.write(File.join(@checksums_dir, "sample-1.0.0.gem.sha256"), "#{sha256}\n")
end

teardown { FileUtils.rm_rf(@tmpdir) if @tmpdir && Dir.exist?(@tmpdir) }

duel "stone_checksums: validate_sha256! on 64KB gem artifact" do
  StoneChecksums.validate_sha256!(@gem_path, checksums_dir: @checksums_dir)
end
