if Gem.win_platform?
  require "pathname"

  module ActionView
    class FileSystemResolver
      private

      def template_glob(glob)
        root = Pathname.new(@path)
        path_with_slash = File.join(@path, "")

        root.glob(glob).filter_map do |entry|
          filename = entry.expand_path.to_s
          next if File.directory?(filename)
          next unless filename.start_with?(path_with_slash)

          filename
        end
      end
    end
  end
end
