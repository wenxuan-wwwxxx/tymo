FROM ruby:3.3-slim

# Install sqlite3 CLI (required by server.rb) and clean up apt cache
RUN apt-get update && \
    apt-get install -y --no-install-recommends sqlite3 && \
    rm -rf /var/lib/apt/lists/*

# webrick is not bundled by default in Ruby 3.0+
RUN gem install webrick

WORKDIR /app

COPY . .

RUN mkdir -p /app/public/uploads/stories

ENV PORT=8765
ENV BIND_HOST=0.0.0.0

EXPOSE 8765

CMD ["ruby", "-E", "utf-8", "server.rb"]
