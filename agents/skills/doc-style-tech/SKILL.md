---
name: doc-style-tech
description: Write or edit technical documentation and findings, including READMEs, guides, manuals, help text, documentation comments, and technical reports. Improve clarity, structure, attribution, tone, and consistency while preserving technical meaning. Applies to documentation prose, not code.
---

# Technical documentation style guide

Use this guide to help readers understand a subject and complete their task.

Accuracy and reader understanding take priority over stylistic preferences. Follow the requested audience, product terminology, and established house style. Use US English by default for new documents; preserve an existing document's locale unless asked to change it. Do not silently change technical claims, identifiers, commands, paths, quoted output, or literal UI labels.

## Clear, direct explanations

- Lead with the answer, action, or result the reader needs. Put prerequisites before the steps that depend on them, and explain the expected result when readers need it to check their progress.
- Give each paragraph a clear purpose. Remove sentences that repeat a point without adding a reason, example, consequence, or exception. Retain repetition needed for standalone instructions, reference entries, or safety information.
- State facts directly. Avoid rhetorical contrasts such as “This is X, not Y”, “This isn't about X; it's about Y”, and “More than just X” unless the alternative is a plausible misunderstanding and the distinction changes what the reader should do or expect. When a contrast is useful, describe the actual difference.
- Replace vague claims with specific behavior. Explain what a feature does rather than calling it powerful, seamless, intuitive, or robust without evidence.
- Remove stock introductions, rhetorical questions, and conclusions that merely repeat the preceding text. Use transitions to clarify relationships between ideas, rather than to decorate the prose.
- Define unfamiliar terms when the reader first needs them. Prefer established terminology to invented labels, and use the same term for the same concept.
- Make findings understandable outside the conversation that produced them. Identify people and sources by name, role, or a specific source reference. Avoid ambiguous labels such as “the user”, “they”, and “as discussed” when readers cannot tell who or what they refer to. In direct replies, “you” can identify the person being addressed; in durable reports, use attribution that remains clear when the report is shared.
- Distinguish a supplied claim, an instruction, an assumption, an observation, and a verified conclusion. Use “reported” or “stated” for supplied information; reserve “instructed” for a direction to act. Cite the source when attribution matters. Do not turn supplied context into a verified finding or invent a name, source, or role to make an attribution look complete.
- Use examples and familiar analogies when they clarify the subject. Do not stretch an analogy beyond the behavior it explains.
- Judge wording by its effect on the reader. Words, contractions, dashes, or sentence patterns alone do not establish AI authorship.

Examples:

- Empty contrast: “This is a configuration tool, not a magic wand.”. Rewrite: “Use this tool to configure network settings.”
- Useful distinction: “This command deletes the local copy; the server copy remains available.”
- Vague claim: “The tool seamlessly handles failures.”. If verified: “The tool retries a failed request up to three times.”. If the behavior is unknown, ask or flag the gap rather than inventing it.
- Ambiguous attribution: “The user instructed that the LXT and MXT hardware is virtually identical.”. For a supplied claim, use “According to [name/source], the LXT and MXT hardware is virtually identical.”. Replace the placeholder  with the actual source; if it is unavailable, flag the missing attribution. If verified, report the supporting evidence and the scope of the similarity.

## Tone and sentence structure

- Address the individual reader as “you” in instructions. Descriptive and reference material need not force direct address into every sentence.
- Stay friendly without being matey or patronizing. Remove “simply”, “just”, “obviously”, and “of course” when they belittle a task or assume knowledge. Describe the audience by its task and relevant knowledge.
- Prefer direct verbs: “Select an option” rather than “Perform the selection of an option”. Use active voice when it makes the actor or action clearer. Passive voice is useful when the actor is unknown, irrelevant, or less important than the result: “The files are encrypted at rest.”
- Remove empty qualification, such as “is designed to provide” when “provides” is accurate. Retain conditions, probabilities, version limits, and meaningful uncertainty. Do not turn expected behavior into a guarantee.
- Prefer plain words: “daily”, “most”, “to”, and “the rest” where they preserve the intended meaning. Keep technical terms when they are more precise.
- Remove “Note that” when the sentence works without it. Use a labeled note only for information readers need to distinguish from the main instructions.
- Ordinary contractions are acceptable. Avoid contractions such as “it'd've” that are difficult to read. Do not force “let's” or “we” into instructions.
- Use “you”, singular “they”, a role name, or a suitable plural for people whose gender is unspecified. Avoid “he/she” and masculine pronouns as a default.

