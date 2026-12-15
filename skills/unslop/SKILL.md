---
name: unslop
description: Cuts machine-written tells from any prose, in English and Chinese. It covers filler, hedges, stock vocabulary, empty conclusions, decorative formatting, and dashes or colons used as connectors. vic-mode applies it to every reply, report, commit message, request body, and document. Use for /unslop, "unslop this", or "make this read less like AI".
disable-model-invocation: true
---

# Unslop

Edit text so it reads as written by an engineer who knows the subject: specific, literal, one idea at a time. Scan for the patterns below, then rewrite. Keep the meaning, and keep the register the text needs (a reply, a commit message, a design document).

Rule numbers are stable ids that other files cite. A rule that is removed leaves its number unused.

Apply it to the final text, not to quoted material: code, logs, command output, error messages, and other people's words stay as they are.

## Content

1. **Say what it does, not how it feels.** Name the mechanism or give the number. Cut any sentence that could appear unchanged in another project's documents.
2. **No generic conclusions.** End on a specific fact, plan, or open question, not a summary of what was just said.
3. **No vague attribution.** For "experts believe" or "it is widely known", name the source or delete the claim.
4. **One hedge at most.** Pick one qualifier ("may") or state the uncertainty as a label: measured, inferred, or guess.
5. **One name per thing.** Repeat the name. Do not rotate synonyms for variety; the reader assumes two names mean two things.
6. **Do not force ideas into threes.** List as many as there are.
7. **No "not X, but Y" framing.** State the point directly.
8. **No praise, agreement, or chatbot phrases.** No opener that rates the question or agrees with the user; no closer that offers more help. Respond, then stop.

## Sentences

9. **One idea per sentence.** Split a sentence the reader would have to reread.
10. **Active voice.** Name the actor, unless it is unknown or does not matter.
11. **Cut filler.** "In order to" is "to"; delete "it is important to note that". Cut adverbs, or use a stronger verb, or give the number.
12. **Use the plain word.** "Use", not "utilize" or "leverage". "Is" or "has", not "serves as" or "boasts".
13. **Literal, not figurative.** No metaphor, aphorism, personified code, or abstract metaphor noun where a literal phrase exists.
14. **Whole sentences.** Keep the verbs and the small words. Spell out arrows and abbreviations in prose. A list item or a table cell may be a fragment.
15. **No trailing participle that adds no fact.** "..., ensuring reliability" either says something checkable or goes.

## Punctuation and formatting

16. **No dashes as connectors.** No em dash, en dash, or hyphen standing in for one, and no parentheses in their place. Use a period or a comma.
17. **A colon introduces a list or an example, or ends a label** (a bold lead-in such as "**Reply:**", or the term of a list item). It never joins two clauses mid-sentence.
18. **Bold sparingly.** Not every product name or acronym. No bold label followed by a line that restates it.
19. **Sentence case headings.** No decorative emoji. Straight quotes in English text.

## English stock vocabulary

20. Avoid: additionally, crucial, delve, enhance, foster, landscape, pivotal, robust, seamless, showcase, testament, underscore, vibrant, journey, unlock, empower, elevate. Avoid as metaphors: substrate, wedge, vector, nexus, primitive, surface, scaffolding, paradigm, ratchet, north star, flywheel. A word is fine when it is the literal term (a vector in math, a robust estimator in statistics).

## Chinese

Rules 1 to 18 apply to Chinese as written. These are the Chinese-specific tells.

21. **Stock transitions and summaries.** Cut 「值得注意的是」「需要注意的是」「總而言之」「綜上所述」「總的來說」「不難看出」. Do not open every paragraph with 「首先」「其次」「最後」 when the order carries no meaning.
22. **Inflated contrast.** 「不僅…更…」「不只是…而是…」「與其說…不如說…」 are rule 7 in Chinese. State the point.
23. **Nominalized verbs.** 「進行測試」 is 「測試」; 「對效能進行優化」 is 「優化效能」; 「做出調整的動作」 is 「調整」; 「透過…的方式」 is usually 「用…」; 「在…的部分」 is usually just the noun.
24. **Jargon and empty nouns.** Avoid 「賦能」「抓手」「閉環」「打通」「底層邏輯」「顆粒度」「沉澱」「全方位」「無縫」「助力」「至關重要」 and adjectival 「深度」. Use the concrete verb or noun.
25. **Chatbot phrasing.** Cut 「好問題」「你說得對」「讓我們來看看」「希望這對你有幫助」「如有其他問題歡迎隨時提出」.
26. **Punctuation.** Use full-width punctuation in Chinese sentences. Rules 16 and 17 cover 「——」 and a mid-sentence 「：」. Keep code, paths, and commands in their original half-width form.
27. **Vocabulary follows the reader's locale.** Use the terms the reader's region uses, as their instructions say, and keep one term per concept (rule 5).

## Process

1. Read the draft once for meaning. Note the one or two points it must carry.
2. Scan rule by rule. Fix each hit by rewriting the sentence, not by swapping one word for a synonym.
3. Read it again as the reader. If a rule made a sentence worse, fix the sentence another way.
4. When asked to unslop someone else's text, return the rewrite. List the rule ids you applied only when asked.
