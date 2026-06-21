FROM ruby:3.2-alpine

WORKDIR /app

RUN apk add --no-cache build-base tzdata yaml-dev

COPY Gemfile ./
RUN bundle config set without 'development test' \
  && bundle install --jobs 4 --retry 3

COPY . .

ENV RAILS_ENV=production
ENV RACK_ENV=production
ENV SECRET_KEY_BASE=dummy
ENV PORT=8080

EXPOSE 8080

CMD ["sh", "-c", "bundle exec rails server -e production -b 0.0.0.0 -p ${PORT}"]
