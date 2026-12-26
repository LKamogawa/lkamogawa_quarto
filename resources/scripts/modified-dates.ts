// Runs before every full render (`pre-render` in _quarto.yml). Writes today's
// date in `date-modified` of each post changed since the last commit.
//
// It isn't a commit hook because _site/ is rendered before the commit: the
// page would keep the old date.
//
// Left alone: posts not committed yet, posts published today or later, and
// changes undone. For technical changes: KEEP_DATES=1 quarto render

if (Deno.env.get("QUARTO_PROJECT_RENDER_ALL") !== "1" || Deno.env.get("KEEP_DATES")) {
  Deno.exit(0);
}

const git = (...args: string[]) => {
  const { success, stdout } = new Deno.Command("git", { args, stderr: "null" }).outputSync();
  return success ? new TextDecoder().decode(stdout) : null;
};

const line = /^date-modified:.*\r?\n/m;
const split = (text: string) => {
  const end = text.indexOf("\n---", 3) + 1; // end of the frontmatter
  return [text.slice(0, end), text.slice(end)];
};
const withoutDate = (text: string) => {
  const [top, body] = split(text);
  return top.replace(line, "") + body;
};
const withDate = (text: string, date?: string) => {
  const [top, body] = split(withoutDate(text));
  return top + (date ? `date-modified: ${date}\n` : "") + body;
};

const now = new Date();
const today = [now.getFullYear(), now.getMonth() + 1, now.getDate()]
  .map((n) => String(n).padStart(2, "0"))
  .join("-");

for (const { name, isDirectory } of Deno.readDirSync("blog")) {
  const folder = `blog/${name}`;
  const file = `${folder}/index.qmd`;
  const committed = isDirectory ? git("show", `HEAD:./${file}`) : null;
  if (committed === null) continue;

  let text: string;
  try {
    text = Deno.readTextFileSync(file);
  } catch {
    continue; // deleted
  }

  const others = git("status", "--porcelain", "--", folder, `:(exclude)${file}`);
  const changed = withoutDate(text) !== withoutDate(committed) || others !== "";
  const published = split(text)[0].match(/^date:\s*["']?(\d{4}-\d{2}-\d{2})/m)?.[1];

  let result = text;
  if (!changed) result = committed;
  else if (published && published >= today) result = withDate(text);
  else result = withDate(text, today);

  if (result !== text) {
    Deno.writeTextFileSync(file, result);
    console.log(`${file}: date-modified updated`);
  }
}
