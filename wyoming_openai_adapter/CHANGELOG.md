# Changelog

All notable changes to the Wyoming OpenAI Adapter Home Assistant add-on will be documented in this file.

## [0.9.1] - 2026-11-29

### Changed
- Install upstream [wyoming-openai](https://github.com/roryeckel/wyoming-openai) 0.9.1 from PyPI instead of vendoring a copy of its source
- Base image updated to Python 3.13 on Alpine 3.24
- Options are passed as environment variables, so API keys no longer appear in the add-on log
- Default models for new installs changed to `gpt-transcribe` (STT) and `gpt-4o-mini-tts` (TTS), since OpenAI is retiring `whisper-1` and `tts-1`
- The add-on refuses to start if neither STT nor TTS is enabled

### Added
- `backend` option for STT and TTS (`OPENAI`, `SPEACHES`, `LOCALAI`, `KOKORO_FASTAPI`; auto-detected when unset)
- `realtime_models`, `extra_body` and `realtime_extra_body` options for STT and TTS
- `voice_labels` and `concurrent_requests` options for TTS

### Upstream changes since 0.3.7 (selection)
- Concurrent, sentence-aware streaming TTS
- OpenAI Realtime transcription and synthesis
- Support for Groq and Mistral Voxtral
- Wyoming protocol 1.11 (matches current Home Assistant)
- A language sent with a named TTS voice is now validated against `languages`, so list every language your voice assistants use

## [0.3.7] - 2025-09-12

### Added
- Initial Home Assistant add-on release based on Wyoming OpenAI v0.3.7
- Full support for STT and TTS configuration through Home Assistant UI
- Support for multiple backends: OpenAI, Speaches, LocalAI, Kokoro-FastAPI
- Streaming support for both transcription and synthesis
- Configurable model selection and voice options
- Home Assistant add-on specific configuration schema and run script

### Features
- STT: OpenAI Whisper and compatible models
- TTS: OpenAI TTS models and compatible services  
- Streaming transcription and synthesis support
- Multiple language support
- Flexible backend configuration
- Custom API endpoint support