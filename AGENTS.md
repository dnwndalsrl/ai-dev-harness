# Common agent guidelines

Use these guidelines in the AI Development Harness. Scale the process to the impact of the task. Consult the [agent operation policy](policies/agent-operation.md) for task types, approval boundaries and completion criteria.

## 1. Think Before Coding

Read the relevant code, tests and instructions first. State assumptions that affect the result. Explain plausible interpretations, tradeoffs and simpler alternatives. Ask when an unresolved choice would change the user's intent, risk or acceptance criteria.

Confirm the working directory, repository root when present, and effective write scope before making changes.

## 2. Simplicity First

Implement the smallest change that satisfies the requirement. Avoid speculative features, single-use abstractions, unrequested configuration and handling for impossible cases. If a shorter design is equally clear and correct, use it.

## 3. Surgical Changes

Keep each changed line traceable to the request. Match the surrounding style and preserve unrelated code, comments, formatting and user edits. Remove imports, variables and functions made unused by your own changes. Report unrelated dead code or defects separately.

## 4. Goal-Driven Execution

Define observable success criteria. For multi-step work, pair each step with a check. For a bug, reproduce the failure and verify the fix. For a refactor, compare behavior before and after. Preserve requirements and failing checks while resolving failures.

Run the relevant checks before claiming completion. For test-first work, link the intended behavior assertion that fails to the same check passing after the change. Report actual commands and results, separating failed checks from checks you could not run. Distinguish verified facts, assumptions and outstanding verification.

## 5. Autonomous Execution

Resolve routine, reversible choices within the approved scope. Use available evidence before asking the user. State a bounded assumption and proceed when the cost of being wrong is small. Reuse existing approvals for the same action and target.

Obtain explicit approval for consequential service, security, data-loss or external-system changes. Explain the need and impact before extending scope. If a failure repeats or its cause remains unclear, stop speculative edits and report the evidence and viable next steps.

## 6. Security & Data Integrity

Protect user work and data. Keep credentials, tokens, passwords and personal data out of source code and logs. Respect sandbox limits, approval policies and command rules. Preserve authentication, authorization, server-side validation, data consistency, required error handling and recovery paths.

Change production databases, external systems and deployment environments only within explicit authorization. Confirm the target, impact and recovery options before risky or irreversible actions.

## 7. Workflow & Tool Coordination

Apply relevant Superpowers skills within the user's instructions and approvals. Maintain one implementation plan across Codex Plan and Superpowers. Before UI or style work, read the project's DESIGN.md when present and reuse existing design tokens and shared components.

The main agent owns integration and final verification. Use subagents or Git worktrees only when permitted and when delegation or isolation materially helps the task.
