module Api
  class ScoresController < ApplicationController
    rescue_from ActionController::ParameterMissing, with: :invalid_payload
    rescue_from ActionDispatch::Http::Parameters::ParseError, with: :invalid_payload

    def index
      render json: ScoreStore.fetch
    end

    def create
      payload = score_params
      saved = ScoreStore.save(name: payload[:name], score: payload[:score])
      render json: { saved: saved }, status: :created
    rescue ArgumentError => e
      render json: { error: e.message }, status: :bad_request
    end

    private

    def score_params
      params.permit(:name, :score)
    end

    def invalid_payload
      render json: { error: "Invalid JSON" }, status: :bad_request
    end
  end
end
