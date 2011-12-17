#
# Generates the guides index from the Home.textile wiki page.

class TextileIndex
  def initialize(file = "Home.textile")
    @file = file
  end

  def to_yaml
    pages_hash = Hash.new
    curr_heading = nil
    curr_page = nil

    File.read(@file).each_line do |line|
      if (heading = line[/h3\. (.*)/, 1])
        curr_heading = heading
        pages_hash[curr_heading] = {}
      elsif (page = line[/\* \*?\[\[(.*)\]\]/, 1])
        if curr_heading
          curr_page = page
          pages_hash[curr_heading][page] = ""
        end
      elsif (text = line[/\*\* (.*)/, 1])
        if curr_heading && curr_page
          pages_hash[curr_heading][curr_page] = text
        end
      end
    end
    guides_hash = {}
    pages_hash.each do |heading, pages|
      guides_hash[heading] = []
      pages.each do |page, text|
        guides_hash[heading] << {'title' => page,
                                 'url'   => page.gsub(' ', '-'),
                                 'text'  => text}
      end
    end

    guides_hash
  end
end



