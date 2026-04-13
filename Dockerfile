FROM ruby:3.3-alpine

RUN apk add --no-cache \
    build-base \
    gcc \
    cmake \
    git \
    nodejs

WORKDIR /site

COPY Gemfile ./
RUN bundle install

COPY . .

EXPOSE 4000

CMD ["bundle", "exec", "jekyll", "serve", "--host", "0.0.0.0", "--livereload", "--force_polling", "--config", "_config.yml,_config.dev.yml"]
