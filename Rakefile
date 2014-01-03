require 'rake'
require 'yaml'
$:.unshift File.join(File.dirname(__FILE__), 'lib')

namespace :generate do
  desc "Generate guides.yml from Home.textile and contributors.yml"
  task :guides_yml do
    require 'textile_index'
    config = {'title'       => "Documentation",
              'description' => "Fat Free CRM Documentation"}

    config.merge!({'index' => TextileIndex.new.to_yaml})
    config.merge!(YAML.load_file(File.join(File.dirname(__FILE__), 'contributors.yml')))

    File.open('guides.yml', 'w') {|f| f.puts config.to_yaml }
  end
end
