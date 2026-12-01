---
name: make-bot-ui
description: Build a page or dashboard whose controls trigger a specific Codex task or an existing webhook, with server-side credentials and end-to-end status.
---

# Build a UI for a Codex task

Identify the action behind each control, its accepted input, the work directory, and the result the user needs to see. Reuse the project's web stack. Keep the browser, dispatch handler, and worker result separately observable.

For an existing webhook, send the documented JSON and credentials from the server. Read credentials from the project's secret store or environment. Use the endpoint's actual authentication scheme. Check whether acceptance and completion are reported separately.

For a local Codex workflow, have the server select a fixed task template and workspace from a server-owned action table. Start `codex exec` with an argument array, pass the task on stdin, and serialize validated input as data. Set sandbox and tool access for the specific action. Keep shell commands, executable paths, Codex flags, and the workspace out of browser-controlled fields. Use a job ID to report queued, running, completed, and failed states. A repeated submission for the same action and request ID should return the existing job.

Bind a local-only UI to loopback. Validate the HTTP Host and browser Origin for requests that start work. For requested access from another machine, use the user's existing authenticated private route and verify access from the intended client. Keep sender keys, raw agent logs, and secrets out of browser responses.

Test through the real control using a harmless job. Observe the worker's result as well as the page's completion state. Exercise a rejected input and a failed job, and verify that retrying a submission cannot repeat its side effects.
