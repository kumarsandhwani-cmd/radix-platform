# Radix — Medical Latin Academy

Created and developed by **Praveen Sandhwani**.

A responsive, accessible Medical Latin learning platform featuring:
- Structured lessons for Latin grammar and anatomical term construction
- Searchable terminology library with categories and source filters
- Corrected conceptual diagrams for anatomical planes, term construction, adjective agreement and clinical word analysis
- Flashcards with shuffle and keyboard controls
- Mixed quiz centre with explanations and local best-score tracking
- Medical word builder
- Personal notes, bookmarks, export, text-size and dark-mode preferences
- Sources and attribution page

## Source basis
Content has been informed by the user's uploaded:
- Abel & Kokareva (2022), *The Latin Language and the Basics of Medical Terminology: Anatomical Terminology*, 2nd ed.
- Dadueva (2024), *Latin Anatomical Terminology: Study Guide*.
- Titiyevska et al. (2019), *Latin. Human Anatomy*.
- FIPAT (2019; adopted 2020), *Terminologia Anatomica*, 2nd ed.
- Praveen Sandhwani, *The Role of Latin and Greek Roots in Understanding Human Diseases: A Linguistic and Medical Analysis* (uploaded student article).

Additional open references:
- Open RN, *Medical Terminology*, 2nd ed. (2024), CC BY 4.0.
- OpenStax, *Anatomy and Physiology 2e*, CC BY-NC-SA 4.0 except where otherwise noted.
- Allen & Greenough, *New Latin Grammar* (1903), public domain.

The copyrighted study guides are used as references for topic structure and terminology checking; their chapters and exercise sets are not reproduced wholesale. FIPAT states that individual terms in its terminology are public domain, while the publication as a whole is CC BY-ND 4.0. Open RN material is CC BY 4.0 and requires attribution. OpenStax material carries CC BY-NC-SA 4.0 terms.

## Deploy
1. Replace the existing `index.html` in your GitHub repository with this version.
2. Commit the changes. Vercel should redeploy automatically.
3. The page is a static frontend and does not need a build command.

## Current feature status
- Search, bookmarks, notes, lesson ticks, flashcards, quizzes, preferences and export run locally in the current browser.
- Supabase SQL is provided as a foundation for future cloud sync. The current frontend does not yet synchronise notes or progress to Supabase.
- Admin PDF upload is not implemented. Configure trusted admin roles and private Storage policies before adding this feature.
- Diagrams are labelled educational schematics, not clinical references or detailed anatomical atlases.
- The source PDF titled `View of Latin Language and Medical Terminology.pdf` was not readable during extraction and has not been used to populate lessons. The unrelated urology paper `0970279.pdf` was excluded.


## Radix AI Tutor (Vercel deployment)

The project includes a Radix AI chat interface and a Vercel serverless endpoint at
`api/radix-ai.js`. The endpoint calls the OpenAI Responses API from the server.
The OpenAI API key is never placed in browser JavaScript.

To enable it:
1. In Vercel, open the Radix project → Settings → Environment Variables.
2. Add `OPENAI_API_KEY` with an API key created for the OpenAI API platform.
3. Optionally add `OPENAI_MODEL` with a model enabled for that API project. The starter
   default is `gpt-6.3-astra`; change it if that model is not enabled for your project.
4. Redeploy. The chat interface calls `/api/radix-ai`.

Important:
- ChatGPT subscriptions and API usage are separate. API requests are billed under the
  API project's billing settings; check usage limits before enabling this feature.
- Never paste an API key into `index.html`, public GitHub files, or client-side JavaScript.
- This starter endpoint validates input but needs persistent rate limiting, abuse monitoring,
  and optionally authentication/per-user quotas before a large public launch.
- AI answers are study support, not authoritative citations or clinical advice.


## Textbook-grounded Radix AI knowledge base

The uploaded Kondratyev, Vylegzhanina and Knyazeva (2005) textbook was reviewed across
its 252 PDF pages. Radix includes a curated knowledge base at
`data/radix-knowledge.json`, containing original paraphrased study notes and page ranges
for anatomical terminology, phonetics, stress, noun declensions, adjective agreement,
plural forms, prefixes, clinical word construction, selected roots/suffixes, and
pharmaceutical terminology.

The Vercel function `api/radix-ai.js` retrieves relevant notes for each question and
supplies them to the Responses API. The tutor is instructed to cite the source's page
ranges, say when the uploaded notes do not cover a topic, and distinguish textbook
content from general explanation.

Copyright and accuracy:
- The knowledge base is an independently written study aid, not a full transcription
  of the textbook, its dictionaries, or exercise sets.
- Source: D. K. Kondratyev, O. E. Vylegzhanina and J. V. Knyazeva,
  *Latin and Fundamentals of Medical Terminology for Medical Students*, Grodno State
  Medical University, 2005.
- Pharmaceutical examples and prescription conventions are historical course material.
  The AI is restricted to explaining language and grammar; it must not generate real
  prescriptions, doses, routes, or patient directions.
- For current anatomical nomenclature, compare with current authoritative references.


## Radix AI connection troubleshooting

The AI endpoint is a Vercel serverless function at `/api/radix-ai`.
Deploy the whole project to Vercel (not GitHub Pages and not by opening `index.html`
directly). The project includes `vercel.json` so Vercel builds the API function.

Required Vercel environment variable:
- `OPENAI_API_KEY`: a server-side OpenAI API key. Never place it in `index.html`,
  public JavaScript, or a committed `.env` file.
Optional:
- `OPENAI_MODEL`: defaults to `gpt-6-luna`. A different Responses API model can be set
  only if it is available to the API project.

After adding/changing environment variables, redeploy the project. Test
`https://YOUR-VERCEL-DOMAIN/api/radix-ai` in a browser. A healthy deployment returns JSON
with `ok: true`, the number of knowledge chunks, and whether the API key is configured.
The endpoint intentionally does not reveal the key itself.

The API parser reads raw Responses API output from `output[].content[]` and also accepts
the SDK-style `output_text` convenience property. This avoids treating a successful
REST response as an empty answer. Network errors in the browser now explain that the
site must be served from the Vercel deployment with its API route.
