#!/usr/bin/with-contenv bashio
# ==============================================================================
# Home Assistant Wyoming OpenAI Adapter add-on
# Maps the add-on options to the environment variables read by wyoming-openai.
# Environment variables are used instead of CLI arguments so that API keys do
# not show up in the process list or the log.
# ==============================================================================
set -e

# export_option <ENV_NAME> <option path> [join]
# Exports the option as ENV_NAME if it is set and not empty. Lists are joined
# with spaces, which is the format wyoming-openai expects.
export_option() {
    local name="$1" path="$2" value
    if ! bashio::config.has_value "${path}"; then
        return 0
    fi
    if [[ "$(bashio::config "${path} | type")" == "array" ]]; then
        value=$(bashio::config "${path} | join(\" \")")
    else
        value=$(bashio::config "${path}")
    fi
    if [[ -n "${value}" ]]; then
        export "${name}=${value}"
    fi
}

export_option WYOMING_URI uri
export_option WYOMING_LOG_LEVEL log_level
export_option WYOMING_LANGUAGES languages

if bashio::config.true 'stt.enabled'; then
    bashio::log.info "Speech-to-text enabled"
    export_option STT_OPENAI_KEY stt.openai_key
    export_option STT_OPENAI_URL stt.openai_url
    export_option STT_BACKEND stt.backend
    export_option STT_MODELS stt.models
    export_option STT_STREAMING_MODELS stt.streaming_models
    export_option STT_REALTIME_MODELS stt.realtime_models
    export_option STT_TEMPERATURE stt.temperature
    export_option STT_PROMPT stt.prompt
    export_option STT_EXTRA_BODY stt.extra_body
    export_option STT_REALTIME_EXTRA_BODY stt.realtime_extra_body
fi

if bashio::config.true 'tts.enabled'; then
    bashio::log.info "Text-to-speech enabled"
    export_option TTS_OPENAI_KEY tts.openai_key
    export_option TTS_OPENAI_URL tts.openai_url
    export_option TTS_BACKEND tts.backend
    export_option TTS_MODELS tts.models
    export_option TTS_VOICES tts.voices
    export_option TTS_VOICE_LABELS tts.voice_labels
    export_option TTS_STREAMING_MODELS tts.streaming_models
    export_option TTS_REALTIME_MODELS tts.realtime_models
    export_option TTS_SPEED tts.speed
    export_option TTS_INSTRUCTIONS tts.instructions
    export_option TTS_EXTRA_BODY tts.extra_body
    export_option TTS_REALTIME_EXTRA_BODY tts.realtime_extra_body
    export_option TTS_STREAMING_MIN_WORDS tts.streaming_min_words
    export_option TTS_STREAMING_MAX_CHARS tts.streaming_max_chars
    export_option TTS_CONCURRENT_REQUESTS tts.concurrent_requests
fi

if ! bashio::config.true 'stt.enabled' && ! bashio::config.true 'tts.enabled'; then
    bashio::exit.nok "Neither speech-to-text nor text-to-speech is enabled"
fi

bashio::log.info "Starting Wyoming OpenAI Adapter on $(bashio::config 'uri')..."
exec python3 -m wyoming_openai
