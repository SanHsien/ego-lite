export function pageShadowDomCase() {
  return `
    const task = await taskSpace(taskName);
    const page = await newPageAt(task, baseUrl + "/?page=shadow-dom");
    try {
      const snapshot = await page.snapshot({ scope: "full_page" });
      assertIncludes(snapshot, "Shadow field", "snapshot exposes the shadow input");

      await page.fill('loc=css:input[aria-label="Shadow field"]', "shadow value");
      assertEqual(
        await page.evaluate(() =>
          document
            .querySelector("#shadow-fixture")
            .shadowRoot.querySelector('input[aria-label="Shadow field"]')
            .value
        ),
        "shadow value",
        "snapshot-style CSS locators resolve inside an open shadow root"
      );

      await page.evaluate(() => {
        const editor = document.createElement("div");
        editor.id = "shadow-editor";
        editor.contentEditable = "true";
        editor.textContent = "old";
        document.querySelector("#shadow-fixture").shadowRoot.prepend(editor);
      });
      await page.fill("#shadow-editor", "updated");
      assertEqual(await page.evaluate(() =>
        document.querySelector("#shadow-fixture").shadowRoot.querySelector("#shadow-editor").textContent
      ), "updated", "fills the open shadow editor");
      await assertRejects(
        () => page.waitForSelector("#shadow-editor", { state: "hidden", timeout: 350 }),
        "timed out", "a visible editor cannot satisfy a hidden wait"
      );
      await page.evaluate(() => {
        const area = document.createElement("textarea");
        area.id = "windows-lines";
        document.body.prepend(area);
        area.focus();
      });
      await page.keyboard.type("a\\r\\nb");
      assertEqual(await page.evaluate(() => document.querySelector("#windows-lines").value),
        "a\\nb", "one Windows line break produces one newline");

      await page.click("#shadow-action");
      assertEqual(
        await page.evaluate(() =>
          document
            .querySelector("#shadow-fixture")
            .shadowRoot.querySelector("nested-shadow-fixture")
            .shadowRoot.querySelector("#shadow-action")
            .dataset.clicked
        ),
        "true",
        "raw CSS selectors resolve controls inside nested open shadow roots"
      );
    } finally {
      await page.close();
    }
  `;
}
