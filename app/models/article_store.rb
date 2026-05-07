require "yaml"
require "securerandom"

class ArticleStore
  class ValidationError < StandardError
    attr_reader :errors

    def initialize(errors)
      @errors = errors
      super("Article validation failed")
    end
  end

  class << self
    def all
      load_articles.sort_by { |article| article[:created_at] }.reverse
    end

    def find(id)
      load_articles.find { |article| article[:id] == id.to_s }
    end

    def build(attributes = {})
      defaults.merge(symbolize(attributes))
    end

    def create(attributes)
      article = defaults.merge(symbolize(attributes))
      article[:id] = SecureRandom.hex(4)
      article[:created_at] = Time.now.utc.iso8601
      article[:updated_at] = article[:created_at]
      validate!(article)

      articles = load_articles
      articles << article
      save_articles(articles)
      article
    end

    def update(id, attributes)
      articles = load_articles
      index = articles.index { |article| article[:id] == id.to_s }
      return unless index

      article = articles[index].merge(symbolize(attributes))
      article[:updated_at] = Time.now.utc.iso8601
      validate!(article)

      articles[index] = article
      save_articles(articles)
      article
    end

    def destroy(id)
      articles = load_articles.reject { |article| article[:id] == id.to_s }
      save_articles(articles)
    end

    private

    def defaults
      {
        id: nil,
        title: "",
        category: "",
        author: "",
        summary: "",
        body: "",
        read_time: "6",
        accent_start: "#f0ddc3",
        accent_end: "#ca7b4d",
        created_at: nil,
        updated_at: nil,
        errors: []
      }
    end

    def validate!(article)
      errors = []
      %i[title category author summary body read_time accent_start accent_end].each do |key|
        errors << "#{key.to_s.humanize} can't be blank" if article[key].to_s.strip.empty?
      end

      raise ValidationError, errors if errors.any?
    end

    def load_articles
      yaml = YAML.safe_load(
        File.read(storage_path),
        permitted_classes: [Time],
        aliases: false,
        symbolize_names: true
      ) || []
      yaml.map { |article| symbolize(article) }
    end

    def save_articles(articles)
      serializable_articles = articles.map { |article| article.to_h.transform_keys(&:to_s) }
      File.write(storage_path, YAML.dump(serializable_articles))
    end

    def storage_path
      Rails.root.join("data", "articles.yml")
    end

    def symbolize(hash)
      hash.to_h.transform_keys(&:to_sym)
    end
  end
end
