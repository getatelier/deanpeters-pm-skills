# Agent Commands

Command workflows are agent-neutral instructions that chain multiple skills or tools to accomplish a larger task.

## Usage

Agents load command definitions from this directory when asked to run a workflow. Commands are Markdown files with a structured header and step-by-step instructions.

## Conventions

- One command per file
- File name matches the command trigger phrase
- Include expected inputs, outputs, and error handling
