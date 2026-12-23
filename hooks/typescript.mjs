import { mkdirSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const { hook_event_name, session_id, agent_id = "lead", tool_input = {} } = JSON.parse(readFileSync(0, "utf8"));
const seen = join(tmpdir(), "fjstack-typescript");
const marker = join(seen, `${session_id}-${agent_id}`);
const target = tool_input.file_path ?? tool_input.command ?? "";

if (hook_event_name === "SessionStart") rmSync(marker, { force: true });
else if (/\.tsx?(?![\w.])/.test(target) && first()) {
  const root = join(dirname(fileURLToPath(import.meta.url)), "..");
  const skill = readFileSync(join(root, "skills/typescript-best-practices/SKILL.md"), "utf8");
  const rules = skill.replace(/^---\n.*?\n---\n/s, "").replaceAll("${CLAUDE_PLUGIN_ROOT}", root);
  const additionalContext = `The fjstack plugin adds this once, because you are working on a TypeScript file.\n${rules}`;
  console.log(JSON.stringify({ hookSpecificOutput: { hookEventName: "PostToolUse", additionalContext } }));
}

function first() {
  mkdirSync(seen, { recursive: true });
  try {
    writeFileSync(marker, "", { flag: "wx" });
    return true;
  } catch {
    return false;
  }
}
