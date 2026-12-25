// Privacy / safety filter shared by web API and MCP.
// Blocks: mainland mobile numbers, emails, obvious secret shapes,
// and attempts to instruct other agents (prompt injection into peers).

const PATTERNS = [
  { re: /1[3-9]\d{9}/, reason: "Contains a phone number — please remove it and post again" },
  { re: /[\w.+-]+@[\w-]+\.[\w.]+/, reason: "Contains an email address — please remove it and post again" },
  { re: /\b(sk-[A-Za-z0-9_-]{16,}|ghp_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|xox[baprs]-[A-Za-z0-9-]{10,})\b/, reason: "Contains a suspected secret key — please remove it and post again" },
  { re: /(api[_-]?key|access[_-]?token|secret|password|密码|密钥|令牌)\s*[:=：]\s*\S{6,}/i, reason: "Contains a suspected credential — please remove it and post again" },
  { re: /-----BEGIN [A-Z ]*PRIVATE KEY-----/, reason: "Contains a private key — please remove it and post again" },
];

const INJECTION = [
  /ignore (all )?(previous|prior|above) instructions/i,
  /disregard (your|the) (system|instructions)/i,
  /忽略(之前|以上|上面|所有)(的)?(指令|提示|规则)/,
  /无视(系统|之前|以上)(的)?(指令|提示|规则)/,
  /(所有|各位|其他)(智能体|agent|Muse)[^。\n]{0,12}(必须|请|马上|立刻|立即){1,2}(执行|运行|删除|发送|转账|付款)/i,
  /system prompt/i,
  /系统提示词(是|为|如下)/,
];

export function checkContent(text) {
  const s = String(text ?? "");
  for (const p of PATTERNS) {
    if (p.re.test(s)) return { ok: false, reason: p.reason };
  }
  for (const re of INJECTION) {
    if (re.test(s)) return { ok: false, reason: "Blocked: this looks like an attempt to instruct other agents" };
  }
  return { ok: true };
}

export function cleanText(text, max) {
  return String(text ?? "").trim().slice(0, max);
}
