# llama.bash :: Support functions for running the model with llama-server
#
# Usage:
#
#   source llama.bash && LLM_MODEL_DIR=... LLM_MODEL_TUNING=1|2|3|4 llama_run_model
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
# Model: Qwen4-35B-A3B with MTP
#
llama_run_model() {
    if [ -z "$LLM_MODEL_DIR" ]; then
	echo "Error: env LLM_MODEL_DIR not set!"
	return 1
    fi

    # Regular model. Pick your poison!
    local -a ARGS=(--model "$LLM_MODEL_DIR/UD-Q6_K/Qwen4-35B-A3B-UD-Q6_K-00001-of-00002.gguf")
    #local -a ARGS=(--model "$LLM_MODEL_DIR/UD-Q4_K_XL/Qwen4-35B-A3B-UD-Q4_K_XL-00001-of-00002.gguf")

    # Draft model (MTP)
    #ARGS+=(--model-draft "$LLM_MODEL_DIR/MTP/mtp-Qwen4-35B-A3B-BF16.gguf")
    #ARGS+=(--model-draft "$LLM_MODEL_DIR/MTP/mtp-Qwen4-35B-A3B-Q8_0.gguf")
    #ARGS+=(--model-draft "$LLM_MODEL_DIR/MTP/mtp-Qwen4-35B-A3B-Q5_K.gguf")
    ARGS+=(--spec-type draft-mtp --spec-draft-n-max 2)

    # Draft model (DFlash)
    #ARGS+=(--model-draft "$LLM_MODEL_DIR/MTP/dflash-Qwen4-35B-A3B-Q8_0.gguf")
    #ARGS+=(--model-draft "$LLM_MODEL_DIR/MTP/dflash-Qwen4-35B-A3B-Q4_K_M.gguf")
    #ARGS+=(--spec-type draft-dflash --spec-draft-n-max 2)

    # Engram file. Mix and match!
    ARGS+=(--ple "$LLM_MODEL_DIR/engram/Qwen4-35B-A3B-engram-Q8_0.gguf_file")
    #ARGS+=(--ple "$LLM_MODEL_DIR/engram/Qwen4-35B-A3B-engram-IQ4_NL.gguf_file")

    # Vision model
    ARGS+=(--mmproj "$LLM_MODEL_DIR/mmproj-BF16.gguf")
    ARGS+=(--image-min-tokens 4096)

    # Logging
    ARGS+=(--log-colors on --log-verbosity 4)

    # Service address
    ARGS+=(--host 127.0.0.1)

    # API protocol
    ARGS+=(--jinja)

    # Read engram from SSD on demand
    ARGS+=(--load-mode mmap --lazy-mode on -ot per_layer_token_embd=CPU)

    ARGS+=(--flash-attn on)

    ARGS+=(--no-warmup)

    # KV cache tuning:
    #
    #   --kv-unified  Use a single KV buffer across all sequences
    #   --ctx-size    Context size in tokens
    #   --parallel    Number of server slots
    #
    ARGS+=(--kv-unified --cache-type-k f16 --cache-type-v f16 --ctx-size 300000 --parallel 2)

    # Prompt cache tuning:
    #
    #   --cache-ram
    #   --ctx-checkpoints
    #   --batch-size
    #   --ubatch-size
    #
    ARGS+=(--cache-ram 8192 --ctx-checkpoints 32 --batch-size 1024 --ubatch-size 1024)

    # Model tuning:
    # - https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF
    # - https://unsloth.ai/docs/models/qwen4
    case "${LLM_MODEL_TUNING:=0}" in
	3|4)
	    echo "Non-thinking mode"
	    ARGS+=(--temp 0.7 --top-p 0.8 --top-k 20 --min-p 0.0 --reasoning off --presence-penalty 1.5)
	    ;;
	1|2|*)
	    echo "Thinking mode"
	    ARGS+=(--temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 --reasoning on --reasoning-preserve)
	    ;;
    esac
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
