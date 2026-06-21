require "csv"
require "fileutils"
require "time"

class ScoreStore
  SCORE_FILE = Rails.root.join("data", "scores.csv").freeze
  LIMIT = 10
  LOCK = Mutex.new

  class << self
    def fetch
      LOCK.synchronize { load_scores }
    end

    def save(name:, score:)
      normalized_score = normalize_score(score)
      normalized_name = normalize_name(name)

      LOCK.synchronize do
        scores = load_scores
        scores << {
          "name" => normalized_name,
          "score" => normalized_score,
          "timestamp" => Time.now.utc.iso8601
        }

        ranked = rank(scores)
        write_scores(ranked)
      end

      true
    end

    private

    def normalize_score(raw_score)
      value = Integer(raw_score)
      raise ArgumentError, "Invalid score" if value.negative?

      value
    rescue ArgumentError, TypeError
      raise ArgumentError, "Invalid score"
    end

    def normalize_name(raw_name)
      value = raw_name.to_s.strip
      value = "PLAYER" if value.empty?
      value[0, 20]
    end

    def load_scores
      ensure_data_dir
      return [] unless File.exist?(SCORE_FILE)

      CSV.read(SCORE_FILE, headers: false).filter_map do |row|
        next if row.nil? || row.length < 3

        score = Integer(row[1], exception: false)
        next if score.nil?

        {
          "name" => row[0].to_s.strip,
          "score" => score,
          "timestamp" => row[2].to_s.strip
        }
      end.then { |scores| rank(scores) }
    end

    def write_scores(scores)
      ensure_data_dir

      CSV.open(SCORE_FILE, "w") do |csv|
        scores.each do |entry|
          csv << [entry["name"], entry["score"], entry["timestamp"]]
        end
      end
    end

    def rank(scores)
      scores
        .sort_by { |entry| -entry["score"].to_i }
        .first(LIMIT)
    end

    def ensure_data_dir
      FileUtils.mkdir_p(SCORE_FILE.dirname)
    end
  end
end
