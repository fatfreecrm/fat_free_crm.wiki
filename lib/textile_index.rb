#
# Generates the guides index from the Home.textile wiki page.

class TextileIndex
  def initialize(file = "Home.textile")
    @file = file
  end

  def to_yaml
    pages = Hash.new []
    curr_heading = nil
    File.read(@file).each_line do |line|
      if (heading = line[/h3\. (.*)/, 1])
        curr_heading = heading
      elsif (page = line[/\* \[\[(.*)\]\]/, 1])
        if curr_heading
          pages[curr_heading] += [{'title' => page,
                                   'url'   => page.gsub(' ', '-'),
                                   'text'  => ''}]
        end
      end
    end
    pages
  end
end
