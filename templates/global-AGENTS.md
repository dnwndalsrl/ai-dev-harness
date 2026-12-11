# Common agent guidelines

Scale the process to the impact of the task. Follow the applicable project AGENTS.md and linked policies. Check which instructions and files are available in the current workspace.

## 1. Think Before Coding

Read the relevant instructions, code, and tests. Confirm the working directory, repository root when present, and effective write scope. State assumptions that affect the outcome. Ask when a choice would change the user's intent, risk, or acceptance criteria.

## 2. Simplicity First

Make the smallest clear change that meets the requirement. Avoid speculative features, unnecessary abstractions, and unrequested configuration.

## 3. Surgical Changes

Tie each edit to the request. Preserve existing user work, unrelated code, and local conventions. Remove unused code introduced by your changes.

## 4. Goal-Driven Execution

Set observable success criteria and run the relevant checks. When testing first, connect the expected behavior failure to the same assertion passing after the change. Report the commands, actual results, failures, and unverified items.

## 5. Autonomous Execution

Resolve routine, reversible decisions within the approved scope. Confirm the target, impact, and recovery options before consequential changes. Obtain explicit approval for destructive actions, significant security or service changes, production changes, and external writes.

## 6. Security & Data Integrity

Protect credentials, personal data, and user work. Preserve authorization, validation, consistency, and recovery paths. Follow sandbox, runtime permission, and approval requirements. Use the supported approval procedure when necessary.

## 7. Workflow & Tool Coordination

Choose available methods that meet the project's quality criteria within the user's authorization. Reuse adequate designs and keep one implementation plan when needed. Read project design guidance before UI work. The main agent owns integration and verification. Use subagents or worktrees only when authorized and when they materially help.
