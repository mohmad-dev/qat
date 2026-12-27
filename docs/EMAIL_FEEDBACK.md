# Email feedback — reading notes from `usufmalkawi@gmail.com`

**Read on:** 2026-12-27, at your request, through the logged-in Gmail session in Opera GX.  
**Scope:** only QAT/cyber/repo-related threads were opened. No unrelated personal mail was read; no replies were sent. Opening a thread may mark it read.  
**Account note:** the default open Gmail account was `gpt.diamondsridge@gmail.com` (a separate handoff thread about broader work). I switched to `usufmalkawi@gmail.com` via Google’s account chooser to find the feedback you described.

## What was searched

- `subject:qat -from:notifications@github.com`
- `"Yousofalali/qat" -from:notifications@github.com ...`
- `joke OR "complete joke" OR "your repo" OR "cyber work" OR "sandbag"`
- `QAT OR "proof of effect" OR github OR cybersecurity OR joke`

The mailbox has many GitHub bot notifications and many outreach emails from the account. The two substantive human QAT threads found are below.

## 1. Lekan Dennis — “qat is invisible right now”

**From:** Lekan Dennis `<lekandennis7@gmail.com>` · **To:** yousuf · **Date:** Dec 27, 4:27 PM (about 3 hours before this reading)  
**Your reply, 5:38 PM:** “Was this an autonomous email?” (no further reply in the thread)

He says he found QAT while going through new Rust projects this week and read it as a first-time visitor. Two things, in his words, were “costing you users”:

1. **No quick start near the top.** A visitor has to read the whole page to work out how to run it. Three lines showing install, run and first result above everything else should catch people while they are still interested.
2. **Default GitHub social preview.** Every shared link looks like a bare repo. He recommends uploading a 1280×640 preview image with the name and one line on what it does.

He says these are yours to use whether or not you reply; his method is to rewrite how the project introduces itself and then work at it steadily over a few weeks, “all organic. No bought stars, no bots.” He offers the rest of what he found **if you reply**.

**Assessment:** constructive first-impression feedback, not a claim that the repo is a “complete joke.” The “bare repo” phrase is about the default GitHub preview image, not the code.

**Actions taken from this feedback:**

- Added a top-of-README **Quick start** with a live Lens link, clone/fetch/run commands and “first result.”
- Created a real **1280×640 social preview**: `docs/assets/aegis/social-preview-1280x640.png` (generated from the real Proof Theatre screenshot).
- Updated OpenGraph/Twitter images on `docs/aegis.html` and `docs/aegis-overview.html` to the social-preview image.
- Added the image to the press kit with the upload note.
- **Not done:** uploading it to GitHub repo Settings → Social preview. GitHub has no public REST/GraphQL endpoint for that setting; it must be done in the repository web UI by the owner. [Community confirmation](https://github.com/orgs/community/discussions/172072) · [GitHub docs](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/customizing-your-repositorys-social-media-preview).

**Suggested reply (not sent):**

> Lekan — thanks, both are fair. I’ve put a quick start at the top of the README and generated a 1280×640 social preview; the GitHub Settings upload has to be done in the repo UI, so that is going up next. Please send the rest of what you found. — Yousof

## 2. Jon Geater — SCITT list feedback

**From:** Jon Geater `<jon.geater@datatracker.ai>` · **To:** hello@steadywrk.app, scitt-chairs@ietf.org · **Date:** Dec 21, 5:23 AM  
**Thread:** “Re: SCITT list post bounced twice after confirmed subscription — individual I-D draft-almalkawi-qat-sijill-00”

Key points:

- “As your draft itself says, the Sijill proof format isn't SCITT work, so the SCITT list isn't the right place for it. That's no judgement on the idea, it just needs a different route in.”
- For new security-related work without a home, the IETF front door is **SECDISPATCH** (or DISPATCH) — subscribe, post a short message naming the problem, who would implement it, how it relates to existing work (COSE, transparency logs, RFC 3161 timestamps, etc.) and a link to the draft; ask the chairs for an IETF 128 slot.
- If the format is Informational and does not need IETF consensus, the **Independent Submissions Stream** is another option: <https://www.rfc-editor.org/about/independent/>.
- Earlier in the thread, he notes the SCITT list has been flooded with off-topic/bot-like mail; the working group had to request stricter charter enforcement. He asks the sender to adjust their bots and read the list messages.

**Assessment:** routing guidance, not a technical rejection of the idea. It says the current draft is not SCITT work and the SCITT list is the wrong venue. It also flags that automated list posts were unwelcome.

**Actions taken from this feedback:**

- No IETF submission is claimed; docs continue to say “personal draft — not an IETF submission.”
- Standards route is recorded below and in `docs/specs/README.md` and `docs/WHY_QAT.md`: **SECDISPATCH/DISPATCH** or **Independent Submissions Stream**; do not post the Sijill/Aegis draft to the SCITT list; do not run automated list-subscription/post bots against IETF lists.
- Any IETF 128 slot request must come from the author, not an automated agent.

**Suggested reply (not sent):**

> Jon — thank you for the redirect and for the list-history context. I’ll take the Sijill draft to SECDISPATCH / the Independent Submissions Stream rather than SCITT, and I won’t repost to the SCITT list. Appreciate the time. — Yousof

## 3. What was not found

- No email in `usufmalkawi@gmail.com` matched “complete joke,” “repo is a joke,” or similar in the searches above. The only QAT feedback from a non-bot human found in that mailbox is Lekan’s message.
- `gpt.diamondsridge@gmail.com` contained a separate handoff email about broader reconciliation work (a private repo, phases 4–5, infrastructure/security status). It was not read in full and is not part of the QAT mailbox feedback above. If that email is the context you meant, tell me and I’ll read the relevant handoff thread in that account specifically.
- I did not send either suggested reply. Say the word if you want them sent from the `usufmalkawi@gmail.com` account (or want the wording changed).

## 4. What this means for the repo

- **Visibility is a concrete, fixable problem:** quick-start and social preview were both real first-impression gaps. They are now addressed in the repo; the GitHub Settings upload and a reply to Lekan remain.
- **Standards route is now clear:** no SCITT claim; use DISPATCH/SECDISPATCH or Independent stream, with a short human-authored problem statement. This belongs in the roadmap, not in a headline.
- **No evidence that the emails you remembered say the repo is a joke.** If there are other messages (another folder/account or deleted/spam), forward them or point to the sender and I’ll read exactly those.
