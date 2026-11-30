# llama.bash :: Support functions for running the model with llama-server
#
# Usage:
#
#   source llama.bash && LLM_MODEL_DIR=... llama_run_model
#   source llama.bash && llama_monitor_server
#

# The llama-sever log timestamp format is real silly.
# Timestamp each line with understandable time for troubleshooting server issues.
llama_timestamp_lines() {
    while IFS= read -r line; do
        printf '%(%Y-%m-%d %H:%M:%S)T %s\n' -1 "$line"
    done
}

# llama_run_model :: Run llama-server in a primitive restart loop, collect logs
#
# Model: Muse-Glimmer-30B (6-bit quant, 128k context window)
#
llama_run_model() {
    if [ -z "$LLM_MODEL_DIR" ]; then
	echo "Error: env LLM_MODEL_DIR not set!"
	return 1
    fi

    # Regular model
    local -a ARGS=(--model "$LLM_MODEL_DIR/Muse-Glimmer-30B-UD-Q6_K_XL.gguf")

    # Draft model (DFlash)
    ARGS+=(--spec-draft-model "$LLM_MODEL_DIR/dflash-kquant.gguf");

    # Vision model
    ARGS+=(--mmproj "$LLM_MODEL_DIR/mmproj-kquant.gguf")

    # Logging
    ARGS+=(--log-colors on --log-verbosity 4)

    # Service address
    ARGS+=(--host 127.0.0.1 --port 1337)

    # API protocol
    ARGS+=(--jinja)

    # ROCm must haves
    ARGS+=(--load-mode none --flash-attn on)

    ARGS+=(--no-warmup)

    # KV cache tuning:
    #
    #   --kv-unified  Use a single KV buffer across all sequences
    #   --ctx-size    Context size in tokens
    #   --parallel    Number of server slots
    #
    ARGS+=(--kv-unified --cache-type-k f16 --cache-type-v f16 --ctx-size 131072 --parallel 1)

    # Prompt cache tuning:
    #
    #   --cache-ram
    #   --ctx-checkpoints
    #   --batch-size
    #   --ubatch-size
    #
    ARGS+=(--cache-ram 4096 --ctx-checkpoints 16 --batch-size 1024 --ubatch-size 1024)

    # DFlash token prediction
    ARGS+=(--spec-type draft-dflash --spec-draft-n-max 4)

    ARGS+=(--temp 1.0 --top-p 0.95 --top-k 64 --min-p 0.0 --reasoning on --reasoning-preserve)
    ARGS+=(--chat-template-kwargs "{\"reasoning_strength\":\"high\"}")
    readonly ARGS

    # Crash loop
    while true; do
	# For monitoring
        mkdir -p logs

	# Launch the sucker
        llama-server "${ARGS[@]}" |& llama_timestamp_lines | tee -a "logs/llama-server-$(date +%Y%m%dT%H%M%S).txt"
        echo "Restart delay..."
        sleep 2
    done
}

# llama_monitor_server :: Server monitoring loop
llama_monitor_server() {
    mkdir -p logs
    while true; do
	free -h | llama_timestamp_lines
	sleep 60
    done | tee -a logs/server-status.txt
}
