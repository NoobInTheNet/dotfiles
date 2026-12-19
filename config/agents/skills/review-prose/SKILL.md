---
name: review-prose
description: Review technical documentation or commit prose against the change it describes.
---

# Review a change as its next reader

1. Read the diff and the public interface. Identify the reader and what they need to do or decide.
2. Check every command, default and claim against the implementation. Mark any step that changes
   state before asking a reader to run it. Include a way to verify the result.
3. Put the action first. Cut promises, repeated rationale and details the reader can find in the
   code. Keep precise names and failure conditions. Separate instructions from explanations.
4. Use the project's prose checks. If available, run `vale-staged` for the index and inspect the
   working copy separately. Never stage a file just to lint it.
5. Report inaccurate claims first, with their locations. Leave unrelated prose alone.
