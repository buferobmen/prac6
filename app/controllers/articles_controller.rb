class ArticlesController < ApplicationController
  before_action :load_article, only: %i[show edit update destroy]

  def index
    @navigation = ["Stories", "Essays", "Interviews"]
    @articles = ArticleStore.all
    @featured_article = @articles.first
    @editor_picks = @articles.first(3)
    @latest_articles = @articles.first(4)
    @stats = [
      { value: @articles.count.to_s, label: "published stories" },
      { value: "#{@articles.map { |article| article[:category] }.uniq.count}", label: "editorial themes" },
      { value: average_read_time_label, label: "average reading time" }
    ]
  end

  def show
    @related_articles = ArticleStore.all.reject { |article| article[:id] == @article[:id] }.first(3)
  end

  def new
    @article = ArticleStore.build
  end

  def create
    @article = ArticleStore.create(article_params)

    redirect_to article_path(@article[:id]), notice: "Article created."
  rescue ArticleStore::ValidationError => e
    @article = ArticleStore.build(article_params)
    @article[:errors] = e.errors
    render :new, status: :unprocessable_entity
  end

  def edit
  end

  def update
    @article = ArticleStore.update(@article[:id], article_params)

    redirect_to article_path(@article[:id]), notice: "Article updated."
  rescue ArticleStore::ValidationError => e
    @article = @article.merge(article_params.to_h.transform_keys(&:to_sym))
    @article[:errors] = e.errors
    render :edit, status: :unprocessable_entity
  end

  def destroy
    ArticleStore.destroy(@article[:id])

    redirect_to articles_path, notice: "Article deleted."
  end

  private

  def load_article
    @article = ArticleStore.find(params[:id])
    return if @article

    redirect_to articles_path, alert: "Article not found."
  end

  def article_params
    params.fetch(:article, {}).permit(:title, :category, :author, :summary, :body, :read_time, :accent_start, :accent_end)
  end

  def average_read_time_label
    read_times = @articles.map { |article| article[:read_time].to_i }.reject(&:zero?)
    average = read_times.sum / [read_times.size, 1].max
    "#{average} min"
  end
end