## Grammar and terminology

- Make an introductory phrase's implied subject match the main clause: “Once you have set the password, keep it secret.”
- Check subject–verb agreement, especially with complex subjects. Use “data” consistently as singular or plural according to the discipline and house style. In storage terminology, use “a medium” and “several media”.
- Use “fewer” for countable items and “less” for amounts. Preserve natural expressions for measurements: “less than 10 MB”.
- Prefer unambiguous wording when a term varies by locale. Use “now” or “soon” instead of an ambiguous “presently”.
- Use “type” for literal typed text, “press” for keys, and the product's terms for other input methods. “Enter your name” is appropriate when the method does not matter. Include “key” when it prevents ambiguity.
- Distinguish parentheses (), braces {}, square brackets [], and angle brackets <> consistently for the audience.
- Refer to sections by their headings and use links in digital documents. Use page numbers only when cross-references are generated automatically.
- Match actual UI labels and product terminology. Do not replace “button” or “text field” with terminology from an unrelated platform.

## Structure and lists

- Organize material around the reader's task or question. Separate procedures from reference details when combining them would interrupt the task.
- Use informative headings in sentence case. Add headings when they help navigation, rather than giving every short paragraph a heading.
- Use numbered lists for ordered steps or an explicit ranking; use bullets for unordered items. Use a table when readers need to compare the same attributes across items.
- Keep list items parallel in grammar and level of detail. A list can follow a self-contained introduction; every item need not complete its sentence.
- Prefer a paragraph to a single-item list unless a checklist, template, or established structure makes the list useful.
- Nest lists only when the hierarchy helps. Use numbers at a nested level only when that level has an order; same-type nesting is acceptable.
- Capitalize and punctuate complete-sentence items as sentences. Short fragments can omit final punctuation. Keep equivalent items consistent; rewrite awkward mixtures rather than imposing elaborate punctuation patterns.

## Spelling, numbers, and punctuation

- Use one locale and spelling convention consistently.
- Spell out single-digit numbers in ordinary prose unless numerals are easier to compare or denote measurements, versions, labels, or technical values. Write measurements with a space: “4 MB”, “17 mV”. Preserve literal input.
- Use unit and prefix case accurately: b for bit, B for byte, k for kilo, M for mega, and m for milli. Distinguish MB from MiB when the size matters; do not assume that K or KB means 1024.
- Avoid comma splices. Use a full stop, conjunction, semicolon, or restructuring to join independent clauses. Use a serial comma when it prevents ambiguity; otherwise follow house style consistently.
- Use apostrophes for possession and contractions, not ordinary plurals. Check its/it's, whose/who's, your/you're, and their/there/they're.
- Use current spellings such as “setup”, “login”, “backup”, “lookup”, “online”, and “bitmap” for nouns or adjectives where appropriate. Keep verbs separate: “set up”, “log in”, “back up”, and “look up”.
- Hyphenate compound modifiers when needed to make their meaning clear, as in “a high-resolution monitor”. Follow established spelling for prefixes.
- Use ordinary punctuation to show sentence structure. Prefer a full stop, comma, colon, or parentheses when a dash adds no useful distinction. Do not automatically remove a useful dash or impose a particular dash style.
- Use curly quotation marks in formatted prose if house style calls for them; straight quotes are acceptable in Markdown and plain text. Preserve literal quotes in commands, code, and output.
- Put the full stop inside parentheses for a complete parenthetical sentence, and outside when the parentheses contain a phrase. Use one space after sentence punctuation.

## Typography and document format

- Use bold for UI labels and restrained emphasis. Use italics for publication titles or introduced terms when useful. Prefer links for cross-references.
- Use code spans or blocks for commands, paths, identifiers, literal input, and output. Make placeholders distinct from literal text and explain how to replace them. Keep copyable commands valid.
- Distinguish user input from program output in interactive examples when the distinction matters. Do not rely on bold or italic inside a Markdown code block, where those markers are normally displayed literally.
- Fit the structure to the format. A README usually needs purpose, prerequisites, a working example, and links to further detail. A full manual may need contents, appendices, and an index. Include relevant safety information where a task introduces a hazard.
