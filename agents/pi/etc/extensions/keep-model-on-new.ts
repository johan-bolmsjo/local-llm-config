import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";
import { existsSync, readFileSync, unlinkSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";

// The PID keeps the state file unique per running pi instance, since several
// instances may capture state at the same time.
const STATE_FILE = join(tmpdir(), `pi-keep-model-on-new-${process.pid}.json`);
const VALID_LEVELS = ["off", "minimal", "low", "medium", "high", "xhigh", "max"] as const;
type ThinkingLevel = (typeof VALID_LEVELS)[number];

interface CapturedState {
  provider: string;
  modelId: string;
  thinkingLevel?: ThinkingLevel;
}

function loadCapturedState(): CapturedState | null {
  let state: CapturedState | null = null;
  try {
    const raw = JSON.parse(readFileSync(STATE_FILE, "utf8")) as Partial<CapturedState>;
    if (typeof raw.provider === "string" && typeof raw.modelId === "string") {
      const thinkingLevel = VALID_LEVELS.find((level) => level === raw.thinkingLevel);
      state = { provider: raw.provider, modelId: raw.modelId, thinkingLevel };
    }
  } catch {
    state = null;
  }
  try {
    unlinkSync(STATE_FILE);
  } catch {
    // The state file is best-effort; ignore cleanup failures.
  }
  return state;
}

export default function (pi: ExtensionAPI) {
  // Capture the active model and thinking level before /new replaces the session.
  // The extension reloads for the new session, so the state survives through the file.
  pi.on("session_before_switch", async (event, ctx) => {
    if (event.reason !== "new" || !ctx.model) return;
    const state: CapturedState = {
      provider: ctx.model.provider,
      modelId: ctx.model.id,
      thinkingLevel: pi.getThinkingLevel(),
    };
    writeFileSync(STATE_FILE, JSON.stringify(state));
  });

  // Apply the captured state once the new session is up.
  pi.on("session_start", async (event, ctx) => {
    if (event.reason !== "new" || !existsSync(STATE_FILE)) return;
    const state = loadCapturedState();
    if (!state) return;
    const model = ctx.modelRegistry.find(state.provider, state.modelId);
    if (!model) return;
    if (await pi.setModel(model) && state.thinkingLevel) {
      pi.setThinkingLevel(state.thinkingLevel);
    }
  });
}
